use std::collections::{BTreeMap, BTreeSet, HashMap};

use super::code::{Code, assemble, sleb, uleb};
use super::pool::{Field, Method, Pools};
use super::syntax::{Annotation, Class, FieldDef, Value};
use anyhow::{Context, Result, ensure};

const HEADER: usize = 112;

struct Output {
    bytes: Vec<u8>,
    sections: BTreeMap<u16, (u32, u32)>,
}

impl Output {
    fn align(&mut self, n: usize) {
        self.bytes.resize(self.bytes.len().next_multiple_of(n), 0);
    }
    fn offset(&self) -> Result<u32> {
        Ok(u32::try_from(self.bytes.len())?)
    }
    fn item(&mut self, ty: u16, alignment: usize) -> Result<u32> {
        self.align(alignment);
        let off = self.offset()?;
        self.sections.entry(ty).or_insert((0, off)).0 += 1;
        Ok(off)
    }
    fn half(&mut self, v: u16) {
        self.bytes.extend(v.to_le_bytes());
    }
    fn word(&mut self, v: u32) {
        self.bytes.extend(v.to_le_bytes());
    }
    fn put(&mut self, off: usize, v: u32) {
        self.bytes[off..off + 4].copy_from_slice(&v.to_le_bytes());
    }
    fn table(&mut self, ty: u16, count: usize, width: usize, header: usize) -> Result<usize> {
        if count == 0 {
            return Ok(0);
        }
        let start = self.offset()?;
        let count32 = u32::try_from(count)?;
        self.sections.insert(ty, (count32, start));
        self.put(header, count32);
        self.put(header + 4, start);
        self.bytes.resize(self.bytes.len() + count * width, 0);
        Ok(start as usize)
    }
}

fn scalar(out: &mut Vec<u8>, tag: u8, bits: u64, signed: bool) {
    let b = bits.to_le_bytes();
    let mut n = 8;
    while n > 1 {
        let sign = if signed && b[n - 2] & 128 != 0 {
            255
        } else {
            0
        };
        if b[n - 1] != sign {
            break;
        }
        n -= 1;
    }
    out.push(tag | ((n - 1) as u8) << 5);
    out.extend_from_slice(&b[..n]);
}

fn encoded_annotation(out: &mut Vec<u8>, a: &Annotation, p: &Pools) -> Result<()> {
    uleb(p.types.id(&a.ty), out);
    let mut elems: Vec<_> = a
        .elements
        .iter()
        .map(|(k, v)| (p.strings.text_id(k), v))
        .collect();
    elems.sort_by_key(|e| e.0);
    ensure!(
        elems.windows(2).all(|w| w[0].0 != w[1].0),
        "duplicate annotation element"
    );
    uleb(elems.len() as u32, out);
    for (id, v) in elems {
        uleb(id, out);
        encoded_value(out, v, p)?;
    }
    Ok(())
}

fn encoded_value(out: &mut Vec<u8>, value: &Value, p: &Pools) -> Result<()> {
    match value {
        Value::Number(tag, bits) => match tag {
            0 | 2 | 4 | 6 => {
                let b = match tag {
                    0 => *bits as i8 as i64,
                    2 => *bits as i16 as i64,
                    4 => *bits as i32 as i64,
                    _ => *bits as i64,
                };
                scalar(out, *tag, b as u64, true);
            }
            16 | 17 => {
                let width = if *tag == 16 { 4 } else { 8 };
                let b = bits.to_le_bytes();
                let start = b[..width].iter().position(|&x| x != 0).unwrap_or(width - 1);
                out.push(*tag | ((width - start - 1) as u8) << 5);
                out.extend_from_slice(&b[start..width]);
            }
            _ => scalar(out, *tag, *bits, false),
        },
        Value::Null => out.push(0x1e),
        Value::Bool(b) => out.push(0x1f | (u8::from(*b) << 5)),
        Value::String(s) => scalar(out, 0x17, p.strings.id(s).into(), false),
        Value::Type(s) => scalar(out, 0x18, p.types.id(s).into(), false),
        Value::Field(f, is_enum) => scalar(
            out,
            if *is_enum { 0x1b } else { 0x19 },
            p.fields.id(f).into(),
            false,
        ),
        Value::Method(m) => scalar(out, 0x1a, p.methods.id(m).into(), false),
        Value::Array(values) => {
            out.push(0x1c);
            uleb(values.len() as u32, out);
            for v in values {
                encoded_value(out, v, p)?;
            }
        }
        Value::Annotation(a) => {
            out.push(0x1d);
            encoded_annotation(out, a, p)?;
        }
    }
    Ok(())
}

fn default_value(ty: &str) -> Value {
    match ty {
        "Z" => Value::Bool(false),
        "B" => Value::Number(0, 0),
        "S" => Value::Number(2, 0),
        "C" => Value::Number(3, 0),
        "I" => Value::Number(4, 0),
        "J" => Value::Number(6, 0),
        "F" => Value::Number(16, 0),
        "D" => Value::Number(17, 0),
        _ => Value::Null,
    }
}

// Each map item describes one contiguous section. Intern annotation items before sets,
// then parameter set lists, then per-class directories.
fn annotations(out: &mut Output, classes: &[Class], p: &Pools) -> Result<Vec<u32>> {
    fn key(list: &[Annotation], p: &Pools) -> Result<Vec<Vec<u8>>> {
        let mut list = list.iter().collect::<Vec<_>>();
        list.sort_by_key(|a| p.types.id(&a.ty));
        ensure!(
            list.windows(2).all(|w| w[0].ty != w[1].ty),
            "duplicate annotation type"
        );
        list.into_iter()
            .map(|a| {
                let mut b = vec![a.visibility];
                encoded_annotation(&mut b, a, p)?;
                Ok(b)
            })
            .collect()
    }
    let mut sets = BTreeSet::new();
    for c in classes {
        for list in std::iter::once(&c.annotations)
            .chain(c.fields.iter().map(|f| &f.annotations))
            .chain(c.methods.iter().map(|m| &m.annotations))
            .chain(c.methods.iter().flat_map(|m| m.params.iter().map(|p| &p.1)))
        {
            if !list.is_empty() {
                sets.insert(key(list, p)?);
            }
        }
    }
    let mut items = BTreeMap::new();
    for b in sets.iter().flatten() {
        if !items.contains_key(b) {
            items.insert(b.clone(), out.item(0x2004, 1)?);
            out.bytes.extend_from_slice(b);
        }
    }
    let mut offsets = BTreeMap::new();
    offsets.insert(Vec::new(), 0);
    for set in sets {
        let off = out.item(0x1003, 4)?;
        out.word(set.len() as u32);
        for b in &set {
            out.word(items[b]);
        }
        offsets.insert(set, off);
    }
    let mut params = HashMap::new();
    for m in classes.iter().flat_map(|c| &c.methods) {
        if !m.params.iter().any(|v| !v.1.is_empty()) {
            continue;
        }
        params.insert(p.methods.id(&m.id), out.item(0x1002, 4)?);
        out.word(m.params.len() as u32);
        for (_, a) in &m.params {
            out.word(offsets[&key(a, p)?]);
        }
    }
    let mut result = Vec::new();
    for c in classes {
        let class = offsets[&key(&c.annotations, p)?];
        let mut fields = Vec::new();
        let mut methods = Vec::new();
        let mut arguments = Vec::new();
        for f in &c.fields {
            if !f.annotations.is_empty() {
                fields.push((p.fields.id(&f.id), offsets[&key(&f.annotations, p)?]));
            }
        }
        for m in &c.methods {
            let id = p.methods.id(&m.id);
            if !m.annotations.is_empty() {
                methods.push((id, offsets[&key(&m.annotations, p)?]));
            }
            if let Some(off) = params.get(&id) {
                arguments.push((id, *off));
            }
        }
        if class == 0 && fields.is_empty() && methods.is_empty() && arguments.is_empty() {
            result.push(0);
            continue;
        }
        result.push(out.item(0x2006, 4)?);
        out.word(class);
        for list in [&fields, &methods, &arguments] {
            out.word(list.len() as u32);
        }
        for list in [&mut fields, &mut methods, &mut arguments] {
            list.sort_unstable();
            for &(idx, off) in list.iter() {
                out.word(idx);
                out.word(off);
            }
        }
    }
    Ok(result)
}

fn handlers(out: &mut Output, code: &Code) -> Result<u16> {
    if code.catches.is_empty() {
        return Ok(0);
    }
    if code.units.len() % 2 == 1 {
        out.half(0);
    }
    let mut boundaries = BTreeSet::new();
    for c in &code.catches {
        ensure!(
            c.end as usize <= code.units.len() && (c.handler as usize) < code.units.len(),
            "invalid catch location"
        );
        boundaries.extend([c.start, c.end]);
    }
    let boundaries: Vec<_> = boundaries.into_iter().collect();
    let mut ranges = Vec::<(u32, u32, Vec<(Option<u32>, u32)>)>::new();
    for window in boundaries.windows(2) {
        let (start, end) = (window[0], window[1]);
        let mut list = Vec::new();
        for c in &code.catches {
            if c.start <= start && c.end >= end && !list.iter().any(|(ty, _)| *ty == c.ty) {
                list.push((c.ty, c.handler));
            }
        }
        list.sort_by_key(|(ty, _)| ty.is_none());
        if list.is_empty() {
            continue;
        }
        if let Some(prev) = ranges.last_mut()
            && prev.1 == start
            && prev.2 == list
            && end - prev.0 <= u16::MAX as u32
        {
            prev.1 = end;
        } else {
            ranges.push((start, end, list));
        }
    }
    let lists: BTreeSet<_> = ranges.iter().map(|r| &r.2).collect();
    let mut blob = Vec::new();
    uleb(lists.len() as u32, &mut blob);
    let mut offsets = BTreeMap::new();
    for list in lists {
        offsets.insert(list, u16::try_from(blob.len())?);
        let all = list.last().is_some_and(|c| c.0.is_none());
        let count = i32::try_from(list.len() - usize::from(all))?;
        sleb(if all { -count } else { count }, &mut blob);
        for &(ty, addr) in list {
            if let Some(ty) = ty {
                uleb(ty, &mut blob);
            }
            uleb(addr, &mut blob);
        }
    }
    for (start, end, list) in &ranges {
        out.word(*start);
        out.half(u16::try_from(end - start)?);
        out.half(offsets[list]);
    }
    out.bytes.extend(blob);
    Ok(u16::try_from(ranges.len())?)
}

fn ordered_classes(mut classes: Vec<Class>, p: &Pools) -> Result<Vec<Class>> {
    classes.sort_by_key(|c| p.types.id(&c.ty));
    let names: BTreeSet<_> = classes.iter().map(|c| c.ty.clone()).collect();
    ensure!(names.len() == classes.len(), "duplicate class definition");
    let mut written = BTreeSet::new();
    let mut result = Vec::new();
    while !classes.is_empty() {
        let count = classes.len();
        let mut remain = Vec::new();
        for c in classes {
            if c.parent
                .iter()
                .chain(&c.interfaces)
                .all(|ty| !names.contains(ty) || written.contains(ty))
            {
                written.insert(c.ty.clone());
                result.push(c);
            } else {
                remain.push(c);
            }
        }
        ensure!(remain.len() != count, "cyclic inheritance");
        classes = remain;
    }
    Ok(result)
}

pub(super) fn write(classes: Vec<Class>, p: Pools) -> Result<Vec<u8>> {
    let classes = ordered_classes(classes, &p)?;
    let mut out = Output {
        bytes: vec![0; HEADER],
        sections: BTreeMap::from([(0, (1, 0))]),
    };
    out.bytes[..8].copy_from_slice(b"dex\n035\0");
    out.put(36, HEADER as u32);
    out.put(40, 0x12345678);
    let sbase = out.table(1, p.strings.items.len(), 4, 56)?;
    let tbase = out.table(2, p.types.items.len(), 4, 64)?;
    let pbase = out.table(3, p.protos.items.len(), 12, 72)?;
    let fbase = out.table(4, p.fields.items.len(), 8, 80)?;
    let mbase = out.table(5, p.methods.items.len(), 8, 88)?;
    let cbase = out.table(6, classes.len(), 32, 96)?;
    let data = out.offset()?;
    out.put(108, data);
    for (i, s) in p.strings.items.iter().enumerate() {
        let off = out.item(0x2002, 1)?;
        out.put(sbase + 4 * i, off);
        uleb(u32::try_from(s.len())?, &mut out.bytes);
        for &u in s {
            match u {
                1..=127 => out.bytes.push(u as u8),
                0..=0x7ff => out
                    .bytes
                    .extend([0xc0 | (u >> 6) as u8, 0x80 | (u as u8 & 63)]),
                _ => out.bytes.extend([
                    0xe0 | (u >> 12) as u8,
                    0x80 | ((u >> 6) as u8 & 63),
                    0x80 | (u as u8 & 63),
                ]),
            }
        }
        out.bytes.push(0);
    }
    for (i, t) in p.types.items.iter().enumerate() {
        out.put(tbase + i * 4, p.strings.text_id(t));
    }
    let mut type_lists = BTreeMap::new();
    type_lists.insert(Vec::<String>::new(), 0);
    for list in p
        .protos
        .items
        .iter()
        .map(|pr| &pr.args)
        .chain(classes.iter().map(|c| &c.interfaces))
    {
        if !type_lists.contains_key(list) {
            let off = out.item(0x1001, 4)?;
            out.word(list.len() as u32);
            for t in list {
                out.half(u16::try_from(p.types.id(t))?);
            }
            type_lists.insert(list.clone(), off);
        }
    }
    for (i, proto) in p.protos.items.iter().enumerate() {
        let off = pbase + 12 * i;
        out.put(off, p.strings.text_id(&proto.shorty()));
        out.put(off + 4, p.types.id(&proto.result));
        out.put(off + 8, type_lists[&proto.args]);
    }
    for (i, Field(owner, name, ty)) in p.fields.items.iter().enumerate() {
        let off = fbase + 8 * i;
        out.put(off, p.types.id(owner) | (p.types.id(ty) << 16));
        out.put(off + 4, p.strings.text_id(name));
    }
    for (i, Method(owner, name, proto)) in p.methods.items.iter().enumerate() {
        let off = mbase + 8 * i;
        out.put(off, p.types.id(owner) | (p.protos.id(proto) << 16));
        out.put(off + 4, p.strings.text_id(name));
    }
    let ann = annotations(&mut out, &classes, &p)?;
    let mut debug = HashMap::new();
    let mut codes = Vec::new();
    for m in classes.iter().flat_map(|c| &c.methods) {
        if m.flags & (0x100 | 0x400) != 0 {
            ensure!(m.body.is_empty(), "abstract/native method has code");
            continue;
        }
        let code = assemble(m, &p).with_context(|| format!("{}->{}", m.id.0, m.id.1))?;
        ensure!(!code.units.is_empty(), "empty method {}", m.id.1);
        let id = p.methods.id(&m.id);
        if !code.debug.is_empty() {
            debug.insert(id, out.item(0x2003, 1)?);
            out.bytes.extend_from_slice(&code.debug);
        }
        codes.push((m, code));
    }
    let mut offsets = HashMap::new();
    for (m, code) in codes {
        let id = p.methods.id(&m.id);
        let off = out.item(0x2001, 4)?;
        ensure!(
            offsets.insert(id, off).is_none(),
            "duplicate method {}",
            m.id.1
        );
        out.half(m.registers);
        out.half(m.ins);
        out.half(code.outs);
        out.half(0);
        out.word(*debug.get(&id).unwrap_or(&0));
        out.word(u32::try_from(code.units.len())?);
        for &u in &code.units {
            out.half(u);
        }
        let tries = handlers(&mut out, &code)?;
        out.bytes[off as usize + 6..off as usize + 8].copy_from_slice(&tries.to_le_bytes());
    }
    for (i, c) in classes.iter().enumerate() {
        let def = cbase + 32 * i;
        out.put(def, p.types.id(&c.ty));
        out.put(def + 4, c.flags);
        out.put(
            def + 8,
            c.parent.as_ref().map_or(u32::MAX, |s| p.types.id(s)),
        );
        out.put(def + 12, type_lists[&c.interfaces]);
        out.put(
            def + 16,
            c.source.as_ref().map_or(u32::MAX, |s| p.strings.id(s)),
        );
        out.put(def + 20, ann[i]);
        if c.methods.is_empty() && c.fields.is_empty() {
            continue;
        }
        let off = out.item(0x2000, 1)?;
        out.put(def + 24, off);
        let mut groups: [Vec<(u32, u32)>; 2] = Default::default();
        let mut methods: [Vec<(u32, u32)>; 2] = Default::default();
        for f in &c.fields {
            groups[usize::from(f.flags & 8 == 0)].push((p.fields.id(&f.id), f.flags));
        }
        for m in &c.methods {
            methods[usize::from(m.flags & (2 | 8 | 65536) == 0)]
                .push((p.methods.id(&m.id), m.flags));
        }
        for g in groups.iter().chain(&methods) {
            uleb(g.len() as u32, &mut out.bytes);
        }
        for (i, g) in groups.iter_mut().chain(&mut methods).enumerate() {
            g.sort_unstable();
            let mut prev = 0;
            for (j, &(id, flags)) in g.iter().enumerate() {
                ensure!(j == 0 || prev != id, "duplicate member in {}", c.ty);
                uleb(id - prev, &mut out.bytes);
                uleb(flags, &mut out.bytes);
                if i >= 2 {
                    uleb(*offsets.get(&id).unwrap_or(&0), &mut out.bytes);
                }
                prev = id;
            }
        }
    }
    for (i, c) in classes.iter().enumerate() {
        let mut fields: Vec<&FieldDef> = c.fields.iter().filter(|f| f.flags & 8 != 0).collect();
        fields.sort_by_key(|f| p.fields.id(&f.id));
        let Some(last) = fields.iter().rposition(|f| f.value.is_some()) else {
            continue;
        };
        let off = out.item(0x2005, 1)?;
        out.put(cbase + i * 32 + 28, off);
        uleb((last + 1) as u32, &mut out.bytes);
        for f in &fields[..=last] {
            if let Some(v) = &f.value {
                encoded_value(&mut out.bytes, v, &p)?;
            } else {
                encoded_value(&mut out.bytes, &default_value(&f.id.2), &p)?;
            }
        }
    }
    let map = out.item(0x1000, 4)?;
    out.put(52, map);
    let mut entries: Vec<_> = out.sections.into_iter().collect();
    entries.sort_by_key(|(_, (_, off))| *off);
    out.bytes.extend((entries.len() as u32).to_le_bytes());
    for (ty, (count, off)) in entries {
        out.bytes.extend(ty.to_le_bytes());
        out.bytes.extend([0, 0]);
        out.bytes.extend(count.to_le_bytes());
        out.bytes.extend(off.to_le_bytes());
    }
    let size = u32::try_from(out.bytes.len())?;
    out.bytes[32..36].copy_from_slice(&size.to_le_bytes());
    out.bytes[104..108].copy_from_slice(&(size - data).to_le_bytes());
    super::super::dex_patcher::refresh_dex_hashes(&mut out.bytes)?;
    Ok(out.bytes)
}
