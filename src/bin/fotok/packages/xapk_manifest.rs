use std::collections::BTreeSet;

use anyhow::{Context, Result, bail};
use serde::Deserialize;
use serde_json::{Number, Value};

#[derive(Debug, Deserialize)]
struct XapkManifest {
    package_name: String,
    total_size: u64,
    split_configs: Vec<String>,
    split_apks: Vec<XapkSplitApk>,
}

#[derive(Debug, Deserialize)]
struct XapkSplitApk {
    file: String,
    id: String,
}

pub fn update_total_size(manifest: &[u8], total_size: u64) -> Result<Vec<u8>> {
    let mut value: Value = serde_json::from_slice(manifest).context("parse XAPK manifest.json")?;
    let object = value
        .as_object_mut()
        .context("XAPK manifest.json must contain a JSON object")?;
    object.insert(
        "total_size".to_string(),
        Value::Number(Number::from(total_size)),
    );

    let mut updated = serde_json::to_vec_pretty(&value).context("serialize XAPK manifest.json")?;
    updated.push(b'\n');
    Ok(updated)
}

pub fn verify(
    manifest: &[u8],
    expected_package_name: &str,
    expected_base_apk: &str,
    actual_apks: &[(String, u64)],
) -> Result<()> {
    let manifest: XapkManifest =
        serde_json::from_slice(manifest).context("parse XAPK manifest.json")?;
    if manifest.package_name != expected_package_name {
        bail!(
            "XAPK manifest package_name is {}, expected {expected_package_name}",
            manifest.package_name
        );
    }

    let (actual_files, actual_total_size) = collect_actual_apks(actual_apks)?;
    if manifest.total_size != actual_total_size {
        bail!(
            "XAPK manifest total_size is {}, actual top-level APK size is {actual_total_size}",
            manifest.total_size
        );
    }

    let mut manifest_files = BTreeSet::new();
    let mut manifest_ids = BTreeSet::new();
    for split in &manifest.split_apks {
        if !manifest_files.insert(split.file.clone()) {
            bail!(
                "XAPK manifest split_apks contains duplicate file {}",
                split.file
            );
        }
        if !manifest_ids.insert(split.id.clone()) {
            bail!(
                "XAPK manifest split_apks contains duplicate id {}",
                split.id
            );
        }
    }

    let base_entries = manifest
        .split_apks
        .iter()
        .filter(|split| split.id == "base")
        .collect::<Vec<_>>();
    match base_entries.as_slice() {
        [base] if base.file == expected_base_apk => {}
        [base] => bail!(
            "XAPK manifest base APK is {}, expected {expected_base_apk}",
            base.file
        ),
        [] => bail!("XAPK manifest split_apks is missing the base APK"),
        _ => bail!("XAPK manifest split_apks contains multiple base APKs"),
    }

    if manifest_files != actual_files {
        let missing = manifest_files
            .difference(&actual_files)
            .cloned()
            .collect::<Vec<_>>();
        let unlisted = actual_files
            .difference(&manifest_files)
            .cloned()
            .collect::<Vec<_>>();
        bail!(
            "XAPK manifest APK coverage mismatch; missing from archive: {}; unlisted in manifest: {}",
            display_names(&missing),
            display_names(&unlisted)
        );
    }

    let split_ids = manifest
        .split_apks
        .iter()
        .filter(|split| split.id != "base")
        .map(|split| split.id.clone())
        .collect::<BTreeSet<_>>();
    let split_configs = manifest
        .split_configs
        .iter()
        .cloned()
        .collect::<BTreeSet<_>>();
    if split_configs.len() != manifest.split_configs.len() {
        bail!("XAPK manifest split_configs contains duplicate entries");
    }
    if split_configs != split_ids {
        let missing = split_configs
            .difference(&split_ids)
            .cloned()
            .collect::<Vec<_>>();
        let unlisted = split_ids
            .difference(&split_configs)
            .cloned()
            .collect::<Vec<_>>();
        bail!(
            "XAPK manifest split coverage mismatch; configs without APKs: {}; APKs without configs: {}",
            display_names(&missing),
            display_names(&unlisted)
        );
    }

    Ok(())
}

fn collect_actual_apks(actual_apks: &[(String, u64)]) -> Result<(BTreeSet<String>, u64)> {
    let mut files = BTreeSet::new();
    let mut total_size = 0_u64;
    for (file, size) in actual_apks {
        if !files.insert(file.clone()) {
            bail!("XAPK contains duplicate top-level APK entry {file}");
        }
        total_size = total_size
            .checked_add(*size)
            .context("top-level XAPK APK sizes overflow u64")?;
    }
    if files.is_empty() {
        bail!("XAPK contains no top-level APK entries");
    }
    Ok((files, total_size))
}

fn display_names(names: &[String]) -> String {
    if names.is_empty() {
        "none".to_string()
    } else {
        names.join(", ")
    }
}
