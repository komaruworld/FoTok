use std::collections::HashMap;
use std::fs;
use std::path::{Path, PathBuf};

use anyhow::{Context, Result, anyhow, bail};
use serde::{Deserialize, Serialize};
use sha1::{Digest, Sha1};

pub(crate) mod class_index;

const DEX_MAGIC_PREFIX: &[u8] = b"dex\n";
const HEADER_SIZE: usize = 0x70;
const CHECKSUM_OFFSET: usize = 8;
const SIGNATURE_OFFSET: usize = 12;
const SIGNATURE_SIZE: usize = 20;
const FILE_SIZE_OFFSET: usize = 0x20;
const MAP_OFF_OFFSET: usize = 0x34;
const STRING_IDS_SIZE_OFFSET: usize = 0x38;
const STRING_IDS_OFF_OFFSET: usize = 0x3c;
const TYPE_IDS_SIZE_OFFSET: usize = 0x40;
const TYPE_IDS_OFF_OFFSET: usize = 0x44;
const PROTO_IDS_SIZE_OFFSET: usize = 0x48;
const PROTO_IDS_OFF_OFFSET: usize = 0x4c;
const METHOD_IDS_SIZE_OFFSET: usize = 0x58;
const METHOD_IDS_OFF_OFFSET: usize = 0x5c;
const DATA_SIZE_OFFSET: usize = 0x68;
const DATA_OFF_OFFSET: usize = 0x6c;

const MAP_STRING_ID: u16 = 0x0001;
const MAP_TYPE_ID: u16 = 0x0002;
const MAP_PROTO_ID: u16 = 0x0003;
const MAP_METHOD_ID: u16 = 0x0005;
const MAP_LIST: u16 = 0x1000;
const MAP_TYPE_LIST: u16 = 0x1001;
const MAP_STRING_DATA: u16 = 0x2002;

#[derive(Debug)]
pub struct PatchDexInvokesRequest {
    pub dex: PathBuf,
    pub out: PathBuf,
    pub report: Option<PathBuf>,
    pub dry_run: bool,
    pub require_complete: bool,
    pub seed_references: bool,
}

#[derive(Debug, Serialize, Deserialize)]
pub struct DexInvokePatchReport {
    pub version: u32,
    pub dex: String,
    pub scanned_invokes: usize,
    pub target_invokes: usize,
    pub patchable_invokes: usize,
    pub patched_invokes: usize,
    pub missing_references: usize,
    pub targets: Vec<DexInvokePatchTarget>,
}

#[derive(Debug, Serialize, Deserialize)]
pub struct DexInvokePatchTarget {
    pub code_offset: u32,
    pub instruction_offset: u32,
    pub opcode: String,
    pub target: String,
    pub replacement: String,
    pub patchable: bool,
    pub patched: bool,
}

#[derive(Clone, Debug)]
struct DexHeader {
    string_ids_size: u32,
    string_ids_off: u32,
    type_ids_size: u32,
    type_ids_off: u32,
    proto_ids_size: u32,
    proto_ids_off: u32,
    method_ids_size: u32,
    method_ids_off: u32,
    class_defs_size: u32,
    class_defs_off: u32,
}

#[derive(Clone, Debug)]
struct MethodRef {
    class_descriptor: String,
    name: String,
    descriptor: String,
}

impl DexHeader {
    fn read(bytes: &[u8]) -> Result<Self> {
        if bytes.len() < HEADER_SIZE || !bytes.starts_with(DEX_MAGIC_PREFIX) {
            bail!("input is not a DEX file");
        }
        Ok(Self {
            string_ids_size: read_u32(bytes, 0x38)?,
            string_ids_off: read_u32(bytes, 0x3c)?,
            type_ids_size: read_u32(bytes, 0x40)?,
            type_ids_off: read_u32(bytes, 0x44)?,
            proto_ids_size: read_u32(bytes, 0x48)?,
            proto_ids_off: read_u32(bytes, 0x4c)?,
            method_ids_size: read_u32(bytes, 0x58)?,
            method_ids_off: read_u32(bytes, 0x5c)?,
            class_defs_size: read_u32(bytes, 0x60)?,
            class_defs_off: read_u32(bytes, 0x64)?,
        })
    }
}

#[derive(Clone, Debug)]
struct RegionReplacement {
    replacement_name: &'static str,
    replacement_descriptor: &'static str,
}

#[derive(Clone, Debug)]
struct PatchLocation {
    code_offset: u32,
    instruction_offset: u32,
    opcode: u8,
    replacement_idx: Option<u16>,
    target: MethodRef,
    replacement: RegionReplacement,
}

pub fn patch_dex_invokes(request: PatchDexInvokesRequest) -> Result<DexInvokePatchReport> {
    let mut bytes =
        fs::read(&request.dex).with_context(|| format!("read dex {}", request.dex.display()))?;
    let (mut locations, mut scanned_invokes) = scan_patch_locations(&bytes)?;
    let mut patchable_invokes = count_patchable_invokes(&locations);

    if request.seed_references && patchable_invokes != locations.len() {
        if std::env::var_os("FOTOK_EXPERIMENTAL_DEX_SEED").is_none() {
            bail!(
                "DEX reference seeding is experimental; set FOTOK_EXPERIMENTAL_DEX_SEED=1 to enable"
            );
        }
        bytes = seed_missing_references(&bytes, &locations)?;
        let scanned = scan_patch_locations(&bytes)?;
        locations = scanned.0;
        scanned_invokes = scanned.1;
        patchable_invokes = count_patchable_invokes(&locations);
    }

    if request.require_complete && patchable_invokes != locations.len() {
        let report = report_for_locations(&request.dex, scanned_invokes, &locations, 0);
        if let Some(report_path) = request.report {
            write_report(&report_path, &report)?;
        }
        bail!(
            "DEX direct patch incomplete: {}/{} region invokes are patchable",
            patchable_invokes,
            locations.len()
        );
    }

    let mut patched_invokes = 0usize;

    if !request.dry_run {
        for location in &locations {
            if let Some(replacement_idx) = location.replacement_idx {
                patch_invoke_instruction(&mut bytes, location, replacement_idx)?;
                patched_invokes += 1;
            }
        }
        if patched_invokes > 0 {
            refresh_dex_hashes(&mut bytes)?;
        }
    }
    let report = report_for_locations(&request.dex, scanned_invokes, &locations, patched_invokes);

    fs::write(&request.out, &bytes)
        .with_context(|| format!("write dex {}", request.out.display()))?;
    if let Some(report_path) = request.report {
        write_report(&report_path, &report)?;
    }
    Ok(report)
}

pub(super) fn has_region_invokes(bytes: &[u8]) -> Result<bool> {
    let header = DexHeader::read(bytes)?;
    let targets = {
        let strings = read_strings(bytes, &header)?;
        let types = read_type_descriptors(bytes, &header, &strings)?;
        let protos = read_proto_descriptors(bytes, &header, &types)?;
        let mut targets = Vec::new();
        for id in read_method_ids(bytes, &header)? {
            let owner = types
                .get(usize::from(id.class_idx))
                .context("invalid method owner")?;
            let name = strings
                .get(id.name_idx as usize)
                .context("invalid method name")?;
            let proto = protos
                .get(usize::from(id.proto_idx))
                .context("invalid method prototype")?;
            targets.push(region_replacement(owner, name, proto).is_some());
        }
        targets
    };
    if !targets.contains(&true) {
        return Ok(false);
    }
    let mut found = false;
    visit_invokes(bytes, &header, |_, _, _, index| {
        found |= targets.get(usize::from(index)).copied().unwrap_or(false);
    })?;
    Ok(found)
}

pub(crate) fn count_static_method_invokes_from_class(
    bytes: &[u8],
    host_class_descriptor: &str,
    target_method_signature: &str,
) -> Result<usize> {
    DexScan::parse(bytes)?
        .count_static_method_invokes_from_class(host_class_descriptor, target_method_signature)
}

/// Detect the obsolete hooks that passed a reused register or overwrote its type.
pub(crate) fn verify_host_register_hooks(bytes: &[u8]) -> Result<()> {
    let comment_time = b"Ldev/fotok/bridge/FoTokCommentTime;";
    let footer_method = b"setIfTikTokVersion";
    if memchr::memmem::find(bytes, comment_time).is_none()
        && memchr::memmem::find(bytes, footer_method).is_none()
    {
        return Ok(());
    }
    let dex = DexScan::parse(bytes)?;
    let targets = [
        "Ldev/fotok/bridge/FoTokCommentTime;->format(Ljava/lang/String;Lcom/ss/android/ugc/aweme/comment/model/Comment;)Ljava/lang/String;",
        "Ldev/fotok/bridge/FoTokVersionText;->setIfTikTokVersion(Landroid/widget/TextView;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;",
    ];
    for signature in targets {
        let Some(&target) = dex.method_lookup.get(signature) else {
            continue;
        };
        let mut first_call = None;
        visit_invokes(bytes, &dex.header, |_, offset, opcode, index| {
            if target == index && is_static_invoke(opcode) && first_call.is_none() {
                first_call = Some(offset);
            }
        })?;
        if let Some(offset) = first_call {
            bail!("obsolete register-unsafe call at DEX offset {offset:#x}: {signature}");
        }
    }
    Ok(())
}

fn scan_patch_locations(bytes: &[u8]) -> Result<(Vec<PatchLocation>, usize)> {
    let scan = DexScan::parse(bytes)?;
    let mut locations = Vec::new();
    let mut count = 0;
    visit_invokes(
        bytes,
        &scan.header,
        |code_offset, instruction_offset, opcode, index| {
            count += 1;
            if let Some(target) = scan.methods.get(usize::from(index))
                && let Some(replacement) =
                    region_replacement(&target.class_descriptor, &target.name, &target.descriptor)
            {
                let replacement_idx = scan
                    .method_lookup
                    .get(&replacement_signature(&replacement))
                    .copied();
                locations.push(PatchLocation {
                    code_offset,
                    instruction_offset,
                    opcode,
                    replacement_idx,
                    target: target.clone(),
                    replacement,
                });
            }
        },
    )?;
    Ok((locations, count))
}

fn count_patchable_invokes(locations: &[PatchLocation]) -> usize {
    locations
        .iter()
        .filter(|location| location.replacement_idx.is_some())
        .count()
}

fn report_for_locations(
    dex: &Path,
    scanned_invokes: usize,
    locations: &[PatchLocation],
    patched_invokes: usize,
) -> DexInvokePatchReport {
    let targets = locations
        .iter()
        .map(|location| DexInvokePatchTarget {
            code_offset: location.code_offset,
            instruction_offset: location.instruction_offset,
            opcode: opcode_name(location.opcode).to_string(),
            target: method_ref_signature(&location.target),
            replacement: replacement_signature(&location.replacement),
            patchable: location.replacement_idx.is_some(),
            patched: patched_invokes > 0 && location.replacement_idx.is_some(),
        })
        .collect::<Vec<_>>();
    let patchable_invokes = targets.iter().filter(|target| target.patchable).count();
    DexInvokePatchReport {
        version: 1,
        dex: dex
            .file_name()
            .and_then(|name| name.to_str())
            .unwrap_or_default()
            .to_string(),
        scanned_invokes,
        target_invokes: targets.len(),
        patchable_invokes,
        patched_invokes,
        missing_references: targets.len().saturating_sub(patchable_invokes),
        targets,
    }
}

fn write_report(path: &Path, report: &DexInvokePatchReport) -> Result<()> {
    if let Some(parent) = path.parent() {
        fs::create_dir_all(parent)
            .with_context(|| format!("create report dir {}", parent.display()))?;
    }
    let json = serde_json::to_string_pretty(report)?;
    fs::write(path, json).with_context(|| format!("write dex patch report {}", path.display()))
}

fn patch_invoke_instruction(
    bytes: &mut [u8],
    location: &PatchLocation,
    replacement_idx: u16,
) -> Result<()> {
    let offset = usize::try_from(location.instruction_offset)?;
    let opcode = if is_range_invoke(location.opcode) {
        0x77
    } else {
        0x71
    };
    *bytes
        .get_mut(offset)
        .ok_or_else(|| anyhow!("instruction opcode offset out of bounds"))? = opcode;
    write_u16(bytes, offset + 2, replacement_idx)?;
    if location
        .replacement
        .replacement_descriptor
        .starts_with("()")
    {
        clear_invoke_arguments(bytes, offset)?;
    }
    Ok(())
}

fn clear_invoke_arguments(bytes: &mut [u8], offset: usize) -> Result<()> {
    *bytes
        .get_mut(offset + 1)
        .ok_or_else(|| anyhow!("invoke argument count offset out of bounds"))? = 0;
    write_u16(bytes, offset + 4, 0)
}

pub(super) fn refresh_dex_hashes(bytes: &mut [u8]) -> Result<()> {
    if bytes.len() < HEADER_SIZE {
        bail!("dex too small for header");
    }
    let signature_start = SIGNATURE_OFFSET + SIGNATURE_SIZE;
    let mut hasher = Sha1::new();
    hasher.update(&bytes[signature_start..]);
    let digest = hasher.finalize();
    bytes[SIGNATURE_OFFSET..SIGNATURE_OFFSET + SIGNATURE_SIZE].copy_from_slice(&digest);

    let checksum = adler32(&bytes[SIGNATURE_OFFSET..]);
    write_u32(bytes, CHECKSUM_OFFSET, checksum)?;
    Ok(())
}

fn adler32(bytes: &[u8]) -> u32 {
    const MOD_ADLER: u32 = 65_521;
    let mut a = 1u32;
    let mut b = 0u32;
    for byte in bytes {
        a = (a + u32::from(*byte)) % MOD_ADLER;
        b = (b + a) % MOD_ADLER;
    }
    (b << 16) | a
}

fn seed_missing_references(bytes: &[u8], locations: &[PatchLocation]) -> Result<Vec<u8>> {
    let parsed = ParsedDex::parse(bytes)?;
    let mut builder = DexReferenceBuilder::new(bytes, parsed);
    for location in locations
        .iter()
        .filter(|location| location.replacement_idx.is_none())
    {
        builder.ensure_replacement(&location.replacement)?;
    }
    builder.finish()
}

struct ParsedDex {
    header: DexHeader,
    strings: Vec<String>,
    type_descriptor_indices: Vec<u32>,
    type_descriptors: Vec<String>,
    protos: Vec<ProtoId>,
    proto_descriptors: Vec<String>,
    methods: Vec<MethodId>,
}

#[derive(Clone)]
struct ProtoId {
    shorty_idx: u32,
    return_type_idx: u32,
    parameters_off: u32,
}

#[derive(Clone)]
struct MethodId {
    class_idx: u16,
    proto_idx: u16,
    name_idx: u32,
}

impl ParsedDex {
    fn parse(bytes: &[u8]) -> Result<Self> {
        let scan = DexScan::parse(bytes)?;
        let header = scan.header.clone();
        let strings = read_strings(bytes, &header)?;
        let type_descriptors = read_type_descriptors(bytes, &header, &strings)?;
        let proto_descriptors = read_proto_descriptors(bytes, &header, &type_descriptors)?;
        let type_descriptor_indices = read_type_descriptor_indices(bytes, &scan.header)?;
        let protos = read_proto_ids(bytes, &scan.header)?;
        let methods = read_method_ids(bytes, &scan.header)?;
        Ok(Self {
            header,
            strings,
            type_descriptor_indices,
            type_descriptors,
            proto_descriptors,
            protos,
            methods,
        })
    }
}

struct DexReferenceBuilder<'a> {
    input: &'a [u8],
    parsed: ParsedDex,
    strings: Vec<String>,
    type_descriptor_indices: Vec<u32>,
    type_descriptors: Vec<String>,
    protos: Vec<ProtoId>,
    proto_descriptors: Vec<String>,
    methods: Vec<MethodId>,
    string_lookup: HashMap<String, u32>,
    type_lookup: HashMap<String, u16>,
    proto_lookup: HashMap<String, u16>,
    method_lookup: HashMap<String, u16>,
    extra_string_data: Vec<(u32, Vec<u8>)>,
    extra_type_lists: HashMap<String, u32>,
}

impl<'a> DexReferenceBuilder<'a> {
    fn new(input: &'a [u8], parsed: ParsedDex) -> Self {
        let string_lookup = parsed
            .strings
            .iter()
            .enumerate()
            .filter_map(|(index, value)| {
                u32::try_from(index)
                    .ok()
                    .map(|index| (value.clone(), index))
            })
            .collect();
        let type_lookup = parsed
            .type_descriptors
            .iter()
            .enumerate()
            .filter_map(|(index, value)| {
                u16::try_from(index)
                    .ok()
                    .map(|index| (value.clone(), index))
            })
            .collect();
        let proto_lookup = parsed
            .proto_descriptors
            .iter()
            .enumerate()
            .filter_map(|(index, value)| {
                u16::try_from(index)
                    .ok()
                    .map(|index| (value.clone(), index))
            })
            .collect();
        let method_lookup = parsed
            .methods
            .iter()
            .enumerate()
            .filter_map(|(index, method)| {
                let class = parsed.type_descriptors.get(usize::from(method.class_idx))?;
                let name = parsed.strings.get(usize::try_from(method.name_idx).ok()?)?;
                let proto = parsed
                    .proto_descriptors
                    .get(usize::from(method.proto_idx))?;
                u16::try_from(index)
                    .ok()
                    .map(|index| (format!("{class}->{name}{proto}"), index))
            })
            .collect();
        Self {
            input,
            strings: parsed.strings.clone(),
            type_descriptor_indices: parsed.type_descriptor_indices.clone(),
            type_descriptors: parsed.type_descriptors.clone(),
            protos: parsed.protos.clone(),
            proto_descriptors: parsed.proto_descriptors.clone(),
            methods: parsed.methods.clone(),
            string_lookup,
            type_lookup,
            proto_lookup,
            method_lookup,
            extra_string_data: Vec::new(),
            extra_type_lists: HashMap::new(),
            parsed,
        }
    }

    fn ensure_replacement(&mut self, replacement: &RegionReplacement) -> Result<u16> {
        let signature = replacement_signature(replacement);
        if let Some(index) = self.method_lookup.get(&signature) {
            return Ok(*index);
        }
        let class_idx = self.ensure_type("Ldev/fotok/bridge/FoTokMock;")?;
        let name_idx = self.ensure_string(replacement.replacement_name)?;
        let proto_idx = self.ensure_proto(replacement.replacement_descriptor)?;
        let method_idx = u16::try_from(self.methods.len())
            .with_context(|| "method_ids limit exceeded while adding FoTokMock reference")?;
        self.methods.push(MethodId {
            class_idx,
            proto_idx,
            name_idx,
        });
        self.method_lookup.insert(signature, method_idx);
        Ok(method_idx)
    }

    fn ensure_string(&mut self, value: &str) -> Result<u32> {
        if let Some(index) = self.string_lookup.get(value) {
            return Ok(*index);
        }
        let index = u32::try_from(self.strings.len())?;
        self.strings.push(value.to_string());
        self.string_lookup.insert(value.to_string(), index);
        self.extra_string_data
            .push((index, encode_string_data(value)?));
        Ok(index)
    }

    fn ensure_type(&mut self, descriptor: &str) -> Result<u16> {
        if let Some(index) = self.type_lookup.get(descriptor) {
            return Ok(*index);
        }
        let descriptor_idx = self.ensure_string(descriptor)?;
        let index = u16::try_from(self.type_descriptors.len())
            .with_context(|| "type_ids limit exceeded while adding FoTokMock reference")?;
        self.type_descriptors.push(descriptor.to_string());
        self.type_descriptor_indices.push(descriptor_idx);
        self.type_lookup.insert(descriptor.to_string(), index);
        Ok(index)
    }

    fn ensure_proto(&mut self, descriptor: &str) -> Result<u16> {
        if let Some(index) = self.proto_lookup.get(descriptor) {
            return Ok(*index);
        }
        let shorty = shorty_descriptor(descriptor)?;
        let shorty_idx = self.ensure_string(&shorty)?;
        let (parameters, return_type) = parse_proto_descriptor(descriptor)?;
        let return_type_idx = u32::from(self.ensure_type(&return_type)?);
        for parameter in &parameters {
            self.ensure_type(parameter)?;
        }
        let parameters_off = if parameters.is_empty() {
            0
        } else {
            let key = parameters.join("");
            if let Some(offset) = self.extra_type_lists.get(&key) {
                *offset
            } else {
                let offset = 0;
                self.extra_type_lists.insert(key, offset);
                offset
            }
        };
        let index = u16::try_from(self.protos.len())
            .with_context(|| "proto_ids limit exceeded while adding FoTokMock reference")?;
        self.protos.push(ProtoId {
            shorty_idx,
            return_type_idx,
            parameters_off,
        });
        self.proto_descriptors.push(descriptor.to_string());
        self.proto_lookup.insert(descriptor.to_string(), index);
        Ok(index)
    }

    fn finish(mut self) -> Result<Vec<u8>> {
        let mut output = self.parsed_input().to_vec();
        align_vec(&mut output, 4);

        let string_offsets = self.write_extra_string_data(&mut output)?;
        let type_list_offsets = self.write_type_lists(&mut output)?;
        self.patch_new_proto_parameter_offsets(&type_list_offsets)?;

        align_vec(&mut output, 4);
        let string_ids_off = u32::try_from(output.len())?;
        for index in 0..self.strings.len() {
            let offset = if index < usize::try_from(self.parsed.header.string_ids_size)? {
                read_u32(
                    self.parsed_input(),
                    checked_offset(self.parsed.header.string_ids_off, u32::try_from(index)?, 4)?,
                )?
            } else {
                *string_offsets
                    .get(&u32::try_from(index)?)
                    .ok_or_else(|| anyhow!("missing seeded string offset"))?
            };
            output.extend_from_slice(&offset.to_le_bytes());
        }

        align_vec(&mut output, 4);
        let type_ids_off = u32::try_from(output.len())?;
        for descriptor_idx in &self.type_descriptor_indices {
            output.extend_from_slice(&descriptor_idx.to_le_bytes());
        }

        align_vec(&mut output, 4);
        let proto_ids_off = u32::try_from(output.len())?;
        for proto in &self.protos {
            output.extend_from_slice(&proto.shorty_idx.to_le_bytes());
            output.extend_from_slice(&proto.return_type_idx.to_le_bytes());
            output.extend_from_slice(&proto.parameters_off.to_le_bytes());
        }

        align_vec(&mut output, 4);
        let method_ids_off = u32::try_from(output.len())?;
        for method in &self.methods {
            output.extend_from_slice(&method.class_idx.to_le_bytes());
            output.extend_from_slice(&method.proto_idx.to_le_bytes());
            output.extend_from_slice(&method.name_idx.to_le_bytes());
        }

        write_u32(
            &mut output,
            STRING_IDS_SIZE_OFFSET,
            u32::try_from(self.strings.len())?,
        )?;
        write_u32(&mut output, STRING_IDS_OFF_OFFSET, string_ids_off)?;
        write_u32(
            &mut output,
            TYPE_IDS_SIZE_OFFSET,
            u32::try_from(self.type_descriptor_indices.len())?,
        )?;
        write_u32(&mut output, TYPE_IDS_OFF_OFFSET, type_ids_off)?;
        write_u32(
            &mut output,
            PROTO_IDS_SIZE_OFFSET,
            u32::try_from(self.protos.len())?,
        )?;
        write_u32(&mut output, PROTO_IDS_OFF_OFFSET, proto_ids_off)?;
        write_u32(
            &mut output,
            METHOD_IDS_SIZE_OFFSET,
            u32::try_from(self.methods.len())?,
        )?;
        write_u32(&mut output, METHOD_IDS_OFF_OFFSET, method_ids_off)?;
        patch_map_item(
            &mut output,
            MAP_STRING_ID,
            u32::try_from(self.strings.len())?,
            string_ids_off,
        )?;
        patch_map_item(
            &mut output,
            MAP_TYPE_ID,
            u32::try_from(self.type_descriptor_indices.len())?,
            type_ids_off,
        )?;
        patch_map_item(
            &mut output,
            MAP_PROTO_ID,
            u32::try_from(self.protos.len())?,
            proto_ids_off,
        )?;
        patch_map_item(
            &mut output,
            MAP_METHOD_ID,
            u32::try_from(self.methods.len())?,
            method_ids_off,
        )?;
        rewrite_map_list(
            &mut output,
            self.extra_string_data.len(),
            string_offsets.values().copied().min(),
            type_list_offsets.len(),
            type_list_offsets.values().copied().min(),
        )?;
        clear_unmapped_padding(&mut output)?;
        let file_size = u32::try_from(output.len())?;
        write_u32(&mut output, FILE_SIZE_OFFSET, file_size)?;
        let data_off = read_u32(&output, DATA_OFF_OFFSET)?;
        write_u32(
            &mut output,
            DATA_SIZE_OFFSET,
            file_size.saturating_sub(data_off),
        )?;
        refresh_dex_hashes(&mut output)?;
        Ok(output)
    }

    fn parsed_input(&self) -> &[u8] {
        self.input
    }

    fn write_extra_string_data(&self, output: &mut Vec<u8>) -> Result<HashMap<u32, u32>> {
        let mut offsets = HashMap::new();
        for (index, data) in &self.extra_string_data {
            offsets.insert(*index, u32::try_from(output.len())?);
            output.extend_from_slice(data);
        }
        Ok(offsets)
    }

    fn write_type_lists(&mut self, output: &mut Vec<u8>) -> Result<HashMap<String, u32>> {
        let keys = self.extra_type_lists.keys().cloned().collect::<Vec<_>>();
        let mut offsets = HashMap::new();
        for key in keys {
            align_vec(output, 4);
            let offset = u32::try_from(output.len())?;
            let parameters = parse_concatenated_types(&key)?;
            output.extend_from_slice(&u32::try_from(parameters.len())?.to_le_bytes());
            for parameter in parameters {
                let type_idx = self.ensure_type(&parameter)?;
                output.extend_from_slice(&type_idx.to_le_bytes());
            }
            if parameters_need_padding(output.len()) {
                output.extend_from_slice(&0u16.to_le_bytes());
            }
            offsets.insert(key, offset);
        }
        Ok(offsets)
    }

    fn patch_new_proto_parameter_offsets(
        &mut self,
        type_list_offsets: &HashMap<String, u32>,
    ) -> Result<()> {
        for index in usize::try_from(self.parsed.header.proto_ids_size)?..self.protos.len() {
            let descriptor = self
                .proto_descriptors
                .get(index)
                .ok_or_else(|| anyhow!("missing proto descriptor"))?;
            let (parameters, _) = parse_proto_descriptor(descriptor)?;
            if !parameters.is_empty() {
                let key = parameters.join("");
                self.protos[index].parameters_off = *type_list_offsets
                    .get(&key)
                    .ok_or_else(|| anyhow!("missing type list offset for seeded proto"))?;
            }
        }
        Ok(())
    }
}

fn read_type_descriptor_indices(bytes: &[u8], header: &DexHeader) -> Result<Vec<u32>> {
    let mut indices = Vec::new();
    for index in 0..header.type_ids_size {
        indices.push(read_u32(
            bytes,
            checked_offset(header.type_ids_off, index, 4)?,
        )?);
    }
    Ok(indices)
}

fn read_proto_ids(bytes: &[u8], header: &DexHeader) -> Result<Vec<ProtoId>> {
    let mut protos = Vec::new();
    for index in 0..header.proto_ids_size {
        let offset = checked_offset(header.proto_ids_off, index, 12)?;
        protos.push(ProtoId {
            shorty_idx: read_u32(bytes, offset)?,
            return_type_idx: read_u32(bytes, offset + 4)?,
            parameters_off: read_u32(bytes, offset + 8)?,
        });
    }
    Ok(protos)
}

fn read_method_ids(bytes: &[u8], header: &DexHeader) -> Result<Vec<MethodId>> {
    let mut methods = Vec::new();
    for index in 0..header.method_ids_size {
        let offset = checked_offset(header.method_ids_off, index, 8)?;
        methods.push(MethodId {
            class_idx: read_u16(bytes, offset)?,
            proto_idx: read_u16(bytes, offset + 2)?,
            name_idx: read_u32(bytes, offset + 4)?,
        });
    }
    Ok(methods)
}

fn parse_proto_descriptor(descriptor: &str) -> Result<(Vec<String>, String)> {
    let close = descriptor
        .find(')')
        .ok_or_else(|| anyhow!("invalid proto descriptor: {descriptor}"))?;
    if !descriptor.starts_with('(') {
        bail!("invalid proto descriptor: {descriptor}");
    }
    let parameters = parse_concatenated_types(&descriptor[1..close])?;
    let return_type = descriptor[close + 1..].to_string();
    if return_type.is_empty() {
        bail!("invalid proto return type: {descriptor}");
    }
    Ok((parameters, return_type))
}

fn parse_concatenated_types(types: &str) -> Result<Vec<String>> {
    let mut result = Vec::new();
    let bytes = types.as_bytes();
    let mut index = 0usize;
    while index < bytes.len() {
        let start = index;
        while bytes.get(index).is_some_and(|byte| *byte == b'[') {
            index += 1;
        }
        match bytes.get(index).copied() {
            Some(b'L') => {
                while bytes.get(index).is_some_and(|byte| *byte != b';') {
                    index += 1;
                }
                if index >= bytes.len() {
                    bail!("unterminated object type in descriptor: {types}");
                }
                index += 1;
            }
            Some(b'B' | b'C' | b'D' | b'F' | b'I' | b'J' | b'S' | b'Z' | b'V') => {
                index += 1;
            }
            Some(_) => bail!("invalid type descriptor: {types}"),
            None => break,
        }
        result.push(types[start..index].to_string());
    }
    Ok(result)
}

fn shorty_descriptor(proto: &str) -> Result<String> {
    let (parameters, return_type) = parse_proto_descriptor(proto)?;
    let mut shorty = String::new();
    shorty.push(shorty_type(&return_type)?);
    for parameter in parameters {
        shorty.push(shorty_type(&parameter)?);
    }
    Ok(shorty)
}

fn shorty_type(descriptor: &str) -> Result<char> {
    Ok(match descriptor.as_bytes().first().copied() {
        Some(b'[' | b'L') => 'L',
        Some(value @ (b'B' | b'C' | b'D' | b'F' | b'I' | b'J' | b'S' | b'V' | b'Z')) => {
            char::from(value)
        }
        _ => bail!("invalid type for shorty descriptor: {descriptor}"),
    })
}

fn encode_string_data(value: &str) -> Result<Vec<u8>> {
    let mut output = encode_uleb128(u32::try_from(value.chars().count())?);
    output.extend_from_slice(value.as_bytes());
    output.push(0);
    Ok(output)
}

fn encode_uleb128(mut value: u32) -> Vec<u8> {
    let mut output = Vec::new();
    loop {
        let mut byte = (value & 0x7f) as u8;
        value >>= 7;
        if value != 0 {
            byte |= 0x80;
        }
        output.push(byte);
        if value == 0 {
            return output;
        }
    }
}

fn align_vec(bytes: &mut Vec<u8>, alignment: usize) {
    while !bytes.len().is_multiple_of(alignment) {
        bytes.push(0);
    }
}

fn parameters_need_padding(byte_len: usize) -> bool {
    !byte_len.is_multiple_of(4)
}

fn patch_map_item(bytes: &mut [u8], type_code: u16, size: u32, offset: u32) -> Result<()> {
    let map_item = find_map_item(bytes, type_code)?;
    write_u32(bytes, map_item + 4, size)?;
    write_u32(bytes, map_item + 8, offset)?;
    Ok(())
}

#[cfg(test)]
fn sort_map_list_by_offset(bytes: &mut [u8]) -> Result<()> {
    let map_off = usize::try_from(read_u32(bytes, MAP_OFF_OFFSET)?)?;
    let map_size = usize::try_from(read_u32(bytes, map_off)?)?;
    let mut items = Vec::with_capacity(map_size);
    for index in 0..map_size {
        let offset = map_off + 4 + index * 12;
        items.push(MapItem {
            type_code: read_u16(bytes, offset)?,
            unused: read_u16(bytes, offset + 2)?,
            size: read_u32(bytes, offset + 4)?,
            offset: read_u32(bytes, offset + 8)?,
        });
    }
    items.sort_by_key(|item| item.offset);
    for (index, item) in items.iter().enumerate() {
        let offset = map_off + 4 + index * 12;
        write_u16(bytes, offset, item.type_code)?;
        write_u16(bytes, offset + 2, item.unused)?;
        write_u32(bytes, offset + 4, item.size)?;
        write_u32(bytes, offset + 8, item.offset)?;
    }
    Ok(())
}

fn rewrite_map_list(
    bytes: &mut Vec<u8>,
    extra_string_data_size: usize,
    extra_string_data_off: Option<u32>,
    extra_type_list_size: usize,
    extra_type_list_off: Option<u32>,
) -> Result<()> {
    let old_map_off = usize::try_from(read_u32(bytes, MAP_OFF_OFFSET)?)?;
    let old_map_size = usize::try_from(read_u32(bytes, old_map_off)?)?;
    let old_map_end = old_map_off
        .checked_add(4 + old_map_size.saturating_mul(12))
        .ok_or_else(|| anyhow!("old map list end offset overflow"))?;
    let mut items = read_map_items(bytes)?;
    items.retain(|item| item.type_code != MAP_LIST);

    if extra_string_data_size > 0 {
        items.push(MapItem {
            type_code: MAP_STRING_DATA,
            unused: 0,
            size: u32::try_from(extra_string_data_size)?,
            offset: extra_string_data_off
                .ok_or_else(|| anyhow!("missing extra string data offset"))?,
        });
    }
    if extra_type_list_size > 0 {
        items.push(MapItem {
            type_code: MAP_TYPE_LIST,
            unused: 0,
            size: u32::try_from(extra_type_list_size)?,
            offset: extra_type_list_off.ok_or_else(|| anyhow!("missing extra type list offset"))?,
        });
    }

    let old_map = bytes
        .get_mut(old_map_off..old_map_end)
        .ok_or_else(|| anyhow!("old map list range out of bounds"))?;
    old_map.fill(0);

    align_vec(bytes, 4);
    let new_map_off = u32::try_from(bytes.len())?;
    items.push(MapItem {
        type_code: MAP_LIST,
        unused: 0,
        size: 1,
        offset: new_map_off,
    });
    items.sort_by_key(|item| item.offset);
    write_u32(bytes, MAP_OFF_OFFSET, new_map_off)?;
    bytes.extend_from_slice(&u32::try_from(items.len())?.to_le_bytes());
    for item in items {
        bytes.extend_from_slice(&item.type_code.to_le_bytes());
        bytes.extend_from_slice(&item.unused.to_le_bytes());
        bytes.extend_from_slice(&item.size.to_le_bytes());
        bytes.extend_from_slice(&item.offset.to_le_bytes());
    }
    Ok(())
}

fn read_map_items(bytes: &[u8]) -> Result<Vec<MapItem>> {
    let map_off = usize::try_from(read_u32(bytes, MAP_OFF_OFFSET)?)?;
    let map_size = usize::try_from(read_u32(bytes, map_off)?)?;
    let mut items = Vec::with_capacity(map_size);
    for index in 0..map_size {
        let offset = map_off + 4 + index * 12;
        items.push(MapItem {
            type_code: read_u16(bytes, offset)?,
            unused: read_u16(bytes, offset + 2)?,
            size: read_u32(bytes, offset + 4)?,
            offset: read_u32(bytes, offset + 8)?,
        });
    }
    Ok(items)
}

fn clear_unmapped_padding(bytes: &mut [u8]) -> Result<()> {
    let map_off = usize::try_from(read_u32(bytes, MAP_OFF_OFFSET)?)?;
    let map_size = usize::try_from(read_u32(bytes, map_off)?)?;
    let mut items = Vec::with_capacity(map_size);
    for index in 0..map_size {
        let offset = map_off + 4 + index * 12;
        items.push(MapItem {
            type_code: read_u16(bytes, offset)?,
            unused: read_u16(bytes, offset + 2)?,
            size: read_u32(bytes, offset + 4)?,
            offset: read_u32(bytes, offset + 8)?,
        });
    }
    items.sort_by_key(|item| item.offset);

    for pair in items.windows(2) {
        let Some(section_end) = fixed_size_section_end(&pair[0])? else {
            continue;
        };
        let next_section_off = usize::try_from(pair[1].offset)?;
        if next_section_off > section_end {
            let padding = bytes
                .get_mut(section_end..next_section_off)
                .ok_or_else(|| anyhow!("section padding range out of bounds"))?;
            padding.fill(0);
        }
    }
    Ok(())
}

fn fixed_size_section_end(item: &MapItem) -> Result<Option<usize>> {
    let item_size = usize::try_from(item.size)?;
    let byte_size = match item.type_code {
        0x0000 => HEADER_SIZE,
        0x0001 | 0x0002 => 4,
        0x0003 => 12,
        0x0004 | 0x0005 => 8,
        0x0006 => 32,
        0x1000 => return Ok(None),
        _ => return Ok(None),
    };
    Ok(Some(
        usize::try_from(item.offset)?
            .checked_add(item_size.saturating_mul(byte_size))
            .ok_or_else(|| anyhow!("section end offset overflow"))?,
    ))
}

fn find_map_item(bytes: &[u8], type_code: u16) -> Result<usize> {
    let map_off = usize::try_from(read_u32(bytes, MAP_OFF_OFFSET)?)?;
    let map_size = read_u32(bytes, map_off)?;
    for index in 0..map_size {
        let offset = map_off + 4 + usize::try_from(index)? * 12;
        if read_u16(bytes, offset)? == type_code {
            return Ok(offset);
        }
    }
    bail!("DEX map item not found for type 0x{type_code:04x}")
}

struct MapItem {
    type_code: u16,
    unused: u16,
    size: u32,
    offset: u32,
}

struct DexScan<'a> {
    bytes: &'a [u8],
    header: DexHeader,
    type_descriptors: Vec<String>,
    methods: Vec<MethodRef>,
    method_lookup: HashMap<String, u16>,
}

impl<'a> DexScan<'a> {
    fn parse(bytes: &'a [u8]) -> Result<Self> {
        let header = DexHeader::read(bytes)?;
        let strings = read_strings(bytes, &header)?;
        let type_descriptors = read_type_descriptors(bytes, &header, &strings)?;
        let proto_descriptors = read_proto_descriptors(bytes, &header, &type_descriptors)?;
        let methods = read_methods(
            bytes,
            &header,
            &strings,
            &type_descriptors,
            &proto_descriptors,
        )?;
        let method_lookup = methods
            .iter()
            .enumerate()
            .filter_map(|(index, method)| {
                u16::try_from(index)
                    .ok()
                    .map(|index| (method_ref_signature(method), index))
            })
            .collect();
        Ok(Self {
            bytes,
            header,
            type_descriptors,
            methods,
            method_lookup,
        })
    }

    fn count_static_method_invokes_from_class(
        &self,
        host_class_descriptor: &str,
        target_method_signature: &str,
    ) -> Result<usize> {
        let Some(target_method_index) = self.method_lookup.get(target_method_signature).copied()
        else {
            return Ok(0);
        };
        let mut invoke_count = 0usize;
        for class_index in 0..self.header.class_defs_size {
            let class_def_offset = checked_offset(self.header.class_defs_off, class_index, 32)?;
            let class_index = usize::try_from(read_u32(self.bytes, class_def_offset)?)?;
            if self.type_descriptors.get(class_index).map(String::as_str)
                != Some(host_class_descriptor)
            {
                continue;
            }
            let class_data_offset = read_u32(self.bytes, class_def_offset + 24)?;
            if class_data_offset != 0 {
                invoke_count += self.count_static_method_invokes_in_class_data(
                    class_data_offset,
                    target_method_index,
                )?;
            }
        }
        Ok(invoke_count)
    }

    fn count_static_method_invokes_in_class_data(
        &self,
        class_data_offset: u32,
        target_method_index: u16,
    ) -> Result<usize> {
        let mut cursor = usize::try_from(class_data_offset)?;
        let static_fields = read_uleb128(self.bytes, &mut cursor)?;
        let instance_fields = read_uleb128(self.bytes, &mut cursor)?;
        let direct_methods = read_uleb128(self.bytes, &mut cursor)?;
        let virtual_methods = read_uleb128(self.bytes, &mut cursor)?;

        for _ in 0..static_fields + instance_fields {
            let _field_idx_diff = read_uleb128(self.bytes, &mut cursor)?;
            let _access_flags = read_uleb128(self.bytes, &mut cursor)?;
        }

        let mut invoke_count = 0usize;
        for _ in 0..direct_methods + virtual_methods {
            let _method_idx_diff = read_uleb128(self.bytes, &mut cursor)?;
            let _access_flags = read_uleb128(self.bytes, &mut cursor)?;
            let code_offset = read_uleb128(self.bytes, &mut cursor)?;
            if code_offset != 0 {
                invoke_count +=
                    self.count_static_method_invokes_in_code(code_offset, target_method_index)?;
            }
        }
        Ok(invoke_count)
    }

    fn count_static_method_invokes_in_code(
        &self,
        code_offset: u32,
        target_method_index: u16,
    ) -> Result<usize> {
        let code_offset = usize::try_from(code_offset)?;
        let instruction_count = usize::try_from(read_u32(self.bytes, code_offset + 12)?)?;
        let instructions_offset = code_offset + 16;
        let instructions_end = instructions_offset
            .checked_add(
                instruction_count
                    .checked_mul(2)
                    .ok_or_else(|| anyhow!("instruction size overflow"))?,
            )
            .ok_or_else(|| anyhow!("instruction offset overflow"))?;
        let mut cursor = instructions_offset;
        let mut invoke_count = 0usize;
        while cursor < instructions_end {
            let opcode = *self
                .bytes
                .get(cursor)
                .ok_or_else(|| anyhow!("opcode offset out of bounds"))?;
            if is_static_invoke(opcode) && read_u16(self.bytes, cursor + 2)? == target_method_index
            {
                invoke_count += 1;
            }
            cursor = cursor
                .checked_add(instruction_width_bytes(self.bytes, cursor)?)
                .ok_or_else(|| anyhow!("instruction cursor overflow"))?;
        }
        if cursor != instructions_end {
            bail!("instruction stream extends past code item");
        }
        Ok(invoke_count)
    }
}

fn visit_invokes(
    bytes: &[u8],
    header: &DexHeader,
    mut visit: impl FnMut(u32, u32, u8, u16),
) -> Result<()> {
    for class_index in 0..header.class_defs_size {
        let class_def_offset = checked_offset(header.class_defs_off, class_index, 32)?;
        let class_data_off = read_u32(bytes, class_def_offset + 24)?;
        if class_data_off == 0 {
            continue;
        }
        visit_class_invokes(bytes, class_data_off, &mut visit)?;
    }
    Ok(())
}

fn visit_class_invokes(
    bytes: &[u8],
    class_data_off: u32,
    visit: &mut impl FnMut(u32, u32, u8, u16),
) -> Result<()> {
    let mut cursor = usize::try_from(class_data_off)?;
    let static_fields = read_uleb128(bytes, &mut cursor)?;
    let instance_fields = read_uleb128(bytes, &mut cursor)?;
    let direct_methods = read_uleb128(bytes, &mut cursor)?;
    let virtual_methods = read_uleb128(bytes, &mut cursor)?;

    for _ in 0..static_fields + instance_fields {
        let _field_idx_diff = read_uleb128(bytes, &mut cursor)?;
        let _access_flags = read_uleb128(bytes, &mut cursor)?;
    }
    for _ in 0..direct_methods + virtual_methods {
        let _method_idx_diff = read_uleb128(bytes, &mut cursor)?;
        let _access_flags = read_uleb128(bytes, &mut cursor)?;
        let code_off = read_uleb128(bytes, &mut cursor)?;
        if code_off != 0 {
            visit_code_invokes(bytes, code_off, visit)?;
        }
    }
    Ok(())
}

fn visit_code_invokes(
    bytes: &[u8],
    code_off: u32,
    visit: &mut impl FnMut(u32, u32, u8, u16),
) -> Result<()> {
    let code_offset = usize::try_from(code_off)?;
    let insns_size = usize::try_from(read_u32(bytes, code_offset + 12)?)?;
    let insns_offset = code_offset + 16;
    let mut cursor = insns_offset;
    let end = insns_offset
        .checked_add(
            insns_size
                .checked_mul(2)
                .ok_or_else(|| anyhow!("insns size overflow"))?,
        )
        .ok_or_else(|| anyhow!("insns offset overflow"))?;
    while cursor < end {
        let opcode = *bytes
            .get(cursor)
            .ok_or_else(|| anyhow!("opcode offset out of bounds"))?;
        if is_invoke(opcode) {
            visit(
                code_off,
                u32::try_from(cursor)?,
                opcode,
                read_u16(bytes, cursor + 2)?,
            );
        }
        cursor = cursor
            .checked_add(instruction_width_bytes(bytes, cursor)?)
            .ok_or_else(|| anyhow!("instruction cursor overflow"))?;
    }
    Ok(())
}

fn read_strings(bytes: &[u8], header: &DexHeader) -> Result<Vec<String>> {
    let mut strings = Vec::new();
    for index in 0..header.string_ids_size {
        let offset = checked_offset(header.string_ids_off, index, 4)?;
        let string_data_off = read_u32(bytes, offset)?;
        strings.push(read_string_data(bytes, string_data_off)?);
    }
    Ok(strings)
}

fn read_string_data(bytes: &[u8], string_data_off: u32) -> Result<String> {
    let mut cursor = usize::try_from(string_data_off)?;
    let _utf16_size = read_uleb128(bytes, &mut cursor)?;
    let start = cursor;
    while bytes.get(cursor).is_some_and(|byte| *byte != 0) {
        cursor += 1;
    }
    let data = bytes
        .get(start..cursor)
        .ok_or_else(|| anyhow!("string data out of bounds"))?;
    Ok(String::from_utf8_lossy(data).into_owned())
}

fn read_type_descriptors(
    bytes: &[u8],
    header: &DexHeader,
    strings: &[String],
) -> Result<Vec<String>> {
    let mut descriptors = Vec::new();
    for index in 0..header.type_ids_size {
        let offset = checked_offset(header.type_ids_off, index, 4)?;
        let descriptor_idx = usize::try_from(read_u32(bytes, offset)?)?;
        descriptors.push(
            strings
                .get(descriptor_idx)
                .ok_or_else(|| anyhow!("type descriptor string index out of bounds"))?
                .clone(),
        );
    }
    Ok(descriptors)
}

fn read_proto_descriptors(
    bytes: &[u8],
    header: &DexHeader,
    types: &[String],
) -> Result<Vec<String>> {
    let mut descriptors = Vec::new();
    for index in 0..header.proto_ids_size {
        let offset = checked_offset(header.proto_ids_off, index, 12)?;
        let return_type_idx = usize::try_from(read_u32(bytes, offset + 4)?)?;
        let parameters_off = read_u32(bytes, offset + 8)?;
        let mut descriptor = "(".to_string();
        if parameters_off != 0 {
            let parameters_offset = usize::try_from(parameters_off)?;
            let parameters_size = read_u32(bytes, parameters_offset)?;
            for parameter_index in 0..parameters_size {
                let type_idx = usize::from(read_u16(
                    bytes,
                    parameters_offset + 4 + usize::try_from(parameter_index)? * 2,
                )?);
                descriptor.push_str(
                    types
                        .get(type_idx)
                        .ok_or_else(|| anyhow!("parameter type index out of bounds"))?,
                );
            }
        }
        descriptor.push(')');
        descriptor.push_str(
            types
                .get(return_type_idx)
                .ok_or_else(|| anyhow!("return type index out of bounds"))?,
        );
        descriptors.push(descriptor);
    }
    Ok(descriptors)
}

fn read_methods(
    bytes: &[u8],
    header: &DexHeader,
    strings: &[String],
    types: &[String],
    protos: &[String],
) -> Result<Vec<MethodRef>> {
    let mut methods = Vec::new();
    for index in 0..header.method_ids_size {
        let offset = checked_offset(header.method_ids_off, index, 8)?;
        let class_idx = usize::from(read_u16(bytes, offset)?);
        let proto_idx = usize::from(read_u16(bytes, offset + 2)?);
        let name_idx = usize::try_from(read_u32(bytes, offset + 4)?)?;
        methods.push(MethodRef {
            class_descriptor: types
                .get(class_idx)
                .ok_or_else(|| anyhow!("method class index out of bounds"))?
                .clone(),
            name: strings
                .get(name_idx)
                .ok_or_else(|| anyhow!("method name index out of bounds"))?
                .clone(),
            descriptor: protos
                .get(proto_idx)
                .ok_or_else(|| anyhow!("method proto index out of bounds"))?
                .clone(),
        });
    }
    Ok(methods)
}

fn region_replacement(class: &str, name: &str, descriptor: &str) -> Option<RegionReplacement> {
    let replacement = match (class, name, descriptor) {
        ("Landroid/telephony/TelephonyManager;", "getSimCountryIso", "()Ljava/lang/String;") => (
            "getSimCountryIso",
            "(Landroid/telephony/TelephonyManager;)Ljava/lang/String;",
        ),
        (
            "Landroid/telephony/TelephonyManager;",
            "getNetworkCountryIso",
            "()Ljava/lang/String;",
        ) => (
            "getNetworkCountryIso",
            "(Landroid/telephony/TelephonyManager;)Ljava/lang/String;",
        ),
        ("Landroid/telephony/TelephonyManager;", "getSimOperator", "()Ljava/lang/String;") => (
            "getSimOperator",
            "(Landroid/telephony/TelephonyManager;)Ljava/lang/String;",
        ),
        ("Landroid/telephony/TelephonyManager;", "getNetworkOperator", "()Ljava/lang/String;") => (
            "getNetworkOperator",
            "(Landroid/telephony/TelephonyManager;)Ljava/lang/String;",
        ),
        ("Landroid/telephony/TelephonyManager;", "getSimOperatorName", "()Ljava/lang/String;") => (
            "getSimOperatorName",
            "(Landroid/telephony/TelephonyManager;)Ljava/lang/String;",
        ),
        (
            "Landroid/telephony/TelephonyManager;",
            "getNetworkOperatorName",
            "()Ljava/lang/String;",
        ) => (
            "getNetworkOperatorName",
            "(Landroid/telephony/TelephonyManager;)Ljava/lang/String;",
        ),
        ("Ljava/util/Locale;", "getCountry", "()Ljava/lang/String;") => {
            ("getCountry", "(Ljava/util/Locale;)Ljava/lang/String;")
        }
        ("Ljava/util/Locale;", "getDefault", "()Ljava/util/Locale;") => {
            ("getDefaultLocale", "()Ljava/util/Locale;")
        }
        ("Landroid/telephony/SubscriptionInfo;", "getCountryIso", "()Ljava/lang/String;") => (
            "getSubscriptionCountryIso",
            "(Landroid/telephony/SubscriptionInfo;)Ljava/lang/String;",
        ),
        ("Landroid/telephony/SubscriptionInfo;", "getMcc", "()I") => (
            "getSubscriptionMcc",
            "(Landroid/telephony/SubscriptionInfo;)I",
        ),
        ("Landroid/telephony/SubscriptionInfo;", "getMnc", "()I") => (
            "getSubscriptionMnc",
            "(Landroid/telephony/SubscriptionInfo;)I",
        ),
        ("Landroid/telephony/SubscriptionInfo;", "getMccString", "()Ljava/lang/String;") => (
            "getSubscriptionMccString",
            "(Landroid/telephony/SubscriptionInfo;)Ljava/lang/String;",
        ),
        ("Landroid/telephony/SubscriptionInfo;", "getMncString", "()Ljava/lang/String;") => (
            "getSubscriptionMncString",
            "(Landroid/telephony/SubscriptionInfo;)Ljava/lang/String;",
        ),
        (
            "Landroid/telephony/SubscriptionInfo;",
            "getCarrierName",
            "()Ljava/lang/CharSequence;",
        ) => (
            "getSubscriptionCarrierName",
            "(Landroid/telephony/SubscriptionInfo;)Ljava/lang/CharSequence;",
        ),
        (
            "Landroid/telephony/SubscriptionInfo;",
            "getDisplayName",
            "()Ljava/lang/CharSequence;",
        ) => (
            "getSubscriptionDisplayName",
            "(Landroid/telephony/SubscriptionInfo;)Ljava/lang/CharSequence;",
        ),
        (_, "getCurrentRegionCode", descriptor) if descriptor.ends_with(")Ljava/lang/String;") => {
            ("getAppRegionStatic", "()Ljava/lang/String;")
        }
        (_, "getStoreRegionUpperCase", descriptor)
            if descriptor.ends_with(")Ljava/lang/String;") =>
        {
            ("getAppRegionStatic", "()Ljava/lang/String;")
        }
        (_, "getStoreRegion", descriptor) if descriptor.ends_with(")Ljava/lang/String;") => {
            ("getAppRegionStatic", "()Ljava/lang/String;")
        }
        _ => return None,
    };
    Some(RegionReplacement {
        replacement_name: replacement.0,
        replacement_descriptor: replacement.1,
    })
}

fn method_ref_signature(method: &MethodRef) -> String {
    format!(
        "{}->{}{}",
        method.class_descriptor, method.name, method.descriptor
    )
}

fn replacement_signature(replacement: &RegionReplacement) -> String {
    format!(
        "Ldev/fotok/bridge/FoTokMock;->{}{}",
        replacement.replacement_name, replacement.replacement_descriptor
    )
}

fn is_invoke(opcode: u8) -> bool {
    matches!(opcode, 0x6e..=0x72 | 0x74..=0x78)
}

fn is_range_invoke(opcode: u8) -> bool {
    matches!(opcode, 0x74..=0x78)
}

fn is_static_invoke(opcode: u8) -> bool {
    matches!(opcode, 0x71 | 0x77)
}

fn opcode_name(opcode: u8) -> &'static str {
    match opcode {
        0x6e => "invoke-virtual",
        0x6f => "invoke-super",
        0x70 => "invoke-direct",
        0x71 => "invoke-static",
        0x72 => "invoke-interface",
        0x74 => "invoke-virtual/range",
        0x75 => "invoke-super/range",
        0x76 => "invoke-direct/range",
        0x77 => "invoke-static/range",
        0x78 => "invoke-interface/range",
        _ => "unknown",
    }
}

fn instruction_width_bytes(bytes: &[u8], offset: usize) -> Result<usize> {
    let opcode = *bytes
        .get(offset)
        .ok_or_else(|| anyhow!("instruction offset out of bounds"))?;
    if opcode == 0x00 {
        let code_unit = read_u16(bytes, offset)?;
        // Switch payloads store a u16 entry count right after the ident.
        return match code_unit >> 8 {
            0x01 => {
                let size = usize::from(read_u16(bytes, offset + 2)?);
                Ok((4 + size * 2) * 2)
            }
            0x02 => {
                let size = usize::from(read_u16(bytes, offset + 2)?);
                Ok((2 + size * 4) * 2)
            }
            0x03 => {
                let element_width = usize::from(read_u16(bytes, offset + 2)?);
                let size = usize::try_from(read_u32(bytes, offset + 4)?)?;
                let data_bytes = element_width
                    .checked_mul(size)
                    .ok_or_else(|| anyhow!("array payload size overflow"))?;
                Ok((4 * 2) + data_bytes.next_multiple_of(2))
            }
            _ => Ok(2),
        };
    }
    Ok(match opcode {
        0x01 | 0x04 | 0x07 | 0x21 | 0x7b..=0x8f => 2,
        0x0a..=0x11 | 0x12 | 0x1d | 0x1e | 0x27 | 0x28 | 0xb0..=0xcf => 2,
        0x02
        | 0x05
        | 0x08
        | 0x13
        | 0x15
        | 0x16
        | 0x19
        | 0x1a
        | 0x1c
        | 0x1f
        | 0x20
        | 0x22
        | 0x23
        | 0x29
        | 0x2d..=0x31
        | 0x32..=0x37
        | 0x38..=0x3d
        | 0x44..=0x51
        | 0x52..=0x5f
        | 0x60..=0x6d
        | 0x90..=0xaf
        | 0xd0..=0xe2 => 4,
        0x03 | 0x06 | 0x09 | 0x14 | 0x17 | 0x1b | 0x24..=0x2c | 0x6e..=0x72 | 0x74..=0x78 => 6,
        0x18 => 10,
        0xfa | 0xfb => 8,
        0xfc | 0xfd => 6,
        0xfe | 0xff => 4,
        0x3e..=0x43 | 0x73 | 0x79 | 0x7a => 2,
        _ => 2,
    })
}

fn checked_offset(base: u32, index: u32, width: usize) -> Result<usize> {
    usize::try_from(base)?
        .checked_add(
            usize::try_from(index)?
                .checked_mul(width)
                .ok_or_else(|| anyhow!("offset overflow"))?,
        )
        .ok_or_else(|| anyhow!("offset overflow"))
}

fn read_uleb128(bytes: &[u8], cursor: &mut usize) -> Result<u32> {
    let mut result = 0u32;
    let mut shift = 0;
    for _ in 0..5 {
        let byte = *bytes
            .get(*cursor)
            .ok_or_else(|| anyhow!("uleb128 offset out of bounds"))?;
        *cursor += 1;
        result |= u32::from(byte & 0x7f) << shift;
        if byte & 0x80 == 0 {
            return Ok(result);
        }
        shift += 7;
    }
    bail!("uleb128 is too large")
}

fn read_u16(bytes: &[u8], offset: usize) -> Result<u16> {
    let data = bytes
        .get(offset..offset + 2)
        .ok_or_else(|| anyhow!("u16 offset out of bounds"))?;
    Ok(u16::from_le_bytes([data[0], data[1]]))
}

fn read_u32(bytes: &[u8], offset: usize) -> Result<u32> {
    let data = bytes
        .get(offset..offset + 4)
        .ok_or_else(|| anyhow!("u32 offset out of bounds"))?;
    Ok(u32::from_le_bytes([data[0], data[1], data[2], data[3]]))
}

fn write_u16(bytes: &mut [u8], offset: usize, value: u16) -> Result<()> {
    let data = bytes
        .get_mut(offset..offset + 2)
        .ok_or_else(|| anyhow!("u16 offset out of bounds"))?;
    data.copy_from_slice(&value.to_le_bytes());
    Ok(())
}

fn write_u32(bytes: &mut [u8], offset: usize, value: u32) -> Result<()> {
    let data = bytes
        .get_mut(offset..offset + 4)
        .ok_or_else(|| anyhow!("u32 offset out of bounds"))?;
    data.copy_from_slice(&value.to_le_bytes());
    Ok(())
}

#[cfg(test)]
mod tests {
    use super::{
        HEADER_SIZE, MAP_OFF_OFFSET, MethodRef, PatchLocation, RegionReplacement,
        clear_unmapped_padding, instruction_width_bytes, method_ref_signature,
        patch_invoke_instruction, read_u16, read_u32, region_replacement, replacement_signature,
        sort_map_list_by_offset, write_u32,
    };

    #[test]
    fn packed_dex_rejects_obsolete_bridge_calls_and_accepts_replacements() {
        let dir = tempfile::tempdir().unwrap();
        let source = dir.path().join("Caller.smali");
        let dex = dir.path().join("classes.dex");
        for (target, obsolete) in [
            (
                "FoTokCommentTime;->format(Ljava/lang/String;Lcom/ss/android/ugc/aweme/comment/model/Comment;)Ljava/lang/String;",
                true,
            ),
            (
                "FoTokVersionText;->setIfTikTokVersion(Landroid/widget/TextView;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;",
                true,
            ),
            ("FoTokCommentTime;->format(J)Ljava/lang/String;", false),
            (
                "FoTokVersionText;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V",
                false,
            ),
        ] {
            let args = target.split_once('(').unwrap().1.split_once(')').unwrap().0;
            let caller = format!(
                ".class public Ltest/Caller;\n.super Ljava/lang/Object;\n.method public static test({args})V\n.locals 0\n    invoke-static/range {{p0 .. p1}}, Ldev/fotok/bridge/{target}\n    return-void\n.end method\n"
            );
            std::fs::write(&source, caller).unwrap();
            crate::dex::smali::assemble(&source, &dex).unwrap();
            let result = super::verify_host_register_hooks(&std::fs::read(&dex).unwrap());
            if obsolete {
                assert!(result.unwrap_err().to_string().contains(target));
            } else {
                result.unwrap();
            }
        }
    }

    #[test]
    fn switch_payload_width_uses_entry_count_not_first_key() {
        // packed-switch-payload: ident, size = 2, first_key = 0x00400000, 2 targets.
        let mut packed = vec![0x00, 0x01, 0x02, 0x00];
        packed.extend_from_slice(&0x0040_0000_u32.to_le_bytes());
        packed.extend_from_slice(&[0; 8]);
        assert_eq!(
            instruction_width_bytes(&packed, 0).expect("packed width"),
            16
        );

        // sparse-switch-payload: ident, size = 1, key = 0x7fffffff, 1 target.
        let mut sparse = vec![0x00, 0x02, 0x01, 0x00];
        sparse.extend_from_slice(&0x7fff_ffff_u32.to_le_bytes());
        sparse.extend_from_slice(&[0; 4]);
        assert_eq!(
            instruction_width_bytes(&sparse, 0).expect("sparse width"),
            12
        );
    }

    #[test]
    fn region_replacement_preserves_time_zone_calls() {
        let zone = "Ljava/util/TimeZone;";
        assert!(region_replacement(zone, "getDefault", "()Ljava/util/TimeZone;").is_none());
        assert!(region_replacement(zone, "getID", "()Ljava/lang/String;").is_none());
        assert!(
            region_replacement("Ljava/util/Locale;", "getDefault", "()Ljava/util/Locale;")
                .is_some()
        );
    }

    #[test]
    fn region_replacement_matches_telephony_country_iso() {
        let method = MethodRef {
            class_descriptor: "Landroid/telephony/TelephonyManager;".to_string(),
            name: "getSimCountryIso".to_string(),
            descriptor: "()Ljava/lang/String;".to_string(),
        };

        let replacement =
            region_replacement(&method.class_descriptor, &method.name, &method.descriptor)
                .expect("region replacement");

        assert_eq!(
            method_ref_signature(&method),
            "Landroid/telephony/TelephonyManager;->getSimCountryIso()Ljava/lang/String;"
        );
        assert_eq!(
            replacement_signature(&replacement),
            "Ldev/fotok/bridge/FoTokMock;->getSimCountryIso(Landroid/telephony/TelephonyManager;)Ljava/lang/String;"
        );
    }

    #[test]
    fn region_replacement_matches_generic_store_region() {
        let method = MethodRef {
            class_descriptor: "LX/Fake;".to_string(),
            name: "getStoreRegion".to_string(),
            descriptor: "(I)Ljava/lang/String;".to_string(),
        };

        let replacement =
            region_replacement(&method.class_descriptor, &method.name, &method.descriptor)
                .expect("region replacement");

        assert_eq!(
            replacement_signature(&replacement),
            "Ldev/fotok/bridge/FoTokMock;->getAppRegionStatic()Ljava/lang/String;"
        );
    }

    #[test]
    fn zero_argument_replacement_clears_non_range_invoke_registers() {
        let mut bytes = vec![0x72, 0x10, 0x34, 0x12, 0x01, 0x00];
        let location = zero_argument_patch_location(0x72);

        patch_invoke_instruction(&mut bytes, &location, 0xbeef).expect("patch invoke");

        assert_eq!(bytes, [0x71, 0x00, 0xef, 0xbe, 0x00, 0x00]);
    }

    #[test]
    fn zero_argument_replacement_clears_range_invoke_registers() {
        let mut bytes = vec![0x78, 0x01, 0x34, 0x12, 0xff, 0x00];
        let location = zero_argument_patch_location(0x78);

        patch_invoke_instruction(&mut bytes, &location, 0xbeef).expect("patch invoke");

        assert_eq!(bytes, [0x77, 0x00, 0xef, 0xbe, 0x00, 0x00]);
    }

    #[test]
    fn sort_map_list_orders_items_by_file_offset() {
        let map_off = 0x70;
        let mut bytes = vec![0u8; map_off + 4 + 3 * 12];
        write_u32(&mut bytes, MAP_OFF_OFFSET, map_off as u32).expect("map offset");
        write_u32(&mut bytes, map_off, 3).expect("map size");
        write_map_item(&mut bytes, map_off + 4, 0x0001, 0x3000);
        write_map_item(&mut bytes, map_off + 16, 0x0002, 0x1000);
        write_map_item(&mut bytes, map_off + 28, 0x0003, 0x2000);

        sort_map_list_by_offset(&mut bytes).expect("sort map");

        assert_eq!(read_u16(&bytes, map_off + 4).expect("first type"), 0x0002);
        assert_eq!(
            read_u32(&bytes, map_off + 12).expect("first offset"),
            0x1000
        );
        assert_eq!(read_u16(&bytes, map_off + 16).expect("second type"), 0x0003);
        assert_eq!(
            read_u32(&bytes, map_off + 24).expect("second offset"),
            0x2000
        );
        assert_eq!(read_u16(&bytes, map_off + 28).expect("third type"), 0x0001);
        assert_eq!(
            read_u32(&bytes, map_off + 36).expect("third offset"),
            0x3000
        );
    }

    #[test]
    fn clear_unmapped_padding_zeros_dead_bytes_between_fixed_sections() {
        let map_off = 0xd0;
        let first_section_off = 0x90;
        let second_section_off = 0xa0;
        let string_ids_off = 0x120;
        let mut bytes = vec![0xffu8; string_ids_off + 4];
        bytes[..HEADER_SIZE].fill(0);
        write_u32(&mut bytes, MAP_OFF_OFFSET, map_off as u32).expect("map offset");
        write_u32(&mut bytes, map_off, 5).expect("map size");
        write_map_item(&mut bytes, map_off + 4, 0x0000, 0);
        write_map_item(&mut bytes, map_off + 16, 0x0004, first_section_off as u32);
        write_map_item(&mut bytes, map_off + 28, 0x0006, second_section_off as u32);
        write_map_item(&mut bytes, map_off + 40, 0x1000, map_off as u32);
        write_map_item(&mut bytes, map_off + 52, 0x0001, string_ids_off as u32);

        clear_unmapped_padding(&mut bytes).expect("clear padding");

        assert!(
            bytes[HEADER_SIZE..first_section_off]
                .iter()
                .all(|byte| *byte == 0)
        );
        assert!(
            bytes[first_section_off + 8..second_section_off]
                .iter()
                .all(|byte| *byte == 0)
        );
        assert!(
            bytes[second_section_off + 32..map_off]
                .iter()
                .all(|byte| *byte == 0)
        );
        assert_eq!(read_u32(&bytes, map_off).expect("map size"), 5);
        assert_eq!(read_u16(&bytes, map_off + 40).expect("map type"), 0x1000);
        assert!(
            bytes[map_off + 64..string_ids_off]
                .iter()
                .all(|byte| *byte == 0xff)
        );
    }

    fn write_map_item(bytes: &mut [u8], offset: usize, type_code: u16, item_offset: u32) {
        bytes[offset..offset + 2].copy_from_slice(&type_code.to_le_bytes());
        bytes[offset + 4..offset + 8].copy_from_slice(&1u32.to_le_bytes());
        bytes[offset + 8..offset + 12].copy_from_slice(&item_offset.to_le_bytes());
    }

    fn zero_argument_patch_location(opcode: u8) -> PatchLocation {
        PatchLocation {
            code_offset: 0,
            instruction_offset: 0,
            opcode,
            replacement_idx: Some(0xbeef),
            target: MethodRef {
                class_descriptor: "LX/Fake;".to_string(),
                name: "getStoreRegion".to_string(),
                descriptor: "()Ljava/lang/String;".to_string(),
            },
            replacement: RegionReplacement {
                replacement_name: "getAppRegionStatic",
                replacement_descriptor: "()Ljava/lang/String;",
            },
        }
    }
}
