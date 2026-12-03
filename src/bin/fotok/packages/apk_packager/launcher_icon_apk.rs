use std::path::PathBuf;

use anyhow::Result;
use zip::CompressionMethod;

use super::validate_apk_paths;
use super::zip_rewrite::{
    ApkEntryReplacement, ReplacementContent, read_apk_entry, rewrite_apk_entries,
};

const GITLAB_ICON_HDPI: &[u8] = include_bytes!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/assets/app_icon/gitlab-hdpi.png"
));
const GITLAB_ICON_XHDPI: &[u8] = include_bytes!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/assets/app_icon/gitlab-xhdpi.png"
));
const GITLAB_ICON_XXHDPI: &[u8] = include_bytes!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/assets/app_icon/gitlab-xxhdpi.png"
));
const FOTOK_ICON_HDPI: &[u8] = include_bytes!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/assets/app_icon/fotok-hdpi.png"
));
const FOTOK_ICON_XHDPI: &[u8] = include_bytes!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/assets/app_icon/fotok-xhdpi.png"
));
const FOTOK_ICON_XXHDPI: &[u8] = include_bytes!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/assets/app_icon/fotok-xxhdpi.png"
));
const FOTOK_ADAPTIVE_ICON: &[u8] = include_bytes!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/assets/app_icon/fotok-adaptive.bin.xml"
));

pub struct PatchLauncherIconApkRequest {
    pub apk: PathBuf,
    pub out: PathBuf,
}

pub struct PatchLauncherIconApkResult {
    pub output_apk: PathBuf,
}

pub fn patch_launcher_icon_apk(
    request: PatchLauncherIconApkRequest,
) -> Result<PatchLauncherIconApkResult> {
    validate_apk_paths(&request.apk, &request.out)?;

    let resources = read_apk_entry(&request.apk, "resources.arsc")?;
    let patched_resources =
        crate::packages::resource_table_patcher::patch_fotok_adaptive_icon(&resources)?;
    let patched_resources =
        crate::packages::resource_table_patcher::patch_gitlab_icon(&patched_resources)?;
    if !crate::packages::resource_table_patcher::has_fotok_adaptive_icon(&patched_resources)? {
        anyhow::bail!("failed to add the FoTok adaptive launcher icon resource");
    }
    if !crate::packages::resource_table_patcher::has_gitlab_icon(&patched_resources)? {
        anyhow::bail!("failed to add GitLab launcher icon resource references");
    }
    let replacements = vec![
        bytes_replacement(
            "resources.arsc",
            patched_resources,
            CompressionMethod::Stored,
        ),
        bytes_replacement(
            "res/al/d.png",
            GITLAB_ICON_HDPI.to_vec(),
            CompressionMethod::Deflated,
        ),
        bytes_replacement(
            "res/am/d.png",
            GITLAB_ICON_XHDPI.to_vec(),
            CompressionMethod::Deflated,
        ),
        bytes_replacement(
            "res/an/d.png",
            GITLAB_ICON_XXHDPI.to_vec(),
            CompressionMethod::Deflated,
        ),
        bytes_replacement(
            "res/al/e.png",
            FOTOK_ICON_HDPI.to_vec(),
            CompressionMethod::Deflated,
        ),
        bytes_replacement(
            "res/am/e.png",
            FOTOK_ICON_XHDPI.to_vec(),
            CompressionMethod::Deflated,
        ),
        bytes_replacement(
            "res/an/e.png",
            FOTOK_ICON_XXHDPI.to_vec(),
            CompressionMethod::Deflated,
        ),
        bytes_replacement(
            crate::packages::resource_table_patcher::FOTOK_ADAPTIVE_ICON_PATH,
            FOTOK_ADAPTIVE_ICON.to_vec(),
            CompressionMethod::Deflated,
        ),
    ];
    rewrite_apk_entries(&request.apk, &request.out, replacements)?;

    Ok(PatchLauncherIconApkResult {
        output_apk: request.out,
    })
}

fn bytes_replacement(
    name: &str,
    bytes: Vec<u8>,
    compression: CompressionMethod,
) -> ApkEntryReplacement {
    ApkEntryReplacement {
        name: name.to_string(),
        content: ReplacementContent::Bytes(bytes),
        compression,
        unix_permissions: None,
    }
}
