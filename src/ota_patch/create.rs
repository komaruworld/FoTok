use super::*;
use std::collections::HashMap;
use zip::{CompressionMethod, ZipArchive};

struct Entry {
    name: Vec<u8>,
    header: u64,
    data: u64,
    size: u64,
    expanded: u64,
    method: CompressionMethod,
}

/// Creates a patch for two complete APKs without overwriting an existing file.
pub fn create(base: &Path, target: &Path, patch: &Path) -> Result<()> {
    let mut base = BufReader::new(open_regular(base)?);
    let mut target = BufReader::new(open_regular(target)?);
    let base_size = base.get_ref().metadata()?.len();
    let target_size = target.get_ref().metadata()?.len();
    let base_entries: HashMap<_, _> = zip_entries(&mut base)?
        .into_iter()
        .map(|entry| (entry.name.clone(), entry))
        .collect();
    let entries = zip_entries(&mut target)?;
    let mut temporary = new_output(patch)?;
    {
        let output = temporary.as_file_mut();
        output.write_all(MAGIC)?;
        number(output, base_size)?;
        number(output, target_size)?;
        output.write_all(&file_digest(&mut base)?)?;
        output.write_all(&file_digest(&mut target)?)?;
        let mut records = zstd::stream::write::Encoder::new(output, 12)?;
        let mut cursor = 0;
        for entry in entries {
            ensure!(entry.header >= cursor, "overlapping OTA ZIP entries");
            let prior = base_entries.get(&entry.name);
            literal(&mut records, &mut target, cursor, entry.header - cursor)?;
            let header_size = entry.data - entry.header;
            if let Some(prior) = prior
                && header_size == prior.data - prior.header
                && equal(
                    &mut base,
                    prior.header,
                    &mut target,
                    entry.header,
                    header_size,
                )?
            {
                copy_record(&mut records, prior.header, header_size)?;
            } else {
                literal(&mut records, &mut target, entry.header, header_size)?;
            }
            if entry.size != 0 {
                write_entry(&mut records, &mut base, &mut target, prior, &entry)?;
            }
            cursor = entry.data + entry.size;
        }
        literal(&mut records, &mut target, cursor, target_size - cursor)?;
        records.finish()?;
    }
    publish(temporary, patch)
}

fn zip_entries(file: &mut BufReader<File>) -> Result<Vec<Entry>> {
    let limit = file.get_ref().metadata()?.len();
    let mut zip = ZipArchive::new(file)?;
    ensure!(zip.len() <= MAX_RECORDS / 3, "too many OTA ZIP entries");
    let mut entries = Vec::with_capacity(zip.len());
    for index in 0..zip.len() {
        let entry = zip.by_index_raw(index)?;
        let header = entry.header_start();
        let data = entry.data_start();
        let size = entry.compressed_size();
        ensure!(header < data, "invalid OTA ZIP header offset");
        check_range(data, size, limit)?;
        entries.push(Entry {
            name: entry.name_raw().to_vec(),
            header,
            data,
            size,
            expanded: entry.size(),
            method: entry.compression(),
        });
    }
    entries.sort_unstable_by_key(|entry| entry.header);
    Ok(entries)
}

fn write_entry(
    records: &mut impl Write,
    base: &mut BufReader<File>,
    target: &mut BufReader<File>,
    prior: Option<&Entry>,
    entry: &Entry,
) -> Result<()> {
    if let Some(prior) = prior {
        if entry.size == prior.size && equal(base, prior.data, target, entry.data, entry.size)? {
            return copy_record(records, prior.data, entry.size);
        }
        if let Some(delta) = deflate_delta(base, target, prior, entry)? {
            record(records, DEFLATE_DELTA, entry.size)?;
            number(records, prior.data)?;
            number(records, prior.size)?;
            number(records, entry.expanded)?;
            number(records, delta.len() as u64)?;
            records.write_all(&delta)?;
            return Ok(());
        }
    }
    literal(records, target, entry.data, entry.size)
}

fn deflate_delta(
    base: &mut BufReader<File>,
    target: &mut BufReader<File>,
    prior: &Entry,
    entry: &Entry,
) -> Result<Option<Vec<u8>>> {
    let compatible = |entry: &Entry| {
        entry.method == CompressionMethod::Deflated
            && (1..=MAX_ENTRY_BYTES).contains(&entry.size)
            && (1..=MAX_ENTRY_BYTES).contains(&entry.expanded)
    };
    if !compatible(prior) || !compatible(entry) {
        return Ok(None);
    }
    let expanded = read_deflate(target, entry.data, entry.size)?;
    let compressed = deflate(&expanded)?;
    if expanded.len() as u64 != entry.expanded || compressed.len() as u64 != entry.size {
        return Ok(None);
    }
    target.seek(SeekFrom::Start(entry.data))?;
    let mut original = vec![0; compressed.len()];
    target.read_exact(&mut original)?;
    if compressed != original {
        return Ok(None);
    }
    let dictionary = read_deflate(base, prior.data, prior.size)?;
    let mut encoder = zstd::bulk::Compressor::with_dictionary(19, &dictionary)?;
    encoder.set_parameter(zstd::zstd_safe::CParameter::WindowLog(WINDOW_LOG))?;
    let delta = encoder.compress(&expanded)?;
    Ok((delta.len() as u64 + 32 < entry.size).then_some(delta))
}

fn equal(
    first: &mut BufReader<File>,
    first_offset: u64,
    second: &mut BufReader<File>,
    second_offset: u64,
    mut size: u64,
) -> Result<bool> {
    first.seek(SeekFrom::Start(first_offset))?;
    second.seek(SeekFrom::Start(second_offset))?;
    let mut first_bytes = [0; 8192];
    let mut second_bytes = [0; 8192];
    while size != 0 {
        let length = size.min(first_bytes.len() as u64) as usize;
        first.read_exact(&mut first_bytes[..length])?;
        second.read_exact(&mut second_bytes[..length])?;
        if first_bytes[..length] != second_bytes[..length] {
            return Ok(false);
        }
        size -= length as u64;
    }
    Ok(true)
}

fn literal(
    records: &mut impl Write,
    file: &mut BufReader<File>,
    start: u64,
    size: u64,
) -> Result<()> {
    if size != 0 {
        record(records, LITERAL, size)?;
        file.seek(SeekFrom::Start(start))?;
        copy_exact(file, records, size)?;
    }
    Ok(())
}

fn copy_record(records: &mut impl Write, start: u64, size: u64) -> Result<()> {
    record(records, COPY, size)?;
    number(records, start)
}

fn record(records: &mut impl Write, tag: u8, size: u64) -> Result<()> {
    records.write_all(&[tag])?;
    number(records, size)
}

fn number(output: &mut impl Write, value: u64) -> Result<()> {
    output.write_all(&value.to_le_bytes())?;
    Ok(())
}
