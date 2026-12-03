use std::path::PathBuf;

use anyhow::{Context, Result, bail};
use zip::CompressionMethod;

use super::validate_apk_paths;
use super::zip_rewrite::{ApkEntryReplacement, ReplacementContent, rewrite_apk_entries};

pub struct ReplaceApkEntriesRequest {
    pub apk: PathBuf,
    pub out: PathBuf,
    pub entries: Vec<EntryFileReplacement>,
}

pub struct EntryFileReplacement {
    pub entry_name: String,
    pub file: PathBuf,
    pub stored: bool,
    pub unix_permissions: Option<u32>,
}

pub fn replace_apk_entries(request: ReplaceApkEntriesRequest) -> Result<()> {
    validate_apk_paths(&request.apk, &request.out)?;
    if request.entries.is_empty() {
        bail!("at least one --entry replacement is required");
    }

    let mut replacements = Vec::with_capacity(request.entries.len());
    for entry in request.entries {
        validate_entry_name(&entry.entry_name)?;
        if !entry.file.is_file() {
            bail!("replacement file does not exist: {}", entry.file.display());
        }

        replacements.push(ApkEntryReplacement {
            name: entry.entry_name,
            content: ReplacementContent::File(entry.file),
            compression: if entry.stored {
                CompressionMethod::Stored
            } else {
                CompressionMethod::Deflated
            },
            unix_permissions: entry.unix_permissions,
        });
    }

    rewrite_apk_entries(&request.apk, &request.out, replacements)
}

fn validate_entry_name(entry_name: &str) -> Result<()> {
    if entry_name.is_empty() {
        bail!("APK entry name must not be empty");
    }
    if entry_name.starts_with('/') || entry_name.contains("..") {
        bail!("unsafe APK entry name: {entry_name}");
    }
    entry_name
        .chars()
        .all(|ch| ch != '\0')
        .then_some(())
        .context("APK entry name contains a NUL byte")
}
