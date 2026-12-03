use anyhow::{Context, Result, bail};

const RES_STRING_POOL_TYPE: u16 = 0x0001;
const RES_TABLE_TYPE: u16 = 0x0002;
const RES_TABLE_PACKAGE_TYPE: u16 = 0x0200;
const RES_TABLE_TYPE_TYPE: u16 = 0x0201;
const RES_TABLE_TYPE_SPEC_TYPE: u16 = 0x0202;
const SORTED_FLAG: u32 = 0x0000_0001;
const UTF8_FLAG: u32 = 0x0000_0100;
const NO_ENTRY: u32 = 0xffff_ffff;
const TYPE_STRING: u8 = 0x03;
const FLAG_COMPLEX: u16 = 0x0001;
const FLAG_SPARSE: u8 = 0x01;
const FLAG_OFFSET16: u8 = 0x02;
const ANY_DPI: u16 = 0xfffe;
const VERSION_26: u16 = 26;

const FOTOK_ICON_RESOURCE_ID: u32 = 0x7f0e_0004;
const GITLAB_ICON_RESOURCE_ID: u32 = 0x7f0e_0003;
const GITLAB_ICON_PATHS: &[(u16, &str)] = &[
    (240, "res/al/d.png"),
    (320, "res/am/d.png"),
    (480, "res/an/d.png"),
];
pub(crate) const FOTOK_ADAPTIVE_ICON_PATH: &str = "res/aq/fotok.xml";

pub(crate) fn patch_fotok_adaptive_icon(input: &[u8]) -> Result<Vec<u8>> {
    validate_table(input)?;

    let (output, path_index) = ensure_global_string(input.to_vec(), FOTOK_ADAPTIVE_ICON_PATH)?;
    add_anydpi_v26_entry(output, FOTOK_ICON_RESOURCE_ID, path_index)
}

pub(crate) fn has_fotok_adaptive_icon(input: &[u8]) -> Result<bool> {
    validate_table(input)?;
    let string_pool = global_string_pool(input)?;
    let Some(path_index) = string_pool.index_of(FOTOK_ADAPTIVE_ICON_PATH) else {
        return Ok(false);
    };
    let Some(entry) = find_type_entry(input, FOTOK_ICON_RESOURCE_ID, ConfigFilter::AnydpiV26)?
    else {
        return Ok(false);
    };
    Ok(simple_entry_string_index(input, &entry)? == path_index)
}

pub(crate) fn patch_gitlab_icon(input: &[u8]) -> Result<Vec<u8>> {
    validate_table(input)?;
    let (mut output, key_index) = ensure_icon_key(input.to_vec(), "fotok_gitlab")?;
    for &(density, path) in GITLAB_ICON_PATHS {
        let (updated, path_index) = ensure_global_string(output, path)?;
        output = updated;
        let filter = ConfigFilter::Density(density);
        if let Some(entry) = find_type_entry(&output, GITLAB_ICON_RESOURCE_ID, filter)? {
            let header_size = read_u16(&output, entry.offset)? as usize;
            simple_entry_string_index(&output, &entry)?;
            write_u32(&mut output, entry.offset + header_size + 4, path_index);
            continue;
        }
        let target = find_type_chunk(&output, GITLAB_ICON_RESOURCE_ID, filter)?
            .context("GitLab icon density configuration is missing")?;
        let template = find_type_entry(&output, FOTOK_ICON_RESOURCE_ID, filter)?
            .context("GitLab icon template is missing")?;
        let mut bytes = simple_entry_bytes(&output, &template)?.to_vec();
        let header_size = read_u16(&bytes, 0)? as usize;
        write_u32(&mut bytes, 4, key_index);
        write_u32(&mut bytes, header_size + 4, path_index);
        output = append_simple_entry(output, &target, GITLAB_ICON_RESOURCE_ID, &bytes)?;
    }
    copy_icon_configuration_flags(&mut output)?;
    Ok(output)
}

pub(crate) fn has_gitlab_icon(input: &[u8]) -> Result<bool> {
    validate_table(input)?;
    let strings = global_string_pool(input)?;
    for &(density, path) in GITLAB_ICON_PATHS {
        let Some(entry) = find_type_entry(
            input,
            GITLAB_ICON_RESOURCE_ID,
            ConfigFilter::Density(density),
        )?
        else {
            return Ok(false);
        };
        if strings.index_of(path) != Some(simple_entry_string_index(input, &entry)?) {
            return Ok(false);
        }
    }
    Ok(true)
}

fn copy_icon_configuration_flags(data: &mut [u8]) -> Result<()> {
    let chunk = find_type_chunk(data, FOTOK_ICON_RESOURCE_ID, ConfigFilter::Any)?
        .context("launcher icon package is missing")?;
    let package = chunk.package_offset;
    let mut offset = package + read_u16(data, package + 2)? as usize;
    let end = package + chunk.package_size as usize;
    while offset + 8 <= end {
        let size = read_u32(data, offset + 4)? as usize;
        validate_chunk(data, offset, size)?;
        if read_u16(data, offset)? == RES_TABLE_TYPE_SPEC_TYPE && data[offset + 8] == 0x0e {
            let count = read_u32(data, offset + 12)?;
            if count <= (FOTOK_ICON_RESOURCE_ID & 0xffff) {
                bail!("launcher icon type specification is too short");
            }
            let flags = offset + read_u16(data, offset + 2)? as usize;
            let target = flags + (GITLAB_ICON_RESOURCE_ID & 0xffff) as usize * 4;
            let template = flags + (FOTOK_ICON_RESOURCE_ID & 0xffff) as usize * 4;
            let combined = read_u32(data, target)? | read_u32(data, template)?;
            write_u32(data, target, combined);
            return Ok(());
        }
        offset += size;
    }
    bail!("launcher icon type specification is missing")
}

fn ensure_icon_key(input: Vec<u8>, key: &str) -> Result<(Vec<u8>, u32)> {
    let template = find_type_chunk_with_entry(&input, FOTOK_ICON_RESOURCE_ID, ConfigFilter::Any)?
        .context("launcher icon template package is missing")?;
    let package = template.package_offset;
    let key_offset = read_u32(&input, package + 276)? as usize;
    let keys = StringPool::parse(&input, package + key_offset)?;
    if let Some(index) = keys.index_of(key) {
        return Ok((input, index));
    }
    let index = keys.string_count;
    let mut output = keys.append_string(&input, key)?;
    let extra = checked_u32(output.len() - input.len(), "icon key size")?;
    write_u32(&mut output, package + 4, template.package_size + extra);
    let type_strings = read_u32(&input, package + 268)?;
    if type_strings as usize > key_offset {
        write_u32(&mut output, package + 268, type_strings + extra);
    }
    Ok((output, index))
}

fn add_anydpi_v26_entry(input: Vec<u8>, resource_id: u32, path_index: u32) -> Result<Vec<u8>> {
    if let Some(existing) = find_type_entry(&input, resource_id, ConfigFilter::AnydpiV26)? {
        let existing_path = simple_entry_string_index(&input, &existing)?;
        if existing_path == path_index {
            return Ok(input);
        }
        bail!("adaptive launcher icon slot is already occupied");
    }

    let target = find_type_chunk(&input, resource_id, ConfigFilter::AnydpiV26)?
        .context("mipmap anydpi-v26 resource chunk not found")?;
    ensure_dense_type_chunk(&target)?;

    let template = find_type_entry(&input, resource_id, ConfigFilter::Any)?
        .context("launcher icon resource template entry not found")?;
    let mut entry_bytes = simple_entry_bytes(&input, &template)?.to_vec();
    let entry_header_size = read_u16(&entry_bytes, 0)? as usize;
    let value_offset = entry_header_size;
    if *entry_bytes
        .get(value_offset + 3)
        .context("launcher icon resource value is truncated")?
        != TYPE_STRING
    {
        bail!("launcher icon resource template is not a file reference");
    }
    write_u32(&mut entry_bytes, value_offset + 4, path_index);

    append_simple_entry(input, &target, resource_id, &entry_bytes)
}

fn append_simple_entry(
    input: Vec<u8>,
    target: &TypeChunk,
    resource_id: u32,
    entry_bytes: &[u8],
) -> Result<Vec<u8>> {
    ensure_dense_type_chunk(target)?;
    let new_entry_offset = target
        .chunk_size
        .checked_sub(target.entries_start)
        .context("mipmap anydpi-v26 entries start exceeds chunk size")?;
    let insertion_offset = target.offset + target.chunk_size as usize;
    let added_size = entry_bytes.len();
    let mut output = Vec::with_capacity(input.len() + added_size);
    output.extend_from_slice(&input[..insertion_offset]);
    output.extend_from_slice(entry_bytes);
    output.extend_from_slice(&input[insertion_offset..]);

    let entry_index = resource_id & 0xffff;
    let entry_offset_position = target.offset
        + target.header_size as usize
        + entry_index as usize * std::mem::size_of::<u32>();
    write_u32(&mut output, entry_offset_position, new_entry_offset);
    write_u32(
        &mut output,
        target.offset + 4,
        checked_u32(target.chunk_size as usize + added_size, "type chunk size")?,
    );
    write_u32(
        &mut output,
        target.package_offset + 4,
        checked_u32(
            target.package_size as usize + added_size,
            "package chunk size",
        )?,
    );
    let root_size = read_u32(&output, 4)? as usize;
    write_u32(
        &mut output,
        4,
        checked_u32(root_size + added_size, "resource table size")?,
    );
    Ok(output)
}

fn validate_table(data: &[u8]) -> Result<()> {
    if data.len() < 12 {
        bail!("resource table is too small");
    }
    if read_u16(data, 0)? != RES_TABLE_TYPE {
        bail!("input is not an Android resource table");
    }
    let declared_size = read_u32(data, 4)? as usize;
    if declared_size > data.len() {
        bail!("resource table declares size larger than input");
    }
    Ok(())
}

#[derive(Clone, Copy)]
enum ConfigFilter {
    Any,
    AnydpiV26,
    Density(u16),
}

struct TypeChunk {
    offset: usize,
    chunk_size: u32,
    header_size: u16,
    entries_start: u32,
    entry_count: u32,
    flags: u8,
    package_offset: usize,
    package_size: u32,
}

struct TypeEntry {
    offset: usize,
}

fn find_type_entry(
    data: &[u8],
    resource_id: u32,
    filter: ConfigFilter,
) -> Result<Option<TypeEntry>> {
    let Some(chunk) = find_type_chunk_with_entry(data, resource_id, filter)? else {
        return Ok(None);
    };
    let entry_index = resource_id & 0xffff;
    let relative_offset = read_entry_offset(data, &chunk, entry_index)?;
    if relative_offset == NO_ENTRY {
        return Ok(None);
    }
    let offset = chunk.offset + chunk.entries_start as usize + relative_offset as usize;
    Ok(Some(TypeEntry { offset }))
}

fn find_type_chunk(
    data: &[u8],
    resource_id: u32,
    filter: ConfigFilter,
) -> Result<Option<TypeChunk>> {
    find_type_chunk_internal(data, resource_id, filter, false)
}

fn find_type_chunk_with_entry(
    data: &[u8],
    resource_id: u32,
    filter: ConfigFilter,
) -> Result<Option<TypeChunk>> {
    find_type_chunk_internal(data, resource_id, filter, true)
}

fn find_type_chunk_internal(
    data: &[u8],
    resource_id: u32,
    filter: ConfigFilter,
    require_entry: bool,
) -> Result<Option<TypeChunk>> {
    let package_id = resource_id >> 24;
    let type_id = ((resource_id >> 16) & 0xff) as u8;
    let entry_index = resource_id & 0xffff;
    let root_header_size = read_u16(data, 2)? as usize;
    let root_end = read_u32(data, 4)? as usize;
    let mut offset = root_header_size;

    while offset + 8 <= root_end {
        let chunk_type = read_u16(data, offset)?;
        let chunk_size = read_u32(data, offset + 4)? as usize;
        validate_chunk(data, offset, chunk_size)?;
        if chunk_type == RES_TABLE_PACKAGE_TYPE && read_u32(data, offset + 8)? == package_id {
            let package_size = chunk_size as u32;
            let package_header_size = read_u16(data, offset + 2)? as usize;
            let package_end = offset + chunk_size;
            let mut child_offset = offset + package_header_size;
            while child_offset + 8 <= package_end {
                let child_type = read_u16(data, child_offset)?;
                let child_size = read_u32(data, child_offset + 4)? as usize;
                validate_chunk(data, child_offset, child_size)?;
                if child_type == RES_TABLE_TYPE_TYPE
                    && *data
                        .get(child_offset + 8)
                        .context("resource type id is truncated")?
                        == type_id
                    && config_matches(data, child_offset, filter)?
                {
                    let chunk = parse_type_chunk(data, child_offset, offset, package_size)?;
                    if entry_index >= chunk.entry_count {
                        bail!("launcher icon entry is outside the mipmap type");
                    }
                    if !require_entry || read_entry_offset(data, &chunk, entry_index)? != NO_ENTRY {
                        return Ok(Some(chunk));
                    }
                }
                child_offset += child_size;
            }
        }
        offset += chunk_size;
    }
    Ok(None)
}

fn parse_type_chunk(
    data: &[u8],
    offset: usize,
    package_offset: usize,
    package_size: u32,
) -> Result<TypeChunk> {
    let chunk_size = read_u32(data, offset + 4)?;
    let header_size = read_u16(data, offset + 2)?;
    let flags = *data
        .get(offset + 9)
        .context("resource type flags are truncated")?;
    let entry_count = read_u32(data, offset + 12)?;
    let entries_start = read_u32(data, offset + 16)?;
    Ok(TypeChunk {
        offset,
        chunk_size,
        header_size,
        entries_start,
        entry_count,
        flags,
        package_offset,
        package_size,
    })
}

fn ensure_dense_type_chunk(chunk: &TypeChunk) -> Result<()> {
    if chunk.flags & (FLAG_SPARSE | FLAG_OFFSET16) != 0 {
        bail!("mipmap anydpi-v26 resource chunk uses an unsupported offset encoding");
    }
    Ok(())
}

fn read_entry_offset(data: &[u8], chunk: &TypeChunk, entry_index: u32) -> Result<u32> {
    ensure_dense_type_chunk(chunk)?;
    read_u32(
        data,
        chunk.offset + chunk.header_size as usize + entry_index as usize * 4,
    )
}

fn config_matches(data: &[u8], type_offset: usize, filter: ConfigFilter) -> Result<bool> {
    if matches!(filter, ConfigFilter::Any) {
        return Ok(true);
    }
    let config_offset = type_offset + 20;
    let config_size = read_u32(data, config_offset)? as usize;
    if config_size < 28 {
        return Ok(false);
    }
    let density = read_u16(data, config_offset + 14)?;
    let sdk_version = read_u16(data, config_offset + 24)?;
    Ok(match filter {
        ConfigFilter::Density(expected) => density == expected && sdk_version == 0,
        ConfigFilter::AnydpiV26 => density == ANY_DPI && sdk_version == VERSION_26,
        ConfigFilter::Any => true,
    })
}

fn simple_entry_bytes<'a>(data: &'a [u8], entry: &TypeEntry) -> Result<&'a [u8]> {
    let header_size = read_u16(data, entry.offset)? as usize;
    let flags = read_u16(data, entry.offset + 2)?;
    if flags & FLAG_COMPLEX != 0 {
        bail!("launcher icon resource template is complex");
    }
    let value_size = read_u16(data, entry.offset + header_size)? as usize;
    let end = entry.offset + header_size + value_size;
    data.get(entry.offset..end)
        .context("launcher icon resource template is truncated")
}

fn simple_entry_string_index(data: &[u8], entry: &TypeEntry) -> Result<u32> {
    let header_size = read_u16(data, entry.offset)? as usize;
    let flags = read_u16(data, entry.offset + 2)?;
    if flags & FLAG_COMPLEX != 0 {
        bail!("launcher icon resource is complex");
    }
    let data_type = *data
        .get(entry.offset + header_size + 3)
        .context("launcher icon resource value is truncated")?;
    if data_type != TYPE_STRING {
        bail!("launcher icon resource is not a file reference");
    }
    read_u32(data, entry.offset + header_size + 4)
}

fn validate_chunk(data: &[u8], offset: usize, size: usize) -> Result<()> {
    if size < 8 || offset + size > data.len() {
        bail!("invalid resource table chunk at offset {offset}");
    }
    Ok(())
}

fn ensure_global_string(input: Vec<u8>, value: &str) -> Result<(Vec<u8>, u32)> {
    let string_pool = global_string_pool(&input)?;
    if let Some(index) = string_pool.index_of(value) {
        return Ok((input, index));
    }
    let output = string_pool.append_string(&input, value)?;
    let index = global_string_pool(&output)?
        .index_of(value)
        .with_context(|| format!("failed to append resource path {value}"))?;
    Ok((output, index))
}

fn global_string_pool(data: &[u8]) -> Result<StringPool> {
    let root_header_size = read_u16(data, 2)? as usize;
    let root_end = read_u32(data, 4)? as usize;
    let mut offset = root_header_size;
    while offset + 8 <= root_end {
        let chunk_type = read_u16(data, offset)?;
        let chunk_size = read_u32(data, offset + 4)? as usize;
        validate_chunk(data, offset, chunk_size)?;
        if chunk_type == RES_STRING_POOL_TYPE {
            return StringPool::parse(data, offset);
        }
        offset += chunk_size;
    }
    bail!("resource table global string pool not found")
}

struct StringPool {
    offset: usize,
    header_size: u16,
    chunk_size: u32,
    string_count: u32,
    style_count: u32,
    flags: u32,
    strings_start: u32,
    styles_start: u32,
    strings: Vec<String>,
}

impl StringPool {
    fn parse(data: &[u8], offset: usize) -> Result<Self> {
        let header_size = read_u16(data, offset + 2)?;
        let chunk_size = read_u32(data, offset + 4)?;
        let string_count = read_u32(data, offset + 8)?;
        let style_count = read_u32(data, offset + 12)?;
        let flags = read_u32(data, offset + 16)?;
        let strings_start = read_u32(data, offset + 20)?;
        let styles_start = read_u32(data, offset + 24)?;
        let offsets_start = offset + header_size as usize;
        let string_data_start = offset + strings_start as usize;
        let is_utf8 = flags & UTF8_FLAG != 0;
        let mut strings = Vec::with_capacity(string_count as usize);
        for index in 0..string_count as usize {
            let string_offset = read_u32(data, offsets_start + index * 4)? as usize;
            let absolute_offset = string_data_start + string_offset;
            let value = if is_utf8 {
                decode_utf8_string(data, absolute_offset)?
            } else {
                decode_utf16_string(data, absolute_offset)?
            };
            strings.push(value);
        }
        Ok(Self {
            offset,
            header_size,
            chunk_size,
            string_count,
            style_count,
            flags,
            strings_start,
            styles_start,
            strings,
        })
    }

    fn index_of(&self, value: &str) -> Option<u32> {
        self.strings
            .iter()
            .position(|candidate| candidate == value)
            .and_then(|index| u32::try_from(index).ok())
    }

    fn append_string(&self, data: &[u8], value: &str) -> Result<Vec<u8>> {
        let old_chunk_size = self.chunk_size as usize;
        let old_chunk_end = self.offset + old_chunk_size;
        let old_offsets_start = self.offset + self.header_size as usize;
        let old_style_offsets_start = old_offsets_start + self.string_count as usize * 4;
        let old_string_data_start = self.offset + self.strings_start as usize;
        let old_string_data_end = if self.style_count > 0 && self.styles_start != 0 {
            self.offset + self.styles_start as usize
        } else {
            old_chunk_end
        };

        let old_string_offsets = &data[old_offsets_start..old_style_offsets_start];
        let old_style_offsets_end = old_style_offsets_start + self.style_count as usize * 4;
        let old_style_offsets = &data[old_style_offsets_start..old_style_offsets_end];
        let old_string_data = &data[old_string_data_start..old_string_data_end];
        let old_style_data = if self.style_count > 0 && self.styles_start != 0 {
            &data[self.offset + self.styles_start as usize..old_chunk_end]
        } else {
            &[]
        };

        let mut string_data = old_string_data.to_vec();
        let new_string_offset = checked_u32(string_data.len(), "new resource string offset")?;
        if self.flags & UTF8_FLAG != 0 {
            encode_utf8_string(value, &mut string_data);
        } else {
            encode_utf16_string(value, &mut string_data);
        }
        pad_to_u32(&mut string_data);

        let new_string_count = self.string_count + 1;
        let new_strings_start = self.header_size as usize
            + new_string_count as usize * 4
            + self.style_count as usize * 4;
        let new_styles_start = if self.style_count > 0 {
            new_strings_start + string_data.len()
        } else {
            0
        };
        let new_chunk_size = new_strings_start + string_data.len() + old_style_data.len();

        let mut chunk = Vec::with_capacity(new_chunk_size);
        push_u16(&mut chunk, RES_STRING_POOL_TYPE);
        push_u16(&mut chunk, self.header_size);
        push_u32(
            &mut chunk,
            checked_u32(new_chunk_size, "resource string pool size")?,
        );
        push_u32(&mut chunk, new_string_count);
        push_u32(&mut chunk, self.style_count);
        push_u32(&mut chunk, self.flags & !SORTED_FLAG);
        push_u32(
            &mut chunk,
            checked_u32(new_strings_start, "resource strings start")?,
        );
        push_u32(
            &mut chunk,
            checked_u32(new_styles_start, "resource styles start")?,
        );
        chunk.extend_from_slice(old_string_offsets);
        push_u32(&mut chunk, new_string_offset);
        chunk.extend_from_slice(old_style_offsets);
        chunk.extend_from_slice(&string_data);
        chunk.extend_from_slice(old_style_data);

        let mut output = Vec::with_capacity(data.len() + chunk.len() - old_chunk_size);
        output.extend_from_slice(&data[..self.offset]);
        output.extend_from_slice(&chunk);
        output.extend_from_slice(&data[old_chunk_end..]);
        let old_root_size = read_u32(data, 4)? as usize;
        let size_delta = chunk.len() - old_chunk_size;
        write_u32(
            &mut output,
            4,
            checked_u32(old_root_size + size_delta, "resource table size")?,
        );
        Ok(output)
    }
}

fn decode_utf8_string(data: &[u8], offset: usize) -> Result<String> {
    let (_, first_length_size) = decode_length8(data, offset)?;
    let (byte_length, second_length_size) = decode_length8(data, offset + first_length_size)?;
    let start = offset + first_length_size + second_length_size;
    let end = start + byte_length;
    let bytes = data.get(start..end).context("UTF-8 string is truncated")?;
    Ok(String::from_utf8_lossy(bytes).into_owned())
}

fn decode_length8(data: &[u8], offset: usize) -> Result<(usize, usize)> {
    let first = *data.get(offset).context("UTF-8 length is truncated")?;
    if first & 0x80 == 0 {
        return Ok((first as usize, 1));
    }
    let second = *data
        .get(offset + 1)
        .context("UTF-8 extended length is truncated")?;
    Ok(((((first & 0x7f) as usize) << 8) | second as usize, 2))
}

fn decode_utf16_string(data: &[u8], offset: usize) -> Result<String> {
    let (unit_length, length_size) = decode_length16(data, offset)?;
    let start = offset + length_size;
    let end = start + unit_length * 2;
    let bytes = data.get(start..end).context("UTF-16 string is truncated")?;
    let units = bytes
        .chunks_exact(2)
        .map(|chunk| u16::from_le_bytes([chunk[0], chunk[1]]))
        .collect::<Vec<_>>();
    Ok(String::from_utf16_lossy(&units))
}

fn decode_length16(data: &[u8], offset: usize) -> Result<(usize, usize)> {
    let first = read_u16(data, offset)?;
    if first & 0x8000 == 0 {
        return Ok((first as usize, 2));
    }
    let second = read_u16(data, offset + 2)?;
    Ok((((((first & 0x7fff) as usize) << 16) | second as usize), 4))
}

fn encode_utf8_string(value: &str, output: &mut Vec<u8>) {
    push_length8(output, value.encode_utf16().count());
    push_length8(output, value.len());
    output.extend_from_slice(value.as_bytes());
    output.push(0);
}

fn encode_utf16_string(value: &str, output: &mut Vec<u8>) {
    let units = value.encode_utf16().collect::<Vec<_>>();
    push_length16(output, units.len());
    for unit in units {
        push_u16(output, unit);
    }
    push_u16(output, 0);
}

fn push_length8(output: &mut Vec<u8>, value: usize) {
    if value > 0x7f {
        output.push(((value >> 8) as u8) | 0x80);
        output.push(value as u8);
    } else {
        output.push(value as u8);
    }
}

fn push_length16(output: &mut Vec<u8>, value: usize) {
    if value > 0x7fff {
        push_u16(output, ((value >> 16) as u16) | 0x8000);
        push_u16(output, value as u16);
    } else {
        push_u16(output, value as u16);
    }
}

fn pad_to_u32(output: &mut Vec<u8>) {
    while !output.len().is_multiple_of(4) {
        output.push(0);
    }
}

fn read_u16(data: &[u8], offset: usize) -> Result<u16> {
    let bytes = data
        .get(offset..offset + 2)
        .with_context(|| format!("read u16 at offset {offset}"))?;
    Ok(u16::from_le_bytes([bytes[0], bytes[1]]))
}

fn read_u32(data: &[u8], offset: usize) -> Result<u32> {
    let bytes = data
        .get(offset..offset + 4)
        .with_context(|| format!("read u32 at offset {offset}"))?;
    Ok(u32::from_le_bytes([bytes[0], bytes[1], bytes[2], bytes[3]]))
}

fn write_u32(data: &mut [u8], offset: usize, value: u32) {
    data[offset..offset + 4].copy_from_slice(&value.to_le_bytes());
}

fn push_u16(output: &mut Vec<u8>, value: u16) {
    output.extend_from_slice(&value.to_le_bytes());
}

fn push_u32(output: &mut Vec<u8>, value: u32) {
    output.extend_from_slice(&value.to_le_bytes());
}

fn checked_u32(value: usize, label: &str) -> Result<u32> {
    u32::try_from(value).with_context(|| format!("{label} does not fit in u32"))
}

#[cfg(test)]
pub(crate) fn test_launcher_icon_resources(include_gitlab: bool) -> Vec<u8> {
    let resources = patch_fotok_adaptive_icon(&tests::test_resource_table(false)).unwrap();
    if include_gitlab {
        patch_gitlab_icon(&resources).unwrap()
    } else {
        resources
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    const PACKAGE_HEADER_SIZE: usize = 288;
    const TYPE_HEADER_SIZE: usize = 48;
    const ENTRY_COUNT: usize = 5;
    const ENTRIES_START: usize = TYPE_HEADER_SIZE + ENTRY_COUNT * 4;

    #[test]
    fn restores_missing_gitlab_resource_without_changing_existing_icons() {
        let input = test_resource_table(false);
        assert!(!has_gitlab_icon(&input).unwrap());
        let patched = patch_gitlab_icon(&input).unwrap();
        assert!(has_gitlab_icon(&patched).unwrap());
        assert_eq!(read_u32(&patched, 4).unwrap() as usize, patched.len());
        let strings = global_string_pool(&patched).unwrap();
        for &(density, _) in GITLAB_ICON_PATHS {
            let original = find_type_entry(
                &patched,
                FOTOK_ICON_RESOURCE_ID,
                ConfigFilter::Density(density),
            )
            .unwrap()
            .unwrap();
            assert_eq!(
                simple_entry_string_index(&patched, &original).unwrap(),
                strings.index_of("res/an/e.png").unwrap()
            );
            let added = find_type_entry(
                &patched,
                GITLAB_ICON_RESOURCE_ID,
                ConfigFilter::Density(density),
            )
            .unwrap()
            .unwrap();
            let chunk = find_type_chunk(
                &patched,
                GITLAB_ICON_RESOURCE_ID,
                ConfigFilter::Density(density),
            )
            .unwrap()
            .unwrap();
            let key_offset = read_u32(&patched, chunk.package_offset + 276).unwrap() as usize;
            let keys = StringPool::parse(&patched, chunk.package_offset + key_offset).unwrap();
            assert_eq!(
                read_u32(&patched, added.offset + 4).unwrap(),
                keys.index_of("fotok_gitlab").unwrap()
            );
        }
        assert_eq!(patch_gitlab_icon(&patched).unwrap(), patched);
    }

    #[test]
    fn repairs_stale_gitlab_density_references() {
        let mut input = patch_gitlab_icon(&test_resource_table(false)).unwrap();
        let entry = find_type_entry(&input, GITLAB_ICON_RESOURCE_ID, ConfigFilter::Density(320))
            .unwrap()
            .unwrap();
        let header_size = read_u16(&input, entry.offset).unwrap() as usize;
        write_u32(&mut input, entry.offset + header_size + 4, 0);
        assert!(!has_gitlab_icon(&input).unwrap());
        assert!(has_gitlab_icon(&patch_gitlab_icon(&input).unwrap()).unwrap());
    }

    #[test]
    fn adds_adaptive_icon_entry_and_is_idempotent() {
        let input = test_resource_table(false);

        let patched = patch_fotok_adaptive_icon(&input).expect("patch resource table");

        assert!(has_fotok_adaptive_icon(&patched).expect("inspect patched table"));
        assert_eq!(
            read_u32(&patched, 4).expect("read root size") as usize,
            patched.len()
        );
        assert_eq!(
            patch_fotok_adaptive_icon(&patched).expect("patch table again"),
            patched
        );
    }

    #[test]
    fn rejects_an_existing_different_anydpi_icon() {
        let input = test_resource_table(true);

        let error = patch_fotok_adaptive_icon(&input).expect_err("reject occupied slot");

        assert!(error.to_string().contains("already occupied"));
    }

    pub(super) fn test_resource_table(target_has_entry: bool) -> Vec<u8> {
        let string_pool = test_string_pool("res/an/e.png");
        let anydpi_chunk = test_type_chunk(ANY_DPI, VERSION_26, target_has_entry);

        let mut package = vec![0; PACKAGE_HEADER_SIZE];
        set_u16(&mut package, 0, RES_TABLE_PACKAGE_TYPE);
        set_u16(&mut package, 2, PACKAGE_HEADER_SIZE as u16);
        write_u32(&mut package, 8, 0x7f);
        write_u32(&mut package, 276, PACKAGE_HEADER_SIZE as u32);
        package.extend_from_slice(&test_string_pool("e"));
        let mut type_spec = vec![0; 16 + ENTRY_COUNT * 4];
        set_u16(&mut type_spec, 0, RES_TABLE_TYPE_SPEC_TYPE);
        set_u16(&mut type_spec, 2, 16);
        write_u32(&mut type_spec, 4, (16 + ENTRY_COUNT * 4) as u32);
        type_spec[8] = 0x0e;
        write_u32(&mut type_spec, 12, ENTRY_COUNT as u32);
        write_u32(&mut type_spec, 16 + 4 * 4, 0x100);
        package.extend_from_slice(&type_spec);
        for density in [240, 320, 480] {
            package.extend_from_slice(&test_type_chunk(density, 0, true));
        }
        package.extend_from_slice(&anydpi_chunk);
        let package_size = package.len();
        write_u32(&mut package, 4, package_size as u32);

        let mut table = Vec::new();
        push_u16(&mut table, RES_TABLE_TYPE);
        push_u16(&mut table, 12);
        push_u32(&mut table, 0);
        push_u32(&mut table, 1);
        table.extend_from_slice(&string_pool);
        table.extend_from_slice(&package);
        let table_size = table.len();
        write_u32(&mut table, 4, table_size as u32);
        table
    }

    fn test_string_pool(value: &str) -> Vec<u8> {
        let mut encoded = Vec::new();
        encode_utf8_string(value, &mut encoded);
        pad_to_u32(&mut encoded);

        let strings_start = 32;
        let chunk_size = strings_start + encoded.len();
        let mut pool = Vec::with_capacity(chunk_size);
        push_u16(&mut pool, RES_STRING_POOL_TYPE);
        push_u16(&mut pool, 28);
        push_u32(&mut pool, chunk_size as u32);
        push_u32(&mut pool, 1);
        push_u32(&mut pool, 0);
        push_u32(&mut pool, UTF8_FLAG);
        push_u32(&mut pool, strings_start as u32);
        push_u32(&mut pool, 0);
        push_u32(&mut pool, 0);
        pool.extend_from_slice(&encoded);
        pool
    }

    fn test_type_chunk(density: u16, sdk_version: u16, has_entry: bool) -> Vec<u8> {
        let entry_size = if has_entry { 16 } else { 0 };
        let mut chunk = vec![0; ENTRIES_START + entry_size];
        set_u16(&mut chunk, 0, RES_TABLE_TYPE_TYPE);
        set_u16(&mut chunk, 2, TYPE_HEADER_SIZE as u16);
        let chunk_size = chunk.len();
        write_u32(&mut chunk, 4, chunk_size as u32);
        chunk[8] = 0x0e;
        write_u32(&mut chunk, 12, ENTRY_COUNT as u32);
        write_u32(&mut chunk, 16, ENTRIES_START as u32);
        write_u32(&mut chunk, 20, 28);
        set_u16(&mut chunk, 34, density);
        set_u16(&mut chunk, 44, sdk_version);
        for index in 0..ENTRY_COUNT {
            write_u32(&mut chunk, TYPE_HEADER_SIZE + index * 4, NO_ENTRY);
        }
        if has_entry {
            write_u32(&mut chunk, TYPE_HEADER_SIZE + 4 * 4, 0);
            set_u16(&mut chunk, ENTRIES_START, 8);
            set_u16(&mut chunk, ENTRIES_START + 8, 8);
            chunk[ENTRIES_START + 11] = TYPE_STRING;
        }
        chunk
    }

    fn set_u16(data: &mut [u8], offset: usize, value: u16) {
        data[offset..offset + 2].copy_from_slice(&value.to_le_bytes());
    }
}
