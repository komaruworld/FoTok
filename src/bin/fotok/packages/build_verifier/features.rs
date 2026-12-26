use std::collections::{BTreeMap, BTreeSet};
use std::fs::{self, File};
use std::io::{Cursor, Read, Seek};
use std::path::Path;

use anyhow::{Context, Result, bail, ensure};
use zip::ZipArchive;

use super::{dex_entry_index, is_top_level_apk, nested_apk, read_zip_entry};
use crate::dex::smali;
use crate::smali_patcher::{PatchPipeline, write_bridge_smali_with_seed};

type Coverage = BTreeMap<&'static str, usize>;

pub(super) fn verify_bridge(bytes: &[u8]) -> Result<()> {
    let classes = smali::class_sources(bytes)?;
    for descriptor in crate::smali_patcher::bridge_class_descriptors() {
        if crate::class_profile::tiktok_version() == "48.4.2"
            && matches!(
                descriptor.as_str(),
                "Ldev/fotok/bridge/FoTokSessionExport;" | "Ldev/fotok/bridge/FoTokTokenNotice;"
            )
        {
            ensure!(
                !classes.contains_key(&descriptor),
                "unexpected session export {descriptor}"
            );
            continue;
        }
        ensure!(
            classes.contains_key(&descriptor),
            "bridge DEX is missing {descriptor}"
        );
    }
    Ok(())
}

pub(crate) fn verify_source(
    source: &Path,
    package: &Path,
    abi: &str,
    bridge_entry: &str,
    base_name: Option<&str>,
    seed: Option<&str>,
) -> Result<()> {
    let mut built = ZipArchive::new(File::open(package)?)?;
    let mut coverage = Coverage::new();
    if source.is_dir() {
        for entry in fs::read_dir(source)? {
            let path = entry?.path();
            if path.extension().is_some_and(|ext| ext == "apk") {
                let split = path
                    .file_name()
                    .and_then(|name| name.to_str())
                    .context("invalid split APK name")?;
                let mut original = ZipArchive::new(File::open(&path)?)?;
                verify_apk(
                    &mut original,
                    &mut nested_apk(&mut built, split)?,
                    abi,
                    &mut coverage,
                )
                .with_context(|| format!("verify patches in {split}"))?;
            }
        }
    } else {
        let mut original = ZipArchive::new(File::open(source)?)?;
        if original.index_for_name("AndroidManifest.xml").is_some() {
            verify_dex_entries(&mut original, &mut built, false, &mut coverage)?;
            if abi == "arm64-v8a"
                && built
                    .index_for_name("lib/armeabi-v7a/libfotok.so")
                    .is_some()
            {
                super::verify_fused_camera_payload(&built, "armeabi-v7a")?;
                let mut arm32_coverage = coverage.clone();
                verify_modules(
                    &mut original,
                    &mut built,
                    "armeabi-v7a",
                    &mut arm32_coverage,
                )?;
                verify_coverage(&arm32_coverage).context("verify armeabi-v7a patch coverage")?;
            }
            verify_modules(&mut original, &mut built, abi, &mut coverage)?;
        } else {
            let splits: Vec<_> = original
                .file_names()
                .filter(|name| is_top_level_apk(name))
                .map(str::to_owned)
                .collect();
            for split in splits {
                verify_apk(
                    &mut nested_apk(&mut original, &split)?,
                    &mut nested_apk(&mut built, &split)?,
                    abi,
                    &mut coverage,
                )
                .with_context(|| format!("verify patches in {split}"))?;
            }
        }
    }
    let bytes = if let Some(base) = base_name {
        read_zip_entry(&mut nested_apk(&mut built, base)?, bridge_entry)?
    } else {
        read_zip_entry(&mut built, bridge_entry)?
    };
    verify_bridge_contents(&bytes, seed)?;
    verify_coverage(&coverage)
}

fn verify_coverage(coverage: &Coverage) -> Result<()> {
    let standard = PatchPipeline::standard();
    let dynamic = PatchPipeline::dynamic_feature();
    let rules: BTreeSet<_> = standard.names().chain(dynamic.names()).collect();
    let mut missing = Vec::new();
    for name in rules {
        let count = coverage.get(name).copied().unwrap_or(0);
        // Stock APKs have no previous FoTok stats hooks to clean up. Compose settings
        // provides the entry on versions without the legacy settings list.
        if count == 0
            && name != "remove obsolete stats hooks"
            && !(name == "add settings entry" && coverage.contains_key("add FoTok support menu"))
        {
            missing.push(name);
        }
        println!("{count} replacements: {name}");
    }
    ensure!(
        missing.is_empty(),
        "required patches with no matching code in TikTok {}: {}",
        crate::class_profile::tiktok_version(),
        missing.join(", ")
    );
    Ok(())
}

fn verify_bridge_contents(packed: &[u8], seed: Option<&str>) -> Result<()> {
    let dir = tempfile::tempdir()?;
    let smali_dir = dir.path().join("smali");
    let dex_file = dir.path().join("expected.dex");
    write_bridge_smali_with_seed(&smali_dir, seed)?;
    smali::assemble(&smali_dir, &dex_file)?;
    let expected = fs::read(dex_file)?;
    if expected != packed {
        let actual = smali::class_sources(packed)?;
        for (name, body) in smali::class_sources(&expected)? {
            ensure!(
                actual.get(&name) == Some(&body),
                "FoTok bridge class {name} differs from the selected build"
            );
        }
    }
    Ok(())
}

fn verify_apk<S: Read + Seek, B: Read + Seek>(
    source: &mut ZipArchive<S>,
    built: &mut ZipArchive<B>,
    abi: &str,
    coverage: &mut Coverage,
) -> Result<()> {
    verify_dex_entries(source, built, false, coverage)?;
    verify_modules(source, built, abi, coverage)
}

fn verify_modules<S: Read + Seek, B: Read + Seek>(
    source: &mut ZipArchive<S>,
    built: &mut ZipArchive<B>,
    abi: &str,
    coverage: &mut Coverage,
) -> Result<()> {
    let prefix = format!("lib/{abi}/libdex_");
    let modules: Vec<_> = source
        .file_names()
        .filter(|name| name.starts_with(&prefix) && name.ends_with(".so"))
        .map(str::to_owned)
        .collect();
    for name in modules {
        let mut original = ZipArchive::new(Cursor::new(read_zip_entry(source, &name)?))?;
        let mut packed = ZipArchive::new(Cursor::new(
            read_zip_entry(built, &name).with_context(|| format!("missing {name}"))?,
        ))?;
        verify_dex_entries(&mut original, &mut packed, true, coverage)
            .with_context(|| format!("verify {name}"))?;
    }
    Ok(())
}

fn verify_dex_entries<S: Read + Seek, B: Read + Seek>(
    source: &mut ZipArchive<S>,
    built: &mut ZipArchive<B>,
    dynamic: bool,
    coverage: &mut Coverage,
) -> Result<()> {
    let mut names: Vec<_> = source
        .file_names()
        .filter(|name| dex_entry_index(name).is_some())
        .map(str::to_owned)
        .collect();
    names.sort_by_key(|name| dex_entry_index(name));
    let mut next_extra = names
        .last()
        .and_then(|name| dex_entry_index(name))
        .unwrap_or(0)
        + 1;
    for name in names {
        let original = read_zip_entry(source, &name)?;
        let packed = read_zip_entry(built, &name).with_context(|| format!("missing {name}"))?;
        verify_dex(&original, &packed, dynamic, coverage, || {
            let extra = format!("classes{next_extra}.dex");
            next_extra += 1;
            read_zip_entry(built, &extra).with_context(|| format!("missing additional DEX {extra}"))
        })
        .with_context(|| format!("verify patches in {name}"))?;
    }
    Ok(())
}

fn verify_dex(
    original: &[u8],
    packed: &[u8],
    dynamic: bool,
    coverage: &mut Coverage,
    next_part: impl FnMut() -> Result<Vec<u8>>,
) -> Result<()> {
    let mut sources: Vec<_> = smali::class_sources(original)?.into_iter().collect();
    let threads = std::thread::available_parallelism()?.get().min(8);
    let chunk_size = sources.len().div_ceil(threads).max(1);
    let groups = std::thread::scope(|scope| {
        let workers: Vec<_> = sources
            .chunks_mut(chunk_size)
            .map(|chunk| {
                scope.spawn(move || {
                    let pipeline = if dynamic {
                        PatchPipeline::dynamic_feature()
                    } else {
                        PatchPipeline::standard()
                    };
                    let mut changes = BTreeMap::new();
                    for (name, body) in chunk {
                        let expected = pipeline
                            .apply(body)
                            .with_context(|| format!("apply registered patches to {name}"))?;
                        if expected.replacements > 0 {
                            *body = expected.content;
                            changes.insert(name.clone(), expected.applied);
                        }
                    }
                    Ok::<_, anyhow::Error>(changes)
                })
            })
            .collect();
        workers
            .into_iter()
            .map(|worker| {
                worker
                    .join()
                    .map_err(|_| anyhow::anyhow!("patch verification worker panicked"))?
            })
            .collect::<Result<Vec<_>>>()
    })?;
    let changes: BTreeMap<_, _> = groups.into_iter().flatten().collect();
    if changes.is_empty() && original == packed {
        return Ok(());
    }
    if !matches_single_dex(&sources, packed)? {
        verify_assembled_parts(&sources, packed, &changes, next_part)?;
    }
    for (name, count) in changes.into_values().flatten() {
        *coverage.entry(name).or_default() += count;
    }
    Ok(())
}

fn matches_single_dex(sources: &[(String, String)], packed: &[u8]) -> Result<bool> {
    let actual = smali::class_sources(packed)?;
    if actual.len() != sources.len() {
        return Ok(false);
    }
    let mut different = Vec::new();
    for (name, expected) in sources {
        match actual.get(name) {
            None => return Ok(false),
            Some(body) if body != expected => different.push((name, expected)),
            Some(_) => {}
        }
    }
    if different.is_empty() {
        return Ok(true);
    }
    // Patched sources can use symbolic labels and register aliases. Assemble
    // just these classes first. Pool-dependent encodings may need the full DEX.
    let Ok(normalized) = smali::assemble_sources(different.iter().copied().map(Ok)) else {
        return Ok(false);
    };
    let normalized = smali::class_sources(&normalized)?;
    Ok(normalized.len() == different.len()
        && different
            .iter()
            .all(|&(name, _)| normalized.get(name) == actual.get(name)))
}

fn verify_assembled_parts(
    sources: &[(String, String)],
    packed: &[u8],
    changes: &BTreeMap<String, Vec<(&'static str, usize)>>,
    mut next_part: impl FnMut() -> Result<Vec<u8>>,
) -> Result<()> {
    // Reassembly resolves label addresses, register aliases and DEX pool indices.
    let parts = smali::assemble_parts(sources)?;
    for (index, expected) in parts.iter().enumerate() {
        let additional;
        let packed = if index == 0 {
            packed
        } else {
            additional = next_part()?;
            &additional
        };
        if expected == packed {
            continue;
        }
        let expected = smali::class_sources(expected)?;
        let actual = smali::class_sources(packed)?;
        for (class, body) in &expected {
            if actual.get(class) != Some(body) {
                let names: Vec<_> = changes
                    .get(class)
                    .into_iter()
                    .flatten()
                    .map(|(name, _)| *name)
                    .collect();
                bail!(
                    "class {class} differs from expected code (patches: {})",
                    names.join(", ")
                );
            }
        }
        ensure!(
            actual.len() == expected.len(),
            "unexpected additional classes in host DEX"
        );
    }
    Ok(())
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::io::Write;
    use zip::ZipWriter;
    use zip::write::SimpleFileOptions;

    fn zip(entries: &[(&str, &[u8])]) -> Vec<u8> {
        let mut writer = ZipWriter::new(Cursor::new(Vec::new()));
        for &(name, bytes) in entries {
            writer
                .start_file(name, SimpleFileOptions::default())
                .unwrap();
            writer.write_all(bytes).unwrap();
        }
        writer.finish().unwrap().into_inner()
    }

    fn dex(source: &str) -> Vec<u8> {
        smali::assemble_sources([Ok(("fixture", source))]).unwrap()
    }

    #[test]
    fn verification_rejects_an_unrelated_instruction_change_or_extra_class() {
        let body = ".class public LOriginal;\n.super Ljava/lang/Object;\n.method public static value()I\n    .registers 1\n    const/4 v0, 0x1\n    return v0\n.end method\n";
        let source = dex(body);
        let extra = ".class public LExtra;\n.super Ljava/lang/Object;\n";
        let extra_class =
            smali::assemble_sources([Ok(("original", body)), Ok(("extra", extra))]).unwrap();
        for packed in [dex(&body.replace("0x1", "0x2")), extra_class] {
            let result = verify_dex(&source, &packed, false, &mut Coverage::new(), || {
                bail!("unexpected overflow")
            });
            assert!(result.is_err());
        }
    }

    #[test]
    fn missing_required_rule_fails_even_when_other_rules_matched() {
        let mut coverage: Coverage = PatchPipeline::standard()
            .names()
            .chain(PatchPipeline::dynamic_feature().names())
            .map(|name| (name, 1))
            .collect();
        coverage.remove("add settings entry");
        coverage.remove("remove obsolete stats hooks");
        verify_coverage(&coverage).unwrap();
        coverage.remove("extend offline limits");
        assert!(
            verify_coverage(&coverage)
                .unwrap_err()
                .to_string()
                .contains("extend offline limits")
        );
    }

    #[test]
    fn verifies_different_rules_in_base_and_secondary_module_dex() {
        let base = ".class public LExample;\n.super Ljava/lang/Object;\n.method public static country(Ljava/util/Locale;)Ljava/lang/String;\n    .locals 1\n    invoke-virtual {p0}, Ljava/util/Locale;->getCountry()Ljava/lang/String;\n    move-result-object v0\n    return-object v0\n.end method\n";
        let catalog = include_str!("../../../../../tests/fixtures/bubbles/47.1.3/Catalog.smali");
        let base_patched = PatchPipeline::standard().apply(base).unwrap().content;
        let catalog_patched = PatchPipeline::dynamic_feature()
            .apply(catalog)
            .unwrap()
            .content;
        let build = |base: &str, catalog: &str| {
            let module = zip(&[
                (
                    "classes.dex",
                    &dex(".class public LEmpty;\n.super Ljava/lang/Object;\n"),
                ),
                ("classes2.dex", &dex(catalog)),
            ]);
            zip(&[
                ("classes.dex", &dex(base)),
                ("lib/arm64-v8a/libdex_fixture.so", &module),
            ])
        };
        let source = build(base, catalog);
        let verify = |built| {
            let mut coverage = Coverage::new();
            verify_apk(
                &mut ZipArchive::new(Cursor::new(&source)).unwrap(),
                &mut ZipArchive::new(Cursor::new(built)).unwrap(),
                "arm64-v8a",
                &mut coverage,
            )?;
            Ok::<_, anyhow::Error>(coverage)
        };
        let ok = verify(build(&base_patched, &catalog_patched)).unwrap();
        assert!(
            ok.contains_key("baseline regex rules") && ok.contains_key("show all chat bubbles")
        );
        let missing_base = verify(build(base, &catalog_patched)).unwrap_err();
        assert!(format!("{missing_base:#}").contains("baseline regex rules"));
        // A single lost call must fail even though the same method is used elsewhere.
        let partial =
            catalog_patched.replacen("->fotokAllBubbleCategory()", "->missingCategory()", 1);
        let missing_call = verify(build(&base_patched, &partial)).unwrap_err();
        assert!(format!("{missing_call:#}").contains("classes2.dex"));
        assert!(format!("{missing_call:#}").contains("show all chat bubbles"));
    }
}
