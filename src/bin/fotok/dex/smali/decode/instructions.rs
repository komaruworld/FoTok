use super::*;
use crate::dex::smali::opcodes::{Form, OPS};
use std::{collections::BTreeSet, sync::LazyLock};

static NAMES: LazyLock<[Option<(&'static str, Form)>; 256]> = LazyLock::new(|| {
    let mut names = [None; 256];
    for (&name, &(op, form)) in OPS.iter() {
        names[op as usize] = Some((name, form));
    }
    names
});

struct Body<'a> {
    data: Data<'a>,
    size: u32,
    registers: u16,
    locals: u16,
    labels: BTreeMap<u32, BTreeSet<&'static str>>,
    switches: BTreeMap<u32, u32>,
    catches: BTreeMap<u32, Vec<String>>,
}

fn hex(n: i64) -> String {
    if n < 0 {
        format!("-0x{:x}", n.unsigned_abs())
    } else {
        format!("0x{n:x}")
    }
}
fn wide(n: i64) -> String {
    format!(
        "{}{}",
        hex(n),
        if i32::try_from(n).is_ok() { "" } else { "L" }
    )
}
fn offset(pc: u32, delta: i32) -> Result<u32> {
    Ok(u32::try_from(i64::from(pc) + i64::from(delta))?)
}
fn label(kind: &str, pc: u32) -> String {
    format!(":{kind}_{pc:x}")
}

impl Body<'_> {
    fn word(&self, pc: u32) -> Result<u16> {
        self.data.u16(pc as usize * 2)
    }
    fn int(&self, pc: u32) -> Result<i32> {
        Ok(self.data.u32(pc as usize * 2)? as i32)
    }
    fn reg(&self, id: u16) -> Result<String> {
        ensure!(id < self.registers, "register v{id} outside method");
        Ok(if id < self.locals {
            format!("v{id}")
        } else {
            format!("p{}", id - self.locals)
        })
    }
    fn payload_len(&self, pc: u32, tag: u16) -> Result<u32> {
        let n = u32::from(self.word(pc + 1)?);
        match tag {
            0x100 => Ok(4 + 2 * n),
            0x200 => Ok(2 + 4 * n),
            0x300 => {
                ensure!(matches!(n, 1 | 2 | 4 | 8), "invalid array width");
                let count = self.int(pc + 2)? as u32;
                Ok(u32::try_from(
                    4 + (u64::from(n) * u64::from(count)).div_ceil(2),
                )?)
            }
            _ => bail!("unknown payload {tag:#x}"),
        }
    }
    fn width(&self, pc: u32) -> Result<u32> {
        let w = self.word(pc)?;
        let op = w as u8;
        if op == 0 && w != 0 {
            return self.payload_len(pc, w);
        }
        Ok(NAMES[usize::from(op)]
            .with_context(|| format!("unsupported opcode {op:#x} at {pc:#x}"))?
            .1
            .size() as u32)
    }
    fn mark(&mut self, pc: u32, kind: &'static str) -> Result<()> {
        ensure!(
            pc < self.size || (pc == self.size && kind == "try_end"),
            "invalid target {pc:#x}"
        );
        self.labels.entry(pc).or_default().insert(kind);
        Ok(())
    }
    fn branches(&mut self) -> Result<()> {
        let mut pc = 0;
        while pc < self.size {
            let w = self.word(pc)?;
            let op = w as u8;
            let target = match op {
                0x28 => Some(("goto", (w >> 8) as i8 as i32)),
                0x29 => Some(("goto", self.word(pc + 1)? as i16 as i32)),
                0x2a => Some(("goto", self.int(pc + 1)?)),
                0x32..=0x3d => Some(("cond", self.word(pc + 1)? as i16 as i32)),
                0x26 | 0x2b | 0x2c => Some((
                    match op {
                        0x26 => "array",
                        0x2b => "pswitch_data",
                        _ => "sswitch_data",
                    },
                    self.int(pc + 1)?,
                )),
                _ => None,
            };
            if let Some((kind, delta)) = target {
                let dst = offset(pc, delta)?;
                self.mark(dst, kind)?;
                if matches!(op, 0x26 | 0x2b | 0x2c) {
                    ensure!(
                        dst % 2 == 0
                            && self.word(dst)?
                                == match op {
                                    0x26 => 0x300,
                                    0x2b => 0x100,
                                    _ => 0x200,
                                },
                        "invalid payload target"
                    );
                }
                if matches!(op, 0x2b | 0x2c) {
                    ensure!(
                        self.switches.insert(dst, pc).is_none(),
                        "shared switch payload"
                    );
                    let n = u32::from(self.word(dst + 1)?);
                    let base = if op == 0x2b { dst + 4 } else { dst + 2 + n * 2 };
                    for i in 0..n {
                        self.mark(
                            offset(pc, self.int(base + 2 * i)?)?,
                            if op == 0x2b { "pswitch" } else { "sswitch" },
                        )?;
                    }
                }
            }
            pc = pc
                .checked_add(self.width(pc)?)
                .context("invalid instruction size")?;
        }
        ensure!(pc == self.size, "truncated instruction stream");
        Ok(())
    }
    fn payload(&self, pc: u32, tag: u16) -> Result<String> {
        let n = u32::from(self.word(pc + 1)?);
        let mut s = String::new();
        if tag == 0x300 {
            let width = n as usize;
            let count = self.int(pc + 2)? as u32;
            writeln!(s, ".array-data {width}")?;
            let bytes = self
                .data
                .slice((pc as usize + 4) * 2, width * count as usize)?;
            for value in bytes.chunks_exact(width) {
                let mut b = [0; 8];
                b[..width].copy_from_slice(value);
                let shift = 64 - width * 8;
                let v = ((u64::from_le_bytes(b) << shift) as i64) >> shift;
                writeln!(
                    s,
                    "        {}{}",
                    hex(v),
                    match width {
                        1 => "t",
                        2 => "s",
                        8 => "L",
                        _ => "",
                    }
                )?;
            }
            s.push_str("    .end array-data");
        } else {
            let base = *self
                .switches
                .get(&pc)
                .context("unreferenced switch payload")?;
            if tag == 0x100 {
                writeln!(s, ".packed-switch {}", hex(self.int(pc + 2)?.into()))?;
                for i in 0..n {
                    writeln!(
                        s,
                        "        {}",
                        label("pswitch", offset(base, self.int(pc + 4 + 2 * i)?)?)
                    )?;
                }
                s.push_str("    .end packed-switch");
            } else {
                writeln!(s, ".sparse-switch")?;
                for i in 0..n {
                    writeln!(
                        s,
                        "        {} -> {}",
                        hex(self.int(pc + 2 + 2 * i)?.into()),
                        label("sswitch", offset(base, self.int(pc + 2 + n * 2 + i * 2)?)?)
                    )?;
                }
                s.push_str("    .end sparse-switch");
            }
        }
        Ok(s)
    }
    fn instruction(&self, dex: &Dex<'_>, pc: u32) -> Result<String> {
        use Form::*;
        let first = self.word(pc)?;
        let op = first as u8;
        if op == 0 && first != 0 {
            return self.payload(pc, first);
        }
        let (name, form) = NAMES[usize::from(op)].context("unknown opcode")?;
        let hi = first >> 8;
        let a = hi & 15;
        let b = hi >> 4;
        let second = if form.size() > 1 {
            self.word(pc + 1)?
        } else {
            0
        };
        let r = |n| self.reg(n);
        let branch = |kind, delta| Ok::<_, anyhow::Error>(label(kind, offset(pc, delta)?));
        let reference = |id: u32| -> Result<String> {
            match op {
                0x1a | 0x1b => Ok(quoted(item(&dex.strings, id)?, '"')),
                0x52..=0x6d => dex.member(false, id),
                0x6e..=0x78 => dex.member(true, id),
                _ => Ok(item(&dex.types, id)?.clone()),
            }
        };
        let args = match form {
            None => return Ok(name.to_owned()),
            R8 => r(hi)?,
            R4R4 => format!("{}, {}", r(a)?, r(b)?),
            R8R16 => format!("{}, {}", r(hi)?, r(second)?),
            R16R16 => format!("{}, {}", r(second)?, r(self.word(pc + 2)?)?),
            Lit4 => format!("{}, {}", r(a)?, hex(((b as i8) << 4 >> 4) as i64)),
            Lit16 => format!("{}, {}", r(hi)?, hex(i64::from(second as i16))),
            Lit32 => format!("{}, {}", r(hi)?, hex(self.int(pc + 1)?.into())),
            Lit64 => {
                let v = i64::from_le_bytes(self.data.slice((pc as usize + 1) * 2, 8)?.try_into()?);
                format!("{}, {}", r(hi)?, wide(v))
            }
            High16 => format!(
                "{}, {}",
                r(hi)?,
                wide(i64::from(second as i16) << if op == 0x19 { 48 } else { 16 })
            ),
            Ref16 => format!("{}, {}", r(hi)?, reference(second.into())?),
            Ref32 => format!("{}, {}", r(hi)?, reference(self.int(pc + 1)? as u32)?),
            TwoRef => format!("{}, {}, {}", r(a)?, r(b)?, reference(second.into())?),
            Three => format!("{}, {}, {}", r(hi)?, r(second & 255)?, r(second >> 8)?),
            TwoLit8 => format!(
                "{}, {}, {}",
                r(hi)?,
                r(second & 255)?,
                hex((second >> 8) as i8 as i64)
            ),
            TwoLit16 => format!("{}, {}, {}", r(a)?, r(b)?, hex(second as i16 as i64)),
            Jump8 => branch("goto", hi as i8 as i32)?,
            Jump16 => branch("goto", second as i16 as i32)?,
            Jump32 => branch("goto", self.int(pc + 1)?)?,
            Test => format!(
                "{}, {}, {}",
                r(a)?,
                r(b)?,
                branch("cond", second as i16 as i32)?
            ),
            TestZero => format!("{}, {}", r(hi)?, branch("cond", second as i16 as i32)?),
            Payload => format!(
                "{}, {}",
                r(hi)?,
                branch(
                    match op {
                        0x26 => "array",
                        0x2b => "pswitch_data",
                        _ => "sswitch_data",
                    },
                    self.int(pc + 1)?
                )?
            ),
            List | Range => {
                let third = self.word(pc + 2)?;
                let list = if form == List {
                    ensure!(b <= 5, "invalid invoke register count");
                    [
                        third & 15,
                        (third >> 4) & 15,
                        (third >> 8) & 15,
                        third >> 12,
                        a,
                    ][..usize::from(b)]
                        .iter()
                        .map(|&v| r(v))
                        .collect::<Result<Vec<_>>>()?
                        .join(", ")
                } else if hi == 0 {
                    String::new()
                } else {
                    format!(
                        "{} .. {}",
                        r(third)?,
                        r(third.checked_add(hi - 1).context("register overflow")?)?
                    )
                };
                format!("{{{list}}}, {}", reference(second.into())?)
            }
        };
        Ok(format!("{name} {args}"))
    }
    fn try_blocks(&mut self, dex: &Dex<'_>, p: usize, count: u16) -> Result<()> {
        if count == 0 {
            return Ok(());
        }
        let d = dex.data;
        let start_handlers = p + usize::from(count) * 8;
        let mut cursor = start_handlers;
        let num = d.idx(&mut cursor)?;
        let mut handlers = BTreeMap::new();
        for _ in 0..num {
            let index = cursor - start_handlers;
            let count = d.leb(&mut cursor, true)? as i32;
            let mut list = Vec::new();
            for _ in 0..count.unsigned_abs() {
                let ty = item(&dex.types, d.leb(&mut cursor, false)?)?;
                let target = d.leb(&mut cursor, false)?;
                list.push((Some(ty), target));
            }
            if count <= 0 {
                list.push((None, d.leb(&mut cursor, false)?));
            }
            handlers.insert(index, list);
        }
        for i in 0..usize::from(count) {
            let off = p + i * 8;
            let start = d.u32(off)?;
            let end = start
                .checked_add(d.u16(off + 4)?.into())
                .context("try range overflow")?;
            self.mark(start, "try_start")?;
            self.mark(end, "try_end")?;
            let list = handlers
                .get(&usize::from(d.u16(off + 6)?))
                .context("invalid handler list")?;
            for (ty, addr) in list {
                let kind = if ty.is_some() { "catch" } else { "catchall" };
                self.mark(*addr, kind)?;
                let prefix = ty.map_or_else(|| ".catchall".into(), |s| format!(".catch {s}"));
                self.catches.entry(end).or_default().push(format!(
                    "{prefix} {{{} .. {}}} {}",
                    label("try_start", start),
                    label("try_end", end),
                    label(kind, *addr)
                ));
            }
        }
        Ok(())
    }
}

impl Dex<'_> {
    pub(super) fn write_code(&self, s: &mut String, p: usize) -> Result<()> {
        let d = self.data;
        let regs = d.u16(p)?;
        let ins = d.u16(p + 2)?;
        let tries = d.u16(p + 6)?;
        let size = d.u32(p + 12)?;
        let start = p + 16;
        let bytes = d.slice(start, size as usize * 2)?;
        let mut body = Body {
            data: Data(bytes),
            size,
            registers: regs,
            locals: regs.checked_sub(ins).context("invalid ins_size")?,
            labels: BTreeMap::new(),
            switches: BTreeMap::new(),
            catches: BTreeMap::new(),
        };
        body.branches()?;
        body.try_blocks(self, (start + bytes.len()).next_multiple_of(4), tries)?;
        let mut pc = 0;
        loop {
            if let Some(ends) = body.catches.get(&pc) {
                writeln!(s, "    {}", label("try_end", pc))?;
                for text in ends {
                    writeln!(s, "    {text}")?;
                }
            }
            if pc == size {
                break;
            }
            s.push('\n');
            if let Some(labels) = body.labels.get(&pc) {
                for kind in labels
                    .iter()
                    .filter(|v| **v != "try_end" && **v != "try_start")
                {
                    writeln!(s, "    {}", label(kind, pc))?;
                }
                if labels.contains("try_start") {
                    writeln!(s, "    {}", label("try_start", pc))?;
                }
            }
            writeln!(s, "    {}", body.instruction(self, pc)?)?;
            pc += body.width(pc)?;
        }
        Ok(())
    }
}
