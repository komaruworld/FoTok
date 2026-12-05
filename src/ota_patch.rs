//! Byte-exact APK updates, versioned independently of the application.
//!
//! The header contains the APK lengths and SHA-256 digests, followed by a Zstd
//! stream of copy, literal and deflate-delta records. APK records are ordered by
//! destination offset. File names from ZIP metadata never become local paths.

use std::fs::File;
use std::io::{self, BufReader, BufWriter, Read, Seek, SeekFrom, Write};
use std::path::Path;

use anyhow::{Context, Result, ensure};
use flate2::Compression;
use flate2::read::DeflateDecoder;
use flate2::write::DeflateEncoder;
use sha2::{Digest, Sha256};
use tempfile::NamedTempFile;

#[cfg(feature = "cli")]
mod create;
#[cfg(feature = "cli")]
pub use create::create;

const MAGIC: &[u8; 8] = b"FOTKOTA1";
const COPY: u8 = 0;
const LITERAL: u8 = 1;
const DEFLATE_DELTA: u8 = 2;
const MAX_FILE_BYTES: u64 = 2 * 1024 * 1024 * 1024;
const MAX_ENTRY_BYTES: u64 = 32 * 1024 * 1024;
const MAX_RECORDS: usize = 1_000_000;
const WINDOW_LOG: u32 = 26;

/// Reconstructs an APK in a new file and verifies that it matches the patch.
/// The caller must authenticate the patch or the expected output independently.
pub fn apply(base: &Path, patch: &Path, output: &Path) -> Result<()> {
    let mut patch = BufReader::new(open_regular(patch)?);
    let mut magic = [0; MAGIC.len()];
    patch.read_exact(&mut magic)?;
    ensure!(&magic == MAGIC, "unsupported FoTok OTA patch format");
    let base_size = read_number(&mut patch)?;
    let output_size = read_number(&mut patch)?;
    ensure!(
        (1..=MAX_FILE_BYTES).contains(&output_size),
        "invalid OTA output size"
    );
    let mut base_hash = [0; 32];
    let mut output_hash = [0; 32];
    patch.read_exact(&mut base_hash)?;
    patch.read_exact(&mut output_hash)?;
    let mut base = BufReader::new(open_regular(base)?);
    ensure!(
        base.get_ref().metadata()?.len() == base_size && file_digest(&mut base)? == base_hash,
        "OTA base APK does not match the patch"
    );

    let mut temporary = new_output(output)?;
    {
        let mut destination = BufWriter::new(temporary.as_file_mut());
        let mut records = zstd::stream::read::Decoder::with_buffer(patch)?;
        records.window_log_max(WINDOW_LOG)?;
        let mut remaining = output_size;
        let mut count = 0;
        while remaining != 0 {
            count += 1;
            ensure!(count <= MAX_RECORDS, "too many OTA records");
            let mut tag = [0];
            records.read_exact(&mut tag)?;
            let size = read_number(&mut records)?;
            ensure!((1..=remaining).contains(&size), "invalid OTA record size");
            match tag[0] {
                COPY => {
                    let offset = read_number(&mut records)?;
                    check_range(offset, size, base_size)?;
                    base.seek(SeekFrom::Start(offset))?;
                    copy_exact(&mut base, &mut destination, size)?;
                }
                LITERAL => copy_exact(&mut records, &mut destination, size)?,
                DEFLATE_DELTA => {
                    apply_deflate_delta(
                        &mut base,
                        base_size,
                        &mut records,
                        &mut destination,
                        size,
                    )?;
                }
                _ => anyhow::bail!("unknown OTA record type"),
            }
            remaining -= size;
        }
        ensure!(
            records.read(&mut [0])? == 0,
            "unexpected data after OTA records"
        );
        destination.flush()?;
    }
    ensure!(
        file_digest(temporary.as_file_mut())? == output_hash,
        "reconstructed OTA APK hash mismatch"
    );
    publish(temporary, output)
}

fn apply_deflate_delta(
    base: &mut (impl Read + Seek),
    base_size: u64,
    records: &mut impl Read,
    output: &mut impl Write,
    size: u64,
) -> Result<()> {
    let offset = read_number(records)?;
    let compressed_size = read_number(records)?;
    let expanded_size = read_number(records)?;
    let delta_size = read_number(records)?;
    for length in [size, compressed_size, expanded_size, delta_size] {
        ensure!(
            (1..=MAX_ENTRY_BYTES).contains(&length),
            "oversized OTA deflate record"
        );
    }
    check_range(offset, compressed_size, base_size)?;
    let dictionary = read_deflate(base, offset, compressed_size)?;
    let mut delta = vec![0; usize::try_from(delta_size)?];
    records.read_exact(&mut delta)?;
    let mut decoder = zstd::stream::read::Decoder::with_dictionary(&delta[..], &dictionary)?;
    decoder.window_log_max(WINDOW_LOG)?;
    let mut expanded = vec![0; usize::try_from(expanded_size)?];
    decoder.read_exact(&mut expanded)?;
    ensure!(decoder.read(&mut [0])? == 0, "oversized OTA expanded entry");
    let compressed = deflate(&expanded)?;
    ensure!(
        compressed.len() as u64 == size,
        "OTA recompressed entry size mismatch"
    );
    output.write_all(&compressed)?;
    Ok(())
}

fn read_deflate(file: &mut (impl Read + Seek), offset: u64, size: u64) -> Result<Vec<u8>> {
    file.seek(SeekFrom::Start(offset))?;
    let mut expanded = Vec::new();
    DeflateDecoder::new(file.take(size))
        .take(MAX_ENTRY_BYTES + 1)
        .read_to_end(&mut expanded)?;
    ensure!(
        expanded.len() as u64 <= MAX_ENTRY_BYTES,
        "oversized OTA base entry"
    );
    Ok(expanded)
}

fn deflate(bytes: &[u8]) -> Result<Vec<u8>> {
    let mut encoder = DeflateEncoder::new(Vec::new(), Compression::new(6));
    encoder.write_all(bytes)?;
    Ok(encoder.finish()?)
}

fn read_number(reader: &mut impl Read) -> Result<u64> {
    let mut bytes = [0; 8];
    reader.read_exact(&mut bytes)?;
    Ok(u64::from_le_bytes(bytes))
}

fn check_range(offset: u64, size: u64, limit: u64) -> Result<()> {
    ensure!(
        offset <= limit && size <= limit - offset,
        "OTA copy range exceeds base APK"
    );
    Ok(())
}

fn copy_exact(source: &mut impl Read, output: &mut impl Write, size: u64) -> Result<()> {
    ensure!(
        io::copy(&mut source.take(size), output)? == size,
        "truncated OTA range"
    );
    Ok(())
}

fn open_regular(path: &Path) -> Result<File> {
    ensure!(
        path.metadata()?.is_file(),
        "not a regular OTA file: {}",
        path.display()
    );
    let file = File::open(path)?;
    ensure!(
        (1..=MAX_FILE_BYTES).contains(&file.metadata()?.len()),
        "invalid OTA file size: {}",
        path.display()
    );
    Ok(file)
}

fn file_digest(file: &mut (impl Read + Seek)) -> Result<[u8; 32]> {
    file.seek(SeekFrom::Start(0))?;
    let mut hash = Sha256::new();
    io::copy(file, &mut hash)?;
    Ok(hash.finalize().into())
}

fn new_output(path: &Path) -> Result<NamedTempFile> {
    ensure!(path.file_name().is_some(), "invalid OTA output path");
    match path.symlink_metadata() {
        Err(error) if error.kind() == io::ErrorKind::NotFound => {}
        Err(error) => return Err(error.into()),
        Ok(_) => anyhow::bail!("OTA output already exists: {}", path.display()),
    }
    let parent = path
        .parent()
        .filter(|parent| !parent.as_os_str().is_empty());
    Ok(NamedTempFile::new_in(
        parent.unwrap_or_else(|| Path::new(".")),
    )?)
}

fn publish(temporary: NamedTempFile, output: &Path) -> Result<()> {
    temporary.as_file().sync_all()?;
    temporary
        .persist_noclobber(output)
        .with_context(|| format!("publish {}", output.display()))?;
    Ok(())
}

#[cfg(all(test, feature = "cli"))]
mod tests {
    use super::*;
    use zip::write::SimpleFileOptions;
    use zip::{CompressionMethod, ZipWriter};

    fn write_apk(path: &Path, entry: &[u8], extra: bool) -> Result<()> {
        let mut archive = ZipWriter::new(File::create(path)?);
        let options = SimpleFileOptions::default().compression_method(CompressionMethod::Deflated);
        if extra {
            archive.start_file("new-entry", options)?;
            archive.write_all(b"new entry")?;
        }
        archive.start_file("classes.dex", options)?;
        archive.write_all(entry)?;
        archive.start_file("resource", options)?;
        archive.write_all(b"unchanged")?;
        archive.finish()?;
        Ok(())
    }

    #[test]
    fn apk_delta_round_trip_and_integrity() -> Result<()> {
        let directory = tempfile::tempdir()?;
        let base = directory.path().join("base.apk");
        let target = directory.path().join("target.apk");
        let patch = directory.path().join("update.patch");
        let result = directory.path().join("result.apk");
        let rejected = directory.path().join("rejected.apk");
        let mut state = 1u32;
        let mut entry: Vec<_> = (0..100_000)
            .map(|_| {
                state ^= state << 13;
                state ^= state >> 17;
                state ^= state << 5;
                state as u8
            })
            .collect();
        write_apk(&base, &entry, false)?;
        entry[50_000] ^= 1;
        write_apk(&target, &entry, true)?;
        create(&base, &target, &patch)?;
        assert!(patch.metadata()?.len() < 5_000);
        assert!(apply(&target, &patch, &rejected).is_err());
        assert!(!rejected.exists());
        apply(&base, &patch, &result)?;
        assert_eq!(std::fs::read(&result)?, std::fs::read(&target)?);
        assert!(apply(&base, &patch, &result).is_err());
        let mut damaged = std::fs::read(&patch)?;
        damaged.truncate(damaged.len() - 3);
        std::fs::write(&patch, damaged)?;
        assert!(apply(&base, &patch, &rejected).is_err());
        assert!(!rejected.exists());
        Ok(())
    }
}
