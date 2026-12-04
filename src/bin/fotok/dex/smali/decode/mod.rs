//! Decode standard Dalvik bytecode without debug directives, as required by the patch pipeline.
mod annotations;
mod instructions;

use anyhow::{Context, Result, bail, ensure};
use std::{
    collections::{BTreeMap, HashSet},
    fmt::Write,
    fs,
    path::{Component, Path},
};

#[derive(Clone, Copy)]
struct Data<'a>(&'a [u8]);

impl<'a> Data<'a> {
    fn slice(self, pos: usize, len: usize) -> Result<&'a [u8]> {
        self.0
            .get(pos..pos.checked_add(len).context("offset overflow")?)
            .context("DEX offset out of bounds")
    }
    fn u16(self, p: usize) -> Result<u16> {
        Ok(u16::from_le_bytes(self.slice(p, 2)?.try_into()?))
    }
    fn u32(self, p: usize) -> Result<u32> {
        Ok(u32::from_le_bytes(self.slice(p, 4)?.try_into()?))
    }
    fn byte(self, p: &mut usize) -> Result<u8> {
        let b = *self.0.get(*p).context("truncated DEX item")?;
        *p += 1;
        Ok(b)
    }
    fn leb(self, p: &mut usize, signed: bool) -> Result<u32> {
        let mut v = 0;
        for i in 0..5 {
            let b = self.byte(p)?;
            v |= u32::from(b & 127) << (7 * i);
            if b & 128 == 0 {
                if signed && b & 64 != 0 && i < 4 {
                    v |= u32::MAX << (7 * i + 7);
                }
                return Ok(v);
            }
        }
        bail!("invalid LEB128")
    }
    fn idx(self, p: &mut usize) -> Result<usize> {
        Ok(self.leb(p, false)? as usize)
    }
    fn table(self, header: usize, width: usize) -> Result<impl Iterator<Item = usize>> {
        let n = self.u32(header)? as usize;
        let start = self.u32(header + 4)? as usize;
        self.slice(start, n.checked_mul(width).context("table size overflow")?)?;
        Ok((0..n).map(move |i| start + i * width))
    }
    fn units(self, offset: usize) -> Result<Vec<u16>> {
        let mut p = offset;
        let len = self.idx(&mut p)?;
        ensure!(len <= self.0.len() - p, "invalid UTF-16 length");
        let mut units = Vec::with_capacity(len);
        while units.len() < len {
            let b = self.byte(&mut p)?;
            let n = match b {
                1..=0x7f => u16::from(b),
                0xc0..=0xef => {
                    let mut n = u16::from(if b < 0xe0 { b & 31 } else { b & 15 });
                    for _ in 0..if b < 0xe0 { 1 } else { 2 } {
                        let c = self.byte(&mut p)?;
                        ensure!(c & 192 == 128, "invalid modified UTF-8");
                        n = (n << 6) | u16::from(c & 63);
                    }
                    n
                }
                _ => bail!("invalid modified UTF-8 lead byte"),
            };
            units.push(n);
        }
        ensure!(self.byte(&mut p)? == 0, "unterminated DEX string");
        Ok(units)
    }
}

fn quoted(units: &[u16], quote: char) -> String {
    let mut out = String::new();
    out.push(quote);
    for &unit in units {
        match unit {
            9 => out.push_str("\\t"),
            10 => out.push_str("\\n"),
            13 => out.push_str("\\r"),
            0x5c => out.push_str("\\\\"),
            u if u == quote as u16 => {
                out.push('\\');
                out.push(quote);
            }
            0x20..=0x7e => out.push(unit as u8 as char),
            _ => write!(out, "\\u{unit:04x}").unwrap(),
        }
    }
    out.push(quote);
    out
}

fn item<T>(v: &[T], i: u32) -> Result<&T> {
    v.get(i as usize).context("invalid DEX reference index")
}

struct Member {
    owner: u16,
    signature: String,
}
struct Dex<'a> {
    data: Data<'a>,
    strings: Vec<Vec<u16>>,
    types: Vec<String>,
    fields: Vec<Member>,
    methods: Vec<Member>,
}

impl<'a> Dex<'a> {
    fn parse(bytes: &'a [u8]) -> Result<Self> {
        let data = Data(bytes);
        ensure!(
            matches!(
                data.slice(0, 8)?,
                b"dex\n035\0" | b"dex\n037\0" | b"dex\n038\0" | b"dex\n039\0"
            ) && data.u32(40)? == 0x12345678,
            "unsupported DEX header"
        );
        ensure!(
            data.u32(32)? as usize == bytes.len(),
            "DEX file size mismatch"
        );
        let mut strings = Vec::new();
        for off in data.table(56, 4)? {
            strings.push(data.units(data.u32(off)? as usize)?);
        }
        let name = |id| -> Result<String> { Ok(String::from_utf16(item(&strings, id)?)?) };
        let mut types = Vec::new();
        for off in data.table(64, 4)? {
            types.push(name(data.u32(off)?)?);
        }
        let mut protos = Vec::new();
        for off in data.table(72, 12)? {
            let mut s = String::from("(");
            for arg in type_list(data, &types, data.u32(off + 8)?)? {
                s.push_str(arg);
            }
            s.push(')');
            s.push_str(item(&types, data.u32(off + 4)?)?);
            protos.push(s);
        }
        let mut fields = Vec::new();
        for off in data.table(80, 8)? {
            fields.push(Member {
                owner: data.u16(off)?,
                signature: format!(
                    "{}:{}",
                    name(data.u32(off + 4)?)?,
                    item(&types, data.u16(off + 2)?.into())?
                ),
            });
        }
        let mut methods = Vec::new();
        for off in data.table(88, 8)? {
            methods.push(Member {
                owner: data.u16(off)?,
                signature: format!(
                    "{}{}",
                    name(data.u32(off + 4)?)?,
                    item(&protos, data.u16(off + 2)?.into())?
                ),
            });
        }
        Ok(Self {
            data,
            strings,
            types,
            fields,
            methods,
        })
    }
    fn member(&self, method: bool, id: u32) -> Result<String> {
        let m = item(if method { &self.methods } else { &self.fields }, id)?;
        Ok(format!(
            "{}->{}",
            item(&self.types, m.owner.into())?,
            m.signature
        ))
    }
    fn class(&self, off: usize) -> Result<(String, String)> {
        let d = self.data;
        let ty = item(&self.types, d.u32(off)?)?;
        let mut s = format!(".class {}{ty}\n", flags(d.u32(off + 4)?, Kind::Class)?);
        let parent = d.u32(off + 8)?;
        if parent != u32::MAX {
            writeln!(s, ".super {}", item(&self.types, parent)?)?;
        }
        let source = d.u32(off + 16)?;
        if source != u32::MAX {
            writeln!(s, ".source {}", quoted(item(&self.strings, source)?, '"'))?;
        }
        for it in type_list(d, &self.types, d.u32(off + 12)?)? {
            writeln!(s, ".implements {it}")?;
        }
        let ann = annotations::Directory::parse(d, d.u32(off + 20)?)?;
        self.write_annotations(&mut s, ann.class, "")?;
        let values = self.static_values(d.u32(off + 28)?)?;
        let mut p = d.u32(off + 24)? as usize;
        if p != 0 {
            let counts = [
                d.idx(&mut p)?,
                d.idx(&mut p)?,
                d.idx(&mut p)?,
                d.idx(&mut p)?,
            ];
            ensure!(values.len() <= counts[0], "too many static initializers");
            for (group, count) in counts.into_iter().enumerate() {
                if count != 0 {
                    writeln!(
                        s,
                        "\n# {}",
                        [
                            "static fields",
                            "instance fields",
                            "direct methods",
                            "virtual methods"
                        ][group]
                    )?;
                }
                let mut id = 0u32;
                for i in 0..count {
                    id = id
                        .checked_add(d.leb(&mut p, false)?)
                        .context("member index overflow")?;
                    let access = d.leb(&mut p, false)?;
                    if group < 2 {
                        let f = item(&self.fields, id)?;
                        writeln!(
                            s,
                            "\n.field {}{}{}",
                            flags(access, Kind::Field)?,
                            f.signature,
                            if group == 0 {
                                values.get(i).map(|v| format!(" = {v}")).unwrap_or_default()
                            } else {
                                String::new()
                            }
                        )?;
                        if let Some(set) = ann.fields.get(&id) {
                            self.write_annotations(&mut s, *set, "    ")?;
                            s.push_str(".end field\n");
                        }
                    } else {
                        let m = item(&self.methods, id)?;
                        writeln!(
                            s,
                            "\n.method {}{}",
                            flags(access, Kind::Method)?,
                            m.signature
                        )?;
                        let code = d.leb(&mut p, false)?;
                        if code != 0 {
                            writeln!(s, "    .registers {}", d.u16(code as usize)?)?;
                        }
                        if let Some(&list) = ann.params.get(&id) {
                            self.write_params(&mut s, list, access, &m.signature)?;
                        }
                        if let Some(set) = ann.methods.get(&id) {
                            self.write_annotations(&mut s, *set, "    ")?;
                        }
                        if code != 0 {
                            self.write_code(&mut s, code as usize)
                                .with_context(|| m.signature.clone())?;
                        }
                        s.push_str(".end method\n");
                    }
                }
            }
        }
        Ok((ty.clone(), s))
    }
}

fn type_list<'a>(d: Data<'_>, types: &'a [String], off: u32) -> Result<Vec<&'a str>> {
    let mut out = Vec::new();
    if off != 0 {
        let p = off as usize;
        let words = d.slice(p + 4, d.u32(p)? as usize * 2)?;
        for w in words.chunks_exact(2) {
            out.push(item(types, u16::from_le_bytes([w[0], w[1]]).into())?.as_str());
        }
    }
    Ok(out)
}

#[derive(Clone, Copy)]
enum Kind {
    Class,
    Field,
    Method,
}
fn flags(mut bits: u32, kind: Kind) -> Result<String> {
    let mut out = String::new();
    for (mask, flag) in [
        (1, "public"),
        (2, "private"),
        (4, "protected"),
        (8, "static"),
        (16, "final"),
        (32, "synchronized"),
        (
            64,
            if matches!(kind, Kind::Field) {
                "volatile"
            } else {
                "bridge"
            },
        ),
        (
            128,
            if matches!(kind, Kind::Field) {
                "transient"
            } else {
                "varargs"
            },
        ),
        (256, "native"),
        (512, "interface"),
        (1024, "abstract"),
        (2048, "strictfp"),
        (4096, "synthetic"),
        (8192, "annotation"),
        (16384, "enum"),
        (65536, "constructor"),
        (131072, "declared-synchronized"),
    ] {
        if bits & mask != 0 {
            out.push_str(flag);
            out.push(' ');
            bits &= !mask;
        }
    }
    ensure!(bits == 0, "unsupported access flags {bits:#x}");
    Ok(out)
}

pub(crate) fn class_sources(bytes: &[u8]) -> Result<BTreeMap<String, String>> {
    let dex = Dex::parse(bytes)?;
    let mut sources = BTreeMap::new();
    for offset in dex.data.table(96, 32)? {
        let (name, source) = dex.class(offset)?;
        ensure!(
            sources.insert(name, source).is_none(),
            "duplicate DEX class"
        );
    }
    Ok(sources)
}

pub(crate) fn disassemble(input: &Path, output: &Path) -> Result<()> {
    let bytes = fs::read(input).with_context(|| format!("read {}", input.display()))?;
    let dex = Dex::parse(&bytes)?;
    let parent = output
        .parent()
        .filter(|v| !v.as_os_str().is_empty())
        .unwrap_or(Path::new("."));
    fs::create_dir_all(parent)?;
    let stage = tempfile::Builder::new()
        .prefix(".fotok-smali-")
        .tempdir_in(parent)?;
    let mut names = HashSet::new();
    for off in dex.data.table(96, 32)? {
        let (ty, text) = dex
            .class(off)
            .with_context(|| format!("class definition at {off:#x}"))?;
        let name = ty
            .strip_prefix('L')
            .and_then(|v| v.strip_suffix(';'))
            .context("invalid class descriptor")?;
        ensure!(
            name.split('/').all(|segment| !segment.is_empty()
                && segment != "."
                && segment != ".."
                && Path::new(segment)
                    .components()
                    .all(|c| matches!(c, Component::Normal(_)))),
            "invalid class path {name}"
        );
        ensure!(names.insert(name.to_owned()), "duplicate class {name}");
        let file = stage.path().join(format!("{name}.smali"));
        fs::create_dir_all(file.parent().unwrap())?;
        fs::write(file, text)?;
    }
    // rename replaces an empty directory on Unix; existing nonempty output stays intact.
    fs::rename(stage.path(), output)
        .with_context(|| format!("publish Smali tree at {}", output.display()))?;
    Ok(())
}
