use std::fs::File;
use std::io::{Seek, Write};
use std::path::{Path, PathBuf};

use anyhow::{Context, Result, bail};
use zip::write::SimpleFileOptions;
use zip::{CompressionMethod, ZipWriter};

use crate::packages::xapk_manifest;

pub struct PackDirectoryRequest {
    pub dir: PathBuf,
    pub out: PathBuf,
}

pub fn pack_directory(request: PackDirectoryRequest) -> Result<PathBuf> {
    if !request.dir.is_dir() {
        bail!("input directory does not exist: {}", request.dir.display());
    }

    let mut files = Vec::new();
    collect_files(&request.dir, &request.dir, &mut files)?;
    files.sort_by(|left, right| left.entry_name.cmp(&right.entry_name));
    let xapk_manifest = if has_xapk_extension(&request.out) {
        Some(updated_xapk_manifest(&files)?)
    } else {
        None
    };

    let output = File::create(&request.out)
        .with_context(|| format!("create output zip {}", request.out.display()))?;
    let mut writer = ZipWriter::new(output);

    for file in files {
        if file.entry_name == "manifest.json"
            && let Some(manifest) = xapk_manifest.as_deref()
        {
            add_bytes(&mut writer, manifest, &file.entry_name)?;
        } else {
            add_file(&mut writer, &file.path, &file.entry_name)?;
        }
    }

    writer.finish().context("finish output zip")?;
    Ok(request.out)
}

struct ZipFileEntry {
    path: PathBuf,
    entry_name: String,
}

fn has_xapk_extension(path: &Path) -> bool {
    path.extension()
        .and_then(|extension| extension.to_str())
        .is_some_and(|extension| extension.eq_ignore_ascii_case("xapk"))
}

fn updated_xapk_manifest(files: &[ZipFileEntry]) -> Result<Vec<u8>> {
    let manifest = files
        .iter()
        .find(|file| file.entry_name == "manifest.json")
        .context("XAPK input directory is missing manifest.json")?;
    let total_size = files
        .iter()
        .filter(|file| is_top_level_apk(&file.entry_name))
        .try_fold(0_u64, |total, file| {
            let size = file
                .path
                .metadata()
                .with_context(|| format!("read metadata for {}", file.path.display()))?
                .len();
            total
                .checked_add(size)
                .context("top-level XAPK APK sizes overflow u64")
        })?;
    if total_size == 0 {
        bail!("XAPK input directory contains no non-empty top-level APK entries");
    }

    let bytes = std::fs::read(&manifest.path)
        .with_context(|| format!("read {}", manifest.path.display()))?;
    xapk_manifest::update_total_size(&bytes, total_size)
}

fn is_top_level_apk(entry_name: &str) -> bool {
    !entry_name.contains('/') && entry_name.ends_with(".apk")
}

fn collect_files(root: &Path, dir: &Path, files: &mut Vec<ZipFileEntry>) -> Result<()> {
    for entry in std::fs::read_dir(dir).with_context(|| format!("read dir {}", dir.display()))? {
        let entry = entry?;
        let path = entry.path();
        if path.is_dir() {
            collect_files(root, &path, files)?;
            continue;
        }
        if !path.is_file() {
            continue;
        }

        let relative = path
            .strip_prefix(root)
            .with_context(|| format!("strip root prefix from {}", path.display()))?;
        let entry_name = relative
            .components()
            .map(|component| component.as_os_str().to_string_lossy())
            .collect::<Vec<_>>()
            .join("/");
        files.push(ZipFileEntry { path, entry_name });
    }
    Ok(())
}

fn add_file<W: Write + Seek>(
    writer: &mut ZipWriter<W>,
    path: &Path,
    entry_name: &str,
) -> Result<()> {
    let compression = if entry_name.ends_with(".apk") {
        CompressionMethod::Stored
    } else {
        CompressionMethod::Deflated
    };
    let options = SimpleFileOptions::default().compression_method(compression);
    writer.start_file(entry_name, options)?;

    let mut file = File::open(path).with_context(|| format!("open {}", path.display()))?;
    std::io::copy(&mut file, writer)?;
    Ok(())
}

fn add_bytes<W: Write + Seek>(
    writer: &mut ZipWriter<W>,
    bytes: &[u8],
    entry_name: &str,
) -> Result<()> {
    let options = SimpleFileOptions::default().compression_method(CompressionMethod::Deflated);
    writer.start_file(entry_name, options)?;
    writer.write_all(bytes)?;
    Ok(())
}

#[cfg(test)]
mod tests {
    use std::fs;
    use std::io::Read;
    use std::path::PathBuf;
    use std::time::{SystemTime, UNIX_EPOCH};

    use zip::{CompressionMethod, ZipArchive};

    use super::{PackDirectoryRequest, pack_directory};

    #[test]
    fn pack_directory_synchronizes_xapk_total_size() {
        let dir = temp_dir("fotok-pack-dir");
        let input = dir.join("input");
        fs::create_dir_all(input.join("nested")).expect("create input");
        fs::write(input.join("base.apk"), b"apk").expect("write apk");
        fs::write(input.join("config.en.apk"), b"split").expect("write split apk");
        fs::write(input.join("nested").join("ignored.apk"), b"ignored").expect("write nested apk");
        fs::write(input.join("manifest.json"), br#"{"total_size":1}"#).expect("write json");
        let out = dir.join("out.xapk");

        pack_directory(PackDirectoryRequest {
            dir: input,
            out: out.clone(),
        })
        .expect("pack dir");

        let file = fs::File::open(out).expect("open output");
        let mut archive = ZipArchive::new(file).expect("read zip");
        let apk_entry = archive.by_name("base.apk").expect("base apk entry");
        assert_eq!(apk_entry.compression(), CompressionMethod::Stored);
        drop(apk_entry);
        let manifest: serde_json::Value =
            serde_json::from_slice(&read_entry(&mut archive, "manifest.json"))
                .expect("parse manifest");
        assert_eq!(manifest["total_size"], 8);

        fs::remove_dir_all(dir).ok();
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
