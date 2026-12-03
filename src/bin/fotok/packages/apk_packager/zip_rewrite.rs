use std::collections::HashSet;
use std::fs::File;
use std::io::{Read, Seek, Write};
use std::path::{Path, PathBuf};

use anyhow::{Context, Result};
use zip::write::SimpleFileOptions;
use zip::{CompressionMethod, ZipArchive, ZipWriter};

pub(crate) struct ApkEntryReplacement {
    pub(crate) name: String,
    pub(crate) content: ReplacementContent,
    pub(crate) compression: CompressionMethod,
    pub(crate) unix_permissions: Option<u32>,
}

pub(crate) enum ReplacementContent {
    Bytes(Vec<u8>),
    File(PathBuf),
}

pub(crate) fn read_apk_entry(apk: &Path, entry_name: &str) -> Result<Vec<u8>> {
    let input = File::open(apk).with_context(|| format!("open input APK {}", apk.display()))?;
    let mut archive = ZipArchive::new(input).context("read APK as zip archive")?;
    let mut entry = archive
        .by_name(entry_name)
        .with_context(|| format!("read APK entry {entry_name}"))?;
    let mut content = Vec::new();
    entry
        .read_to_end(&mut content)
        .with_context(|| format!("read APK entry bytes {entry_name}"))?;
    Ok(content)
}

pub(crate) fn rewrite_apk_entries(
    apk: &Path,
    out: &Path,
    replacements: Vec<ApkEntryReplacement>,
) -> Result<()> {
    let input = File::open(apk).with_context(|| format!("open input APK {}", apk.display()))?;
    let mut archive = ZipArchive::new(input).context("read APK as zip archive")?;
    let output =
        File::create(out).with_context(|| format!("create output APK {}", out.display()))?;
    let mut writer = ZipWriter::new(output);
    let mut seen = HashSet::new();
    let replacement_names = replacements
        .iter()
        .map(|replacement| replacement.name.clone())
        .collect::<HashSet<_>>();

    copy_existing_entries(&mut archive, &mut writer, &replacement_names, &mut seen)?;
    for replacement in replacements {
        add_replacement_entry(&mut writer, replacement)?;
    }
    writer.finish().context("finish output APK")?;
    Ok(())
}

fn copy_existing_entries<R: Read + Seek, W: Write + Seek>(
    archive: &mut ZipArchive<R>,
    writer: &mut ZipWriter<W>,
    replacement_entries: &HashSet<String>,
    seen: &mut HashSet<String>,
) -> Result<()> {
    for index in 0..archive.len() {
        let mut entry = archive.by_index(index)?;
        let name = entry.name().to_string();
        if replacement_entries.contains(&name) || !seen.insert(name.clone()) {
            continue;
        }

        if name == "resources.arsc" && entry.compression() != CompressionMethod::Stored {
            writer.start_file(name, options_for_existing_entry(&entry, "resources.arsc"))?;
            std::io::copy(&mut entry, writer)?;
        } else {
            writer.raw_copy_file(entry)?;
        }
    }
    Ok(())
}

fn add_replacement_entry<W: Write + Seek>(
    writer: &mut ZipWriter<W>,
    replacement: ApkEntryReplacement,
) -> Result<()> {
    let mut options = SimpleFileOptions::default().compression_method(replacement.compression);
    if let Some(mode) = replacement.unix_permissions {
        options = options.unix_permissions(mode);
    }
    writer.start_file(replacement.name, options)?;
    match replacement.content {
        ReplacementContent::Bytes(bytes) => writer.write_all(&bytes)?,
        ReplacementContent::File(path) => {
            let mut file = File::open(&path).with_context(|| format!("open {}", path.display()))?;
            std::io::copy(&mut file, writer)?;
        }
    }
    Ok(())
}

fn options_for_existing_entry(entry: &zip::read::ZipFile<'_>, name: &str) -> SimpleFileOptions {
    let compression = if name == "resources.arsc" {
        CompressionMethod::Stored
    } else {
        entry.compression()
    };
    let mut options = SimpleFileOptions::default().compression_method(compression);
    if let Some(mode) = entry.unix_mode() {
        options = options.unix_permissions(mode);
    }
    options
}

#[cfg(test)]
mod tests {
    use std::fs;
    use std::io::{Read, Write};
    use std::path::{Path, PathBuf};
    use std::time::{SystemTime, UNIX_EPOCH};

    use zip::write::SimpleFileOptions;
    use zip::{CompressionMethod, ZipArchive, ZipWriter};

    use super::super::{EmbedSoRequest, embed_so};

    #[test]
    fn embed_so_rewrites_apk_without_unpacking_and_stores_resources() {
        let dir = temp_dir("fotok-apk-packager");
        fs::create_dir_all(&dir).expect("create temp dir");
        let apk = dir.join("input.apk");
        let out = dir.join("out.apk");
        let so = dir.join("libfotok.so");
        fs::write(&so, b"new-so").expect("write so");
        write_test_apk(&apk);

        let result = embed_so(EmbedSoRequest {
            apk: apk.clone(),
            so,
            abi_dir: "arm64-v8a".to_string(),
            out: out.clone(),
            lib_name: None,
        })
        .expect("embed so");

        assert_eq!(result.apk_entry, "lib/arm64-v8a/libfotok.so");
        let file = fs::File::open(out).expect("open out apk");
        let mut archive = ZipArchive::new(file).expect("read out apk");
        assert_eq!(read_entry(&mut archive, "classes.dex"), b"classes".to_vec());
        assert_eq!(
            read_entry(&mut archive, "lib/arm64-v8a/libfotok.so"),
            b"new-so".to_vec()
        );
        let resources = archive
            .by_name("resources.arsc")
            .expect("resources entry exists");
        assert_eq!(resources.compression(), CompressionMethod::Stored);

        fs::remove_dir_all(dir).ok();
    }

    fn write_test_apk(path: &Path) {
        let file = fs::File::create(path).expect("create apk");
        let mut writer = ZipWriter::new(file);
        let deflated = SimpleFileOptions::default().compression_method(CompressionMethod::Deflated);
        writer
            .start_file("classes.dex", deflated)
            .expect("start classes");
        writer.write_all(b"classes").expect("write classes");
        writer
            .start_file("resources.arsc", deflated)
            .expect("start resources");
        writer.write_all(b"resources").expect("write resources");
        writer.finish().expect("finish apk");
    }

    fn read_entry<R: Read + std::io::Seek>(archive: &mut ZipArchive<R>, name: &str) -> Vec<u8> {
        let mut entry = archive.by_name(name).expect("entry exists");
        let mut content = Vec::new();
        entry.read_to_end(&mut content).expect("read entry");
        content
    }

    fn temp_dir(prefix: &str) -> PathBuf {
        let nonce = SystemTime::now()
            .duration_since(UNIX_EPOCH)
            .expect("system time")
            .as_nanos();
        std::env::temp_dir().join(format!("{prefix}-{nonce}"))
    }
}
