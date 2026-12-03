use std::path::Path;

use anyhow::{Result, bail};

mod embed_so;
mod launcher_icon_apk;
mod manifest_apk;
mod replace_entries;
mod zip_rewrite;

pub use embed_so::{EmbedSoRequest, embed_so};
pub use launcher_icon_apk::{PatchLauncherIconApkRequest, patch_launcher_icon_apk};
pub use manifest_apk::{PatchManifestApkRequest, patch_manifest_apk};
pub use replace_entries::{EntryFileReplacement, ReplaceApkEntriesRequest, replace_apk_entries};

fn validate_apk_paths(apk: &Path, out: &Path) -> Result<()> {
    if !apk.is_file() {
        bail!("input APK does not exist: {}", apk.display());
    }
    if out == apk {
        bail!("output APK must be different from input APK");
    }
    Ok(())
}
