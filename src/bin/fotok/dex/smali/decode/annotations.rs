use super::super::pool::Proto;
use super::*;

#[derive(Default)]
pub(super) struct Directory {
    pub class: u32,
    pub fields: BTreeMap<u32, u32>,
    pub methods: BTreeMap<u32, u32>,
    pub params: BTreeMap<u32, u32>,
}

impl Directory {
    pub fn parse(d: Data<'_>, pos: u32) -> Result<Self> {
        let mut dir = Self::default();
        if pos == 0 {
            return Ok(dir);
        }
        let p = pos as usize;
        dir.class = d.u32(p)?;
        let mut off = p + 16;
        for (i, map) in [&mut dir.fields, &mut dir.methods, &mut dir.params]
            .into_iter()
            .enumerate()
        {
            let entries = d.slice(off, d.u32(p + 4 + i * 4)? as usize * 8)?;
            for record in entries.chunks_exact(8) {
                let id = u32::from_le_bytes(record[..4].try_into()?);
                ensure!(
                    map.insert(id, u32::from_le_bytes(record[4..].try_into()?))
                        .is_none(),
                    "duplicate annotation directory entry"
                );
            }
            off += entries.len();
        }
        Ok(dir)
    }
}

fn hex(n: i64) -> String {
    if n < 0 {
        format!("-0x{:x}", n.unsigned_abs())
    } else {
        format!("0x{n:x}")
    }
}
fn float(s: String, single: bool) -> String {
    let s = match s.as_str() {
        "inf" => "Infinity".into(),
        "-inf" => "-Infinity".into(),
        _ => s,
    };
    if single {
        format!("{s}f")
    } else {
        format!("{s}d")
    }
}

impl Dex<'_> {
    fn value(&self, p: &mut usize, indent: &str, depth: usize) -> Result<String> {
        ensure!(depth < 64, "annotation nesting exceeds 64");
        let d = self.data;
        let tag = d.byte(p)?;
        let ty = tag & 31;
        let arg = tag >> 5;
        match ty {
            0x1c if arg == 0 => {
                let count = d.idx(p)?;
                if count == 0 {
                    return Ok("{}".into());
                }
                let mut s = String::from("{\n");
                let inner = format!("{indent}    ");
                for i in 0..count {
                    write!(s, "{inner}{}", self.value(p, &inner, depth + 1)?)?;
                    if i + 1 < count {
                        s.push(',');
                    }
                    s.push('\n');
                }
                write!(s, "{indent}}}")?;
                Ok(s)
            }
            0x1d if arg == 0 => {
                let mut s = String::from(".subannotation ");
                self.annotation_body(&mut s, p, indent, depth + 1)?;
                write!(s, "{indent}.end subannotation")?;
                Ok(s)
            }
            0x1e if arg == 0 => Ok("null".into()),
            0x1f if arg < 2 => Ok((arg != 0).to_string()),
            0 | 2..=4 | 6 | 16 | 17 | 0x17..=0x1b => {
                let n = usize::from(arg) + 1;
                let max = match ty {
                    0 => 1,
                    2 | 3 => 2,
                    6 | 17 => 8,
                    _ => 4,
                };
                ensure!(n <= max, "invalid encoded value width");
                let mut b = [0; 8];
                b[..n].copy_from_slice(d.slice(*p, n)?);
                *p += n;
                let unsigned = u64::from_le_bytes(b);
                let shift = 64 - n * 8;
                let signed = ((unsigned << shift) as i64) >> shift;
                Ok(match ty {
                    0 => format!("{}t", hex(signed)),
                    2 => format!("{}s", hex(signed)),
                    3 => quoted(&[unsigned as u16], '\''),
                    4 => hex(signed),
                    6 => format!("{}L", hex(signed)),
                    16 => float(
                        f32::from_bits((unsigned as u32) << (32 - n * 8)).to_string(),
                        true,
                    ),
                    17 => float(f64::from_bits(unsigned << shift).to_string(), false),
                    0x17 => quoted(item(&self.strings, unsigned as u32)?, '"'),
                    0x18 => item(&self.types, unsigned as u32)?.clone(),
                    0x19 => self.member(false, unsigned as u32)?,
                    0x1a => self.member(true, unsigned as u32)?,
                    0x1b => format!(".enum {}", self.member(false, unsigned as u32)?),
                    _ => unreachable!(),
                })
            }
            _ => bail!("unsupported encoded value {tag:#x}"),
        }
    }
    fn annotation_body(
        &self,
        s: &mut String,
        p: &mut usize,
        indent: &str,
        depth: usize,
    ) -> Result<()> {
        writeln!(s, "{}", item(&self.types, self.data.leb(p, false)?)?)?;
        let count = self.data.idx(p)?;
        let inner = format!("{indent}    ");
        for _ in 0..count {
            let name = String::from_utf16(item(&self.strings, self.data.leb(p, false)?)?)?;
            writeln!(s, "{inner}{name} = {}", self.value(p, &inner, depth)?)?;
        }
        Ok(())
    }
    pub(super) fn write_annotations(&self, s: &mut String, set: u32, indent: &str) -> Result<()> {
        if set == 0 {
            return Ok(());
        }
        let off = set as usize;
        let entries = self.data.slice(off + 4, self.data.u32(off)? as usize * 4)?;
        for idx in entries.chunks_exact(4) {
            let mut p = u32::from_le_bytes(idx.try_into()?) as usize;
            let visibility = match self.data.byte(&mut p)? {
                0 => "build",
                1 => "runtime",
                2 => "system",
                _ => bail!("invalid annotation visibility"),
            };
            write!(s, "{indent}.annotation {visibility} ")?;
            self.annotation_body(s, &mut p, indent, 0)?;
            writeln!(s, "{indent}.end annotation")?;
        }
        Ok(())
    }
    pub(super) fn write_params(
        &self,
        s: &mut String,
        list: u32,
        flags: u32,
        signature: &str,
    ) -> Result<()> {
        let off = list as usize;
        let proto = Proto::parse(&signature[signature.find('(').context("invalid signature")?..])?;
        ensure!(
            self.data.u32(off)? as usize == proto.args.len(),
            "parameter annotation count mismatch"
        );
        let mut word = usize::from(flags & 8 == 0);
        for (i, arg) in proto.args.iter().enumerate() {
            let set = self.data.u32(off + 4 + 4 * i)?;
            if set != 0 && self.data.u32(set as usize)? != 0 {
                writeln!(s, "    .param p{word}")?;
                self.write_annotations(s, set, "        ")?;
                writeln!(s, "    .end param")?;
            }
            word += if matches!(arg.as_str(), "J" | "D") {
                2
            } else {
                1
            };
        }
        Ok(())
    }
    pub(super) fn static_values(&self, off: u32) -> Result<Vec<String>> {
        let mut values = Vec::new();
        if off != 0 {
            let mut p = off as usize;
            for _ in 0..self.data.idx(&mut p)? {
                values.push(self.value(&mut p, "", 0)?);
            }
        }
        Ok(values)
    }
}
