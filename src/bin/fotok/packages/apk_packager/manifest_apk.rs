use std::path::PathBuf;

use anyhow::Result;
use zip::CompressionMethod;

use super::validate_apk_paths;
use super::zip_rewrite::{
    ApkEntryReplacement, ReplacementContent, read_apk_entry, rewrite_apk_entries,
};

pub struct PatchManifestApkRequest {
    pub apk: PathBuf,
    pub out: PathBuf,
    pub activity_name: String,
    pub provider_name: String,
    pub provider_authority: String,
}

pub struct PatchManifestApkResult {
    pub output_apk: PathBuf,
}

pub fn patch_manifest_apk(request: PatchManifestApkRequest) -> Result<PatchManifestApkResult> {
    validate_apk_paths(&request.apk, &request.out)?;

    let manifest = read_apk_entry(&request.apk, "AndroidManifest.xml")?;
    let patched = crate::packages::manifest_patcher::patch_manifest_components(
        &manifest,
        &request.activity_name,
        &request.provider_name,
        &request.provider_authority,
    )?;
    let replacement = ApkEntryReplacement {
        name: "AndroidManifest.xml".to_string(),
        content: ReplacementContent::Bytes(patched),
        compression: CompressionMethod::Deflated,
        unix_permissions: None,
    };
    rewrite_apk_entries(&request.apk, &request.out, vec![replacement])?;

    Ok(PatchManifestApkResult {
        output_apk: request.out,
    })
}
