//! Collect type references at corresponding positions inside matching DEX methods.

use super::*;
use std::collections::{BTreeMap, BTreeSet, HashSet};
use std::io::{Cursor, Read, Seek};
use zip::ZipArchive;

mod rss;
mod settings;
mod verified;
use settings::{Role, Settings};

type Key = [u8; 20];

#[derive(Default)]
pub(crate) struct Dependencies {
    names: BTreeSet<String>,
    interfaces: HashSet<String>,
    roles: BTreeMap<String, Role>,
}

impl Dependencies {
    pub(crate) fn include_profile(&mut self, path: &Path, to_version: Option<&str>) -> Result<()> {
        let mut classes = crate::class_profile::migration_classes(path)?;
        // 48.4.2 has one photo-comment host. Direct smali references are still required.
        if to_version == Some("48.4.2") {
            classes.photo_comment_like_v2 = None;
        }
        let current_name =
            |name: String| classes.template_classes.get(&name).cloned().unwrap_or(name);
        self.names = std::mem::take(&mut self.names)
            .into_iter()
            .map(current_name)
            .collect();
        self.interfaces = std::mem::take(&mut self.interfaces)
            .into_iter()
            .map(current_name)
            .collect();
        let mut roles = BTreeMap::new();
        for (name, role) in std::mem::take(&mut self.roles) {
            let name = current_name(name);
            if roles
                .insert(name.clone(), role)
                .is_some_and(|prior| prior != role)
            {
                bail!("class profile assigns different settings roles to {name}");
            }
        }
        self.roles = roles;
        self.names.extend(classes.descriptors().map(str::to_owned));
        Ok(())
    }
}

pub(crate) fn dependencies(root: &Path) -> Result<Dependencies> {
    let tokens = regex::Regex::new(
        r##""(?:\\.|[^"\\])*"|'(?:\\.|[^'\\])*'|#[^\n]*|L(?:X/|com/ss/android/ugc/aweme/|com/bytedance/)[\w$/-]+;"##,
    )?;
    let mut pending = vec![root.to_owned()];
    let mut wanted = Dependencies::default();
    while let Some(dir) = pending.pop() {
        for entry in fs::read_dir(&dir).with_context(|| format!("read {}", dir.display()))? {
            let entry = entry?;
            if entry.file_type()?.is_dir() {
                pending.push(entry.path());
            } else if entry.path().extension().is_some_and(|ext| ext == "smali") {
                let source = fs::read_to_string(entry.path())?;
                for (role, descriptor) in settings::template_roles(&source) {
                    if wanted
                        .roles
                        .insert(descriptor.clone(), role)
                        .is_some_and(|prior| prior != role)
                    {
                        bail!("FoTok assigns different settings roles to {descriptor}");
                    }
                }
                for line in source.lines() {
                    for name in tokens
                        .find_iter(line)
                        .map(|m| m.as_str())
                        .filter(|s| s.starts_with('L'))
                    {
                        wanted.names.insert(name.to_owned());
                        if line.split_whitespace().next() == Some(".implements") {
                            wanted.interfaces.insert(name.to_owned());
                        }
                    }
                }
            }
        }
    }
    if wanted.names.is_empty() {
        bail!("no direct TikTok class references in {}", root.display());
    }
    Ok(wanted)
}

#[derive(Default)]
struct Source {
    keys: HashSet<Key>,
    sites: HashMap<Key, Vec<(usize, String)>>,
}

impl Source {
    fn record(&mut self, key: Key, refs: &[&str], wanted: &BTreeSet<String>) {
        if !self.keys.insert(key) {
            self.sites.remove(&key);
            return;
        }
        let sites: Vec<_> = refs
            .iter()
            .enumerate()
            .filter(|(_, s)| wanted.contains(**s))
            .map(|(i, s)| (i, (*s).to_owned()))
            .collect();
        if !sites.is_empty() {
            self.sites.insert(key, sites);
        }
    }
}

#[derive(Default)]
struct Target {
    seen: HashSet<Key>,
    matches: HashMap<Key, Vec<String>>,
}

fn normalized(value: &str) -> String {
    let mut result = String::new();
    let mut rest = value;
    while let Some((before, after)) = rest.split_once("LX/") {
        let Some((_, tail)) = after.split_once(';') else {
            break;
        };
        result.push_str(before);
        result.push_str("LX/?;");
        rest = tail;
    }
    result.push_str(rest);
    result
}

fn add_text(hash: &mut Sha1, value: &str) {
    hash.update((value.len() as u64).to_le_bytes());
    hash.update(value.as_bytes());
}

fn types_in<'a>(signature: &'a str, refs: &mut Vec<&'a str>) {
    let mut rest = signature;
    while let Some(start) = rest.find('L') {
        rest = &rest[start..];
        let Some(end) = rest.find(';') else { break };
        refs.push(&rest[..=end]);
        rest = &rest[end + 1..];
    }
}

fn checked_item<T>(items: &[T], index: usize) -> Result<&T> {
    items.get(index).context("DEX index outside table")
}

struct Tables {
    strings: Vec<String>,
    types: Vec<String>,
    methods: Vec<MethodRef>,
    fields: Vec<(usize, usize, usize)>,
}

impl Tables {
    fn read(bytes: &[u8], header: &DexHeader) -> Result<Self> {
        let strings = read_strings(bytes, header)?;
        let types = read_type_descriptors(bytes, header, &strings)?;
        let protos = read_proto_descriptors(bytes, header, &types)?;
        let methods = read_methods(bytes, header, &strings, &types, &protos)?;
        let mut fields = Vec::new();
        let base = read_u32(bytes, 0x54)?;
        for i in 0..read_u32(bytes, 0x50)? {
            let off = checked_offset(base, i, 8)?;
            fields.push((
                read_u16(bytes, off)? as usize,
                read_u16(bytes, off + 2)? as usize,
                read_u32(bytes, off + 4)? as usize,
            ));
        }
        Ok(Self {
            strings,
            types,
            methods,
            fields,
        })
    }
}

fn method_sites(
    bytes: &[u8],
    offset: usize,
    tables: &Tables,
    method: &MethodRef,
    flags: u32,
    emit: &mut impl FnMut(Key, &[&str]),
    settings: &mut Settings,
) -> Result<bool> {
    let mut refs = vec![method.class_descriptor.as_str()];
    types_in(&method.descriptor, &mut refs);
    let proto = normalized(&method.descriptor);
    if !method.class_descriptor.starts_with("LX/") && !method.name.starts_with('<') {
        let mut hash = Sha1::new();
        hash.update(b"declaration");
        add_text(&mut hash, &method.class_descriptor);
        add_text(&mut hash, &method.name);
        add_text(&mut hash, &proto);
        emit(hash.finalize().into(), &refs);
    }
    if offset == 0 {
        return Ok(false);
    }
    let units = read_u32(bytes, offset + 12)? as usize;
    let code = bytes
        .get(offset + 16..offset + 16 + units * 2)
        .context("truncated DEX method")?;
    let mut hash = Sha1::new();
    hash.update(b"body");
    add_text(&mut hash, &proto);
    hash.update((flags & 0x8).to_le_bytes());
    let mut pc = 0;
    let is_factory = method.class_descriptor == settings::FACTORY
        && method.name == "defaultState"
        && method.descriptor.starts_with("()L");
    let mut allocated = BTreeSet::new();
    let mut state_marker = false;
    while pc < code.len() {
        let op = code[pc];
        let width = match op {
            0xfa | 0xfb => 8,
            0xfc | 0xfd => 6,
            0xfe | 0xff => 4,
            _ => instruction_width_bytes(code, pc)?,
        };
        let ins = code
            .get(pc..pc + width)
            .context("truncated DEX instruction")?;
        pc += width;
        // DEX 038+ polymorphic and call-site references carry extra pool indices.
        // Skip the body until all of their operands can be normalized together.
        if op >= 0xe3 {
            return Ok(false);
        }
        match op {
            0x1a | 0x1b => {
                let i = if op == 0x1a {
                    u32::from(read_u16(ins, 2)?)
                } else {
                    read_u32(ins, 2)?
                };
                hash.update([0x1a]);
                let value = checked_item(&tables.strings, i as usize)?;
                state_marker |= method.name == "toString"
                    && method.descriptor == "()Ljava/lang/String;"
                    && value == settings::MARKER;
                add_text(&mut hash, value);
            }
            0x1c | 0x1f | 0x20 | 0x22..=0x25 | 0x52..=0x72 | 0x74..=0x78 => {
                let i = read_u16(ins, 2)? as usize;
                hash.update([op]);
                if op <= 0x25 {
                    let typ = checked_item(&tables.types, i)?;
                    if is_factory && op == 0x22 {
                        allocated.insert(typ.clone());
                    }
                    types_in(typ, &mut refs);
                    add_text(&mut hash, &normalized(typ));
                } else {
                    let (owner, name, signature) = if op <= 0x6d {
                        let &(owner, typ, name) = checked_item(&tables.fields, i)?;
                        (
                            checked_item(&tables.types, owner)?,
                            checked_item(&tables.strings, name)?,
                            checked_item(&tables.types, typ)?,
                        )
                    } else {
                        let call = checked_item(&tables.methods, i)?;
                        (&call.class_descriptor, &call.name, &call.descriptor)
                    };
                    refs.push(owner);
                    types_in(signature, &mut refs);
                    add_text(&mut hash, &normalized(owner));
                    if !owner.starts_with("LX/") || name.starts_with('<') {
                        add_text(&mut hash, name);
                    }
                    add_text(&mut hash, &normalized(signature));
                }
            }
            // Register allocation and branch distances can change when R8 lays
            // out a method again. Retain constants and switch/array payloads.
            0x28..=0x2a => hash.update([0x28]),
            0x32..=0x3d => hash.update([op]),
            0x01..=0x09 => hash.update([1 + 3 * ((op - 1) / 3)]),
            _ => hash.update(ins),
        }
    }
    emit(hash.finalize().into(), &refs);
    if is_factory {
        settings
            .factories
            .push((method.descriptor[2..].to_owned(), allocated));
    }
    Ok(state_marker)
}

fn dex(
    bytes: &[u8],
    definitions: &mut HashMap<String, Option<u32>>,
    member_index: &mut MemberIndex,
    settings: &mut Settings,
    emit: &mut impl FnMut(Key, &[&str]),
) -> Result<()> {
    let header = DexHeader::read(bytes)?;
    let tables = Tables::read(bytes, &header)?;
    for i in 0..header.class_defs_size {
        let off = checked_offset(header.class_defs_off, i, 32)?;
        let class = checked_item(&tables.types, read_u32(bytes, off)? as usize)?;
        let kind = read_u32(bytes, off + 4)? & 0x6200;
        let parent_idx = read_u32(bytes, off + 8)?;
        let parent = if parent_idx == u32::MAX {
            None
        } else {
            Some(checked_item(&tables.types, parent_idx as usize)?.as_str())
        };
        let list = read_u32(bytes, off + 12)? as usize;
        let mut interfaces = Vec::new();
        if list != 0 {
            for i in 0..read_u32(bytes, list)? as usize {
                interfaces.push(
                    checked_item(&tables.types, read_u16(bytes, list + 4 + 2 * i)? as usize)?
                        .as_str(),
                );
            }
        }
        definitions
            .entry(class.clone())
            .and_modify(|v| *v = None)
            .or_insert(Some(kind));
        let mut cursor = read_u32(bytes, off + 24)? as usize;
        if cursor == 0 {
            continue;
        }
        let sf = read_uleb128(bytes, &mut cursor)?;
        let inf = read_uleb128(bytes, &mut cursor)?;
        let dm = read_uleb128(bytes, &mut cursor)?;
        let vm = read_uleb128(bytes, &mut cursor)?;
        let mut members = BTreeMap::<String, Vec<&str>>::new();
        let mut state_marker = false;
        let mut icon_types = BTreeMap::new();
        for count in [sf, inf] {
            let mut field = 0usize;
            for _ in 0..count {
                field += read_uleb128(bytes, &mut cursor)? as usize;
                let flags = read_uleb128(bytes, &mut cursor)?;
                let &(_, tn, n) = checked_item(&tables.fields, field)?;
                let typ = checked_item(&tables.types, tn)?;
                let name = checked_item(&tables.strings, n)?;
                members
                    .entry(format!("f {flags} {name} {}", normalized(typ)))
                    .or_default()
                    .push(typ);
                if !class.starts_with("LX/") {
                    let mut hash = Sha1::new();
                    hash.update(b"field");
                    add_text(&mut hash, class);
                    add_text(&mut hash, name);
                    add_text(&mut hash, &normalized(typ));
                    let mut refs = vec![class.as_str()];
                    types_in(typ, &mut refs);
                    emit(hash.finalize().into(), &refs);
                }
            }
        }
        for count in [dm, vm] {
            let mut method = 0usize;
            for _ in 0..count {
                method += read_uleb128(bytes, &mut cursor)? as usize;
                let flags = read_uleb128(bytes, &mut cursor)?;
                let code = read_uleb128(bytes, &mut cursor)? as usize;
                let entry = checked_item(&tables.methods, method)?;
                if entry.name == "<init>"
                    && let Some(index) = &mut member_index.constructors
                {
                    index.record(class, &entry.descriptor);
                }
                if class == rss::BUILTIN {
                    member_index
                        .rss
                        .record_getter(bytes, code, &entry.descriptor, &tables)?;
                }
                members
                    .entry(format!(
                        "m {flags} {} {}",
                        entry.name,
                        normalized(&entry.descriptor)
                    ))
                    .or_default()
                    .push(&entry.descriptor);
                state_marker |= method_sites(bytes, code, &tables, entry, flags, emit, settings)?;
                if matches!(entry.name.as_str(), "LIZLLL" | "LJ")
                    && let Some(typ) = entry.descriptor.strip_prefix("()")
                    && typ.starts_with('L')
                {
                    icon_types.insert(entry.name.as_str(), typ);
                }
            }
        }
        // The order of obfuscated interfaces may change when DEX type IDs are sorted.
        // Use interface positions only when the class declares a single interface.
        let mut abi = Sha1::new();
        abi.update(b"class-abi");
        abi.update(kind.to_le_bytes());
        add_text(&mut abi, &normalized(parent.unwrap_or("")));
        let mut iface_shapes: Vec<_> = interfaces.iter().map(|s| normalized(s)).collect();
        iface_shapes.sort_unstable();
        for shape in &iface_shapes {
            add_text(&mut abi, shape);
        }
        if class == rss::PROTOCOL {
            for signatures in members.values() {
                for signature in signatures {
                    if let Some(ret) = signature.strip_prefix("()LX/") {
                        member_index.rss.returns.insert(format!("LX/{ret}"));
                    }
                }
            }
        }
        if class.starts_with("LX/") {
            let mut signatures = Vec::new();
            for (key, values) in &members {
                let mut parts = key.splitn(4, ' ');
                let (kind, flags) = (parts.next().unwrap(), parts.next().unwrap());
                for value in values {
                    signatures.push(format!("{kind} {flags} {}", normalized(value)));
                }
            }
            signatures.sort_unstable();
            let mut signature = Sha1::new();
            signature.update(kind.to_le_bytes());
            for part in &signatures {
                add_text(&mut signature, part);
            }
            let bases = parent
                .into_iter()
                .chain(interfaces.iter().copied())
                .filter(|name| name.starts_with("LX/"))
                .map(str::to_owned)
                .collect();
            member_index.rss.classes.insert(
                class.clone(),
                rss::Contract {
                    signature: signature.finalize().into(),
                    bases,
                },
            );
        }
        if member_index.owners.contains(class) {
            member_index.entries.insert(
                class.clone(),
                members
                    .iter()
                    .map(|(key, group)| {
                        (key.clone(), group.iter().map(|s| s.to_string()).collect())
                    })
                    .collect(),
            );
        }
        let mut refs = vec![class.as_str()];
        if state_marker {
            let icon = icon_types
                .get("LJ")
                .filter(|s| Some(*s) == icon_types.get("LIZLLL"))
                .map(|s| s.to_string());
            settings.states.push((
                class.clone(),
                interfaces.iter().map(|s| s.to_string()).collect(),
                icon,
            ));
        }
        refs.extend(parent);
        if interfaces.len() == 1 {
            refs.push(interfaces[0]);
        }
        for (shape, signatures) in members {
            add_text(&mut abi, &shape);
            abi.update((signatures.len() as u64).to_le_bytes());
            if let [signature] = signatures.as_slice() {
                types_in(signature, &mut refs);
            }
        }
        emit(abi.finalize().into(), &refs);
        if !class.starts_with("LX/") {
            let mut named = Sha1::new();
            named.update(b"named-class");
            add_text(&mut named, class);
            named.update(kind.to_le_bytes());
            add_text(&mut named, &normalized(parent.unwrap_or("")));
            emit(named.finalize().into(), &[class]);
        }
    }
    Ok(())
}

fn walk<R: Read + Seek>(
    reader: R,
    visit: &mut impl FnMut(&[u8]) -> Result<()>,
    depth: u8,
) -> Result<usize> {
    let mut zip = ZipArchive::new(reader)?;
    let mut count = 0;
    for i in 0..zip.len() {
        let mut file = zip.by_index(i)?;
        let name = file.name().to_owned();
        let dex_name = super::super::dex_planner::is_classes_dex_entry(&name);
        let nested = (depth == 0 && name.ends_with(".apk"))
            || (depth < 2
                && name.starts_with("lib/")
                && name.contains("/libdex_")
                && name.ends_with(".so"));
        if !dex_name && !nested {
            continue;
        }
        let mut data = Vec::new();
        file.read_to_end(&mut data)?;
        if dex_name || data.starts_with(DEX_MAGIC_PREFIX) {
            visit(&data).with_context(|| format!("scan {name}"))?;
            count += 1;
        } else {
            count += walk(Cursor::new(data), visit, depth + 1)
                .with_context(|| format!("scan {name}"))?;
        }
    }
    Ok(count)
}

type Definitions = HashMap<String, Option<u32>>;

#[derive(Default)]
struct MemberIndex {
    constructors: Option<verified::Constructors>,
    owners: HashSet<String>,
    entries: HashMap<String, BTreeMap<String, Vec<String>>>,
    rss: rss::Contracts,
}

fn scan(
    path: &Path,
    members: &mut MemberIndex,
    mut emit: impl FnMut(Key, &[&str]),
) -> Result<(Definitions, BTreeMap<Role, String>)> {
    let mut definitions = HashMap::new();
    let mut settings = Settings::default();
    if walk(
        fs::File::open(path)?,
        &mut |bytes| dex(bytes, &mut definitions, members, &mut settings, &mut emit),
        0,
    )? == 0
    {
        bail!("no DEX definitions in {}", path.display());
    }
    let roles = settings.roles(&definitions);
    Ok((definitions, roles))
}

#[derive(Serialize)]
pub(crate) struct Finding {
    pub target: Option<String>,
    pub status: &'static str,
    pub witnesses: usize,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub contract_error: Option<&'static str>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub source_role_class: Option<String>,
}

pub(crate) fn compare(
    old: &Path,
    new: &Path,
    wanted: &Dependencies,
    unoc_report: Option<&Path>,
) -> Result<BTreeMap<String, Finding>> {
    let verified = unoc_report.map(verified::Evidence::read).transpose()?;
    let mut source = Source::default();
    let mut old_members = MemberIndex {
        owners: wanted.names.iter().cloned().collect(),
        constructors: verified.as_ref().map(|_| Default::default()),
        ..Default::default()
    };
    let (old_defs, old_roles) = scan(old, &mut old_members, |key, refs| {
        source.record(key, refs, &wanted.names);
    })?;
    drop(source.keys);
    let mut target = Target::default();
    let mut new_members = MemberIndex::default();
    if let Some(evidence) = &verified {
        new_members.constructors = Some(Default::default());
        new_members.owners = evidence.target_owners(&wanted.names);
    }
    let (new_defs, new_roles) = scan(new, &mut new_members, |key, refs| {
        let Some(sites) = source.sites.get(&key) else {
            return;
        };
        if !target.seen.insert(key) {
            target.matches.remove(&key);
            return;
        }
        if let Some(values) = sites
            .iter()
            .map(|(i, _)| refs.get(*i).map(|s| s.to_string()))
            .collect()
        {
            target.matches.insert(key, values);
        }
    })?;
    let mut votes: BTreeMap<&str, BTreeMap<String, usize>> = BTreeMap::new();
    for (key, values) in target.matches {
        let unique: BTreeSet<_> = source.sites[&key]
            .iter()
            .zip(values)
            .map(|((_, old), new)| (old.as_str(), new))
            .collect();
        for (old, new) in unique {
            *votes.entry(old).or_default().entry(new).or_default() += 1;
        }
    }
    let mut result = BTreeMap::new();
    for name in &wanted.names {
        let mut finding = Finding {
            target: None,
            status: "unresolved",
            witnesses: 0,
            contract_error: None,
            source_role_class: None,
        };
        if let Some(Some(kind)) = old_defs.get(name) {
            if wanted.interfaces.contains(name) && kind & 0x200 == 0 {
                finding.contract_error =
                    Some("FoTok implements a type that is not an interface in the source APK");
            }
            if let Some(candidates) = votes.get(name.as_str()) {
                let mut ranked: Vec<_> = candidates
                    .iter()
                    .filter(|(candidate, _)| new_defs.get(*candidate) == Some(&Some(*kind)))
                    .collect();
                ranked.sort_by_key(|(_, n)| std::cmp::Reverse(**n));
                if let Some(&(best, &n)) = ranked.first() {
                    finding.witnesses = n;
                    let next = ranked.get(1).map_or(0, |(_, n)| **n);
                    if n >= 2 && n > 3 * next {
                        finding.target = Some(best.clone());
                        finding.status = "matched";
                    } else {
                        finding.status = "insufficient_evidence";
                    }
                }
            }
        } else {
            finding.status = "missing_or_duplicate_source";
        }
        result.insert(name.clone(), finding);
    }
    for (name, role) in &wanted.roles {
        let (Some(old), Some(new), Some(finding)) = (
            old_roles.get(role),
            new_roles.get(role),
            result.get_mut(name),
        ) else {
            continue;
        };
        if old != name {
            finding.source_role_class = Some(old.clone());
            finding.status = "role_recovered";
            finding.witnesses = 0;
            finding.target = Some(new.clone());
        } else if finding.target.as_ref().is_none_or(|v| v == new) {
            finding.status = "role_matched";
            finding.target = Some(new.clone());
        } else {
            finding.status = "conflicting_role";
            finding.target = None;
        }
    }
    rss::resolve(
        &old_members.rss,
        &new_members.rss,
        &old_defs,
        &new_defs,
        &mut result,
    );
    if let Some(evidence) = &verified {
        evidence.combine(
            &old_members,
            &new_members,
            &old_defs,
            &new_defs,
            &mut result,
        );
    }
    drop(new_members);
    for finding in result.values_mut() {
        if finding.contract_error.is_some() && finding.status != "role_recovered" {
            finding.target = None;
            finding.status = "incompatible_source";
        }
    }
    if result.values().any(|finding| finding.target.is_none()) {
        let mut target_members = MemberIndex {
            owners: result.values().filter_map(|f| f.target.clone()).collect(),
            ..Default::default()
        };
        scan(new, &mut target_members, |_, _| {})?;
        propagate_members(
            &old_members,
            &target_members,
            &old_defs,
            &new_defs,
            &mut result,
        );
        if let Some(evidence) = &verified {
            evidence.link_returns(
                &old_members,
                &target_members,
                &old_defs,
                &new_defs,
                &mut result,
            );
        }
    }
    let mut sources = HashMap::<String, BTreeSet<String>>::new();
    for (source, finding) in &result {
        if let Some(target) = &finding.target {
            sources
                .entry(target.clone())
                .or_default()
                .insert(finding.source_role_class.as_ref().unwrap_or(source).clone());
        }
    }
    for finding in result.values_mut() {
        if finding
            .target
            .as_ref()
            .is_some_and(|c| sources[c].len() > 1)
        {
            finding.target = None;
            finding.status = "conflicting_target";
        }
    }
    Ok(result)
}

// Within a matched owner, try a unique overload shape even if the member was renamed.
// Require every other resolved type in the signature to agree with the first pass.
fn propagate_members(
    old: &MemberIndex,
    new: &MemberIndex,
    old_defs: &Definitions,
    new_defs: &Definitions,
    findings: &mut BTreeMap<String, Finding>,
) {
    let mut proposals: HashMap<String, BTreeSet<String>> = HashMap::new();
    for (owner, members) in &old.entries {
        let Some(target_owner) = findings.get(owner).and_then(|f| f.target.as_ref()) else {
            continue;
        };
        let Some(target_members) = new.entries.get(target_owner) else {
            continue;
        };
        let shape = |key: &str| {
            let mut pieces = key.splitn(4, ' ');
            let kind = pieces.next().unwrap();
            let flags = pieces.next().unwrap();
            pieces.next();
            format!("{kind} {flags} {}", pieces.next().unwrap())
        };
        let group = |entries: &BTreeMap<String, Vec<String>>| {
            let mut groups = BTreeMap::<String, Vec<String>>::new();
            for (key, values) in entries {
                groups
                    .entry(shape(key))
                    .or_default()
                    .extend(values.iter().cloned());
            }
            groups
        };
        let targets = group(target_members);
        for (key, signatures) in group(members) {
            let ([a], Some([b])) = (signatures.as_slice(), targets.get(&key).map(Vec::as_slice))
            else {
                continue;
            };
            let (mut aa, mut bb) = (Vec::new(), Vec::new());
            types_in(a, &mut aa);
            types_in(b, &mut bb);
            if aa.len() != bb.len()
                || !aa.iter().zip(&bb).all(|(&left, &right)| {
                    findings
                        .get(left)
                        .and_then(|f| f.target.as_deref())
                        .is_none_or(|v| v == right)
                })
            {
                continue;
            }
            for (left, right) in aa.into_iter().zip(bb) {
                if findings.get(left).is_some_and(|f| {
                    f.target.is_none()
                        && f.contract_error.is_none()
                        && !matches!(f.status, "conflicting_role" | "conflicting_evidence")
                }) && old_defs.get(left).is_some_and(Option::is_some)
                    && old_defs.get(left) == new_defs.get(right)
                {
                    proposals
                        .entry(left.to_owned())
                        .or_default()
                        .insert(right.to_owned());
                }
            }
        }
    }
    for (source, targets) in proposals {
        if targets.len() == 1 {
            let finding = findings.get_mut(&source).unwrap();
            finding.target = targets.into_iter().next();
            finding.status = "unique_member_shape";
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn repeated_signature_cannot_be_a_witness_even_if_only_one_class_is_requested() {
        let wanted = BTreeSet::from(["LX/A;".to_owned()]);
        let mut source = Source::default();
        source.record([1; 20], &["LX/A;"], &wanted);
        assert_eq!(source.sites.len(), 1);
        source.record([1; 20], &["LX/B;"], &wanted);
        source.record([1; 20], &["LX/A;"], &wanted);
        assert!(source.sites.is_empty());
    }

    #[test]
    fn smali_dependencies_exclude_debug_strings_and_comments() {
        let dir = std::env::temp_dir().join(format!("fotok-class-index-{}", std::process::id()));
        fs::create_dir(&dir).unwrap();
        fs::write(dir.join("Bridge.smali"), ".implements LX/Contract; # LX/Comment;\n.field values:[LX/Value;\nconst-string v0, \"LX/Text;\"\n").unwrap();
        let refs = dependencies(&dir).unwrap();
        fs::remove_dir_all(dir).unwrap();
        assert_eq!(
            refs.names,
            BTreeSet::from(["LX/Contract;".into(), "LX/Value;".into()])
        );
        assert_eq!(refs.interfaces, HashSet::from(["LX/Contract;".into()]));
    }
}
