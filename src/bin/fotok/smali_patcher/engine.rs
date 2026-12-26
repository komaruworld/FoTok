use std::fs;
use std::path::{Path, PathBuf};
use std::thread;

use anyhow::{Result, anyhow};

use super::transforms::PatchPipeline;
use super::workspace::{SmaliWorkspace, write_patch_summary};

#[derive(Debug, Clone, Default)]
pub struct PatchOptions {
    pub external_bridge_dex: bool,
    pub summary_file: Option<PathBuf>,
    /// Patch a dynamic feature DEX: only its own hooks, no bridge or overlay.
    pub dynamic_feature: bool,
}

pub struct SmaliPatcher {
    options: PatchOptions,
    obfuscation_seed: Option<String>,
    workspace: SmaliWorkspace,
}

#[derive(Default)]
struct PatchStats {
    files_patched: usize,
    replacements_made: usize,
    changed_files: Vec<PathBuf>,
}

impl SmaliPatcher {
    pub fn new(root: &Path, options: PatchOptions) -> Result<Self> {
        Self::new_with_obfuscation(root, options, None)
    }

    pub fn new_with_obfuscation(
        root: &Path,
        options: PatchOptions,
        obfuscation_seed: Option<&str>,
    ) -> Result<Self> {
        Ok(Self {
            options,
            obfuscation_seed: obfuscation_seed.map(ToOwned::to_owned),
            workspace: SmaliWorkspace::discover(root)?,
        })
    }

    pub fn run(self) -> Result<()> {
        let dynamic_feature = self.options.dynamic_feature;
        if !dynamic_feature {
            self.workspace.prepare_bridge(
                self.options.external_bridge_dex,
                self.obfuscation_seed.as_deref(),
            )?;
        }

        let smali_files = self.workspace.smali_files()?;
        let patch_stats = patch_files_in_parallel(&smali_files, dynamic_feature)?;
        let mut changed_roots = self.workspace.changed_roots();
        for path in &patch_stats.changed_files {
            self.workspace.record_changed_file(path, &mut changed_roots);
        }

        let copied_files = if dynamic_feature {
            0
        } else {
            self.workspace.apply_overlay()?
        };
        if copied_files > 0 {
            println!("Applied {} smali overlay files.", copied_files);
        }

        println!(
            "Patched {} files, {} replacements made.",
            patch_stats.files_patched, patch_stats.replacements_made
        );
        if let Some(summary_file) = &self.options.summary_file {
            write_patch_summary(summary_file, &changed_roots)?;
        }
        Ok(())
    }
}

fn patch_files_in_parallel(paths: &[PathBuf], dynamic_feature: bool) -> Result<PatchStats> {
    if paths.is_empty() {
        return Ok(PatchStats::default());
    }

    let worker_count = thread::available_parallelism()
        .map(usize::from)
        .unwrap_or(1)
        .min(paths.len());
    let chunk_size = paths.len().div_ceil(worker_count);
    let worker_stats = thread::scope(|scope| {
        let workers = paths
            .chunks(chunk_size)
            .map(|chunk| scope.spawn(move || patch_file_chunk(chunk, dynamic_feature)))
            .collect::<Vec<_>>();

        workers
            .into_iter()
            .map(|worker| {
                worker
                    .join()
                    .map_err(|_| anyhow!("smali patch worker panicked"))?
            })
            .collect::<Vec<_>>()
    });

    let mut combined = PatchStats::default();
    let mut failures = Vec::new();
    for stats in worker_stats {
        let stats = match stats {
            Ok(stats) => stats,
            Err(error) => {
                failures.push(format!("{error:#}"));
                continue;
            }
        };
        combined.files_patched += stats.files_patched;
        combined.replacements_made += stats.replacements_made;
        combined.changed_files.extend(stats.changed_files);
    }
    anyhow::ensure!(failures.is_empty(), "{}", failures.join("\n"));
    Ok(combined)
}

fn patch_file_chunk(paths: &[PathBuf], dynamic_feature: bool) -> Result<PatchStats> {
    let pipeline = if dynamic_feature {
        PatchPipeline::dynamic_feature()
    } else {
        PatchPipeline::standard()
    };
    let mut stats = PatchStats::default();
    let mut failures = Vec::new();
    for path in paths {
        let content = fs::read_to_string(path)?;
        let outcome = match pipeline.apply(&content) {
            Ok(outcome) => outcome,
            Err(error) => {
                failures.push(format!("{}: {error:#}", path.display()));
                continue;
            }
        };
        if outcome.replacements == 0 {
            continue;
        }

        fs::write(path, outcome.content)?;
        stats.files_patched += 1;
        stats.replacements_made += outcome.replacements;
        stats.changed_files.push(path.clone());
    }
    anyhow::ensure!(failures.is_empty(), "{}", failures.join("\n"));
    Ok(stats)
}

pub fn patch_dir_with_options(dir: &Path, options: PatchOptions) -> Result<()> {
    SmaliPatcher::new(dir, options)?.run()
}

pub fn patch_dir_with_options_and_obfuscation(
    dir: &Path,
    options: PatchOptions,
    obfuscation_seed: &str,
) -> Result<()> {
    SmaliPatcher::new_with_obfuscation(dir, options, Some(obfuscation_seed))?.run()
}
