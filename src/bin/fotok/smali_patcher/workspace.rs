use std::collections::BTreeMap;
use std::fs;
use std::path::{Path, PathBuf};

use anyhow::{Context, Result};

use super::bridge::{
    BRIDGE_SMALI_FILES, OBSOLETE_BRIDGE_SMALI_FILES, TIKTOK_API_SMALI_FILE, copy_smali_overlay,
    write_bridge_smali, write_bridge_smali_with_seed,
};

const SMALI_OVERLAY_DIR: &str = "android/overlays/smali";

pub(super) struct SmaliWorkspace {
    root: PathBuf,
    bridge_root: PathBuf,
    bridge_dir: PathBuf,
    patch_roots: Vec<PathBuf>,
}

impl SmaliWorkspace {
    pub(super) fn discover(root: &Path) -> Result<Self> {
        if !root.is_dir() {
            anyhow::bail!("Path is not a directory: {}", root.display());
        }

        let mut smali_dirs = Vec::new();
        for entry in fs::read_dir(root)? {
            let path = entry?.path();
            if !path.is_dir() {
                continue;
            }
            let name = path.file_name().unwrap_or_default().to_string_lossy();
            if name == "smali" || name.starts_with("smali_classes") {
                smali_dirs.push(path);
            }
        }
        smali_dirs.sort_by(|left, right| left.file_name().cmp(&right.file_name()));

        let bridge_root = smali_dirs
            .first()
            .cloned()
            .unwrap_or_else(|| root.join("smali"));
        let patch_roots = if smali_dirs.is_empty() {
            vec![bridge_root.clone()]
        } else {
            smali_dirs
        };
        let bridge_dir = bridge_root.join("dev").join("fotok").join("bridge");

        Ok(Self {
            root: root.to_path_buf(),
            bridge_root,
            bridge_dir,
            patch_roots,
        })
    }

    pub(super) fn prepare_bridge(
        &self,
        external_bridge_dex: bool,
        obfuscation_seed: Option<&str>,
    ) -> Result<()> {
        fs::create_dir_all(&self.bridge_dir)?;

        for smali_dir in &self.patch_roots {
            let cleanup_bridge_dir = smali_dir.join("dev").join("fotok").join("bridge");
            if smali_dir != &self.bridge_root {
                let bridge_names = BRIDGE_SMALI_FILES
                    .iter()
                    .map(|(name, _)| *name)
                    .chain([TIKTOK_API_SMALI_FILE]);
                for name in bridge_names {
                    let duplicate_path = cleanup_bridge_dir.join(name);
                    if duplicate_path.exists() {
                        fs::remove_file(duplicate_path)?;
                    }
                }
            }
            for name in OBSOLETE_BRIDGE_SMALI_FILES {
                let obsolete_path = cleanup_bridge_dir.join(name);
                if obsolete_path.exists() {
                    fs::remove_file(obsolete_path)?;
                }
            }
        }

        if !external_bridge_dex {
            if let Some(obfuscation_seed) = obfuscation_seed {
                write_bridge_smali_with_seed(&self.bridge_root, Some(obfuscation_seed))?;
            } else {
                write_bridge_smali(&self.bridge_root)?;
            }
        }
        Ok(())
    }

    pub(super) fn smali_files(&self) -> Result<Vec<PathBuf>> {
        let mut stack = vec![self.root.clone()];
        let mut files = Vec::new();

        while let Some(current_dir) = stack.pop() {
            for entry in fs::read_dir(&current_dir)? {
                let path = entry?.path();
                if path.is_dir() {
                    stack.push(path);
                } else if path
                    .extension()
                    .is_some_and(|extension| extension == "smali")
                    && !path.starts_with(&self.bridge_dir)
                {
                    files.push(path);
                }
            }
        }
        Ok(files)
    }

    pub(super) fn changed_roots(&self) -> BTreeMap<String, usize> {
        self.patch_roots
            .iter()
            .filter_map(|root| smali_root_label(root).map(|label| (label, 0)))
            .collect()
    }

    pub(super) fn record_changed_file(
        &self,
        path: &Path,
        changed_roots: &mut BTreeMap<String, usize>,
    ) {
        if let Some(label) = smali_root_for_path(path, &self.patch_roots) {
            *changed_roots.entry(label).or_insert(0) += 1;
        }
    }

    pub(super) fn apply_overlay(&self) -> Result<usize> {
        let overlay_dir = crate::project::root()?.join(SMALI_OVERLAY_DIR);
        if !overlay_dir.is_dir() {
            return Ok(0);
        }
        copy_smali_overlay(&overlay_dir, &self.bridge_root)
    }
}

pub(super) fn write_patch_summary(
    summary_file: &Path,
    changed_roots: &BTreeMap<String, usize>,
) -> Result<()> {
    let mut output = String::new();
    for (root, changed_files) in changed_roots {
        output.push_str(root);
        output.push('\t');
        output.push_str(&changed_files.to_string());
        output.push('\n');
    }
    fs::write(summary_file, output)
        .with_context(|| format!("write patch summary {}", summary_file.display()))
}

fn smali_root_label(root: &Path) -> Option<String> {
    root.file_name()
        .and_then(|name| name.to_str())
        .map(ToOwned::to_owned)
}

fn smali_root_for_path(path: &Path, roots: &[PathBuf]) -> Option<String> {
    roots
        .iter()
        .filter(|root| path.starts_with(root))
        .max_by_key(|root| root.components().count())
        .and_then(|root| smali_root_label(root))
}
