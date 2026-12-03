use std::collections::{BTreeMap, HashMap};

use super::opcodes::{Form, OPS};
use super::pool::{Field, Method, Pools, Symbols};
use super::syntax::{MethodDef, integer, unquote};
use anyhow::{Context, Result, bail, ensure};

#[derive(Clone)]
enum Reference {
    String(Vec<u16>),
    Type(String),
    Field(Field),
    Method(Method),
}
impl Reference {
    fn parse(op: u8, text: &str, owner: &str) -> Result<Self> {
        Ok(match op {
            0x1a | 0x1b => Self::String(unquote(text)?),
            0x52..=0x6d => Self::Field(Field::parse(owner, text)?),
            0x6e..=0x78 => Self::Method(Method::parse(owner, text)?),
            _ => Self::Type(text.to_owned()),
        })
    }
    fn collect(&self, p: &mut Symbols) -> Result<()> {
        match self {
            Self::String(s) => {
                p.strings.insert(s.clone());
                Ok(())
            }
            Self::Type(s) => p.ty(s),
            Self::Field(f) => p.field(f),
            Self::Method(m) => p.method(m),
        }
    }
    fn index(&self, p: &Pools) -> u32 {
        match self {
            Self::String(s) => p.strings.id(s),
            Self::Type(t) => p.types.id(t),
            Self::Field(f) => p.fields.id(f),
            Self::Method(m) => p.methods.id(m),
        }
    }
}

fn operands(s: &str) -> Result<Vec<&str>> {
    if s.trim().is_empty() {
        return Ok(Vec::new());
    }
    let mut args = Vec::new();
    let (mut quote, mut escaped, mut braces, mut start) = (None, false, false, 0);
    for (i, c) in s.char_indices() {
        if escaped {
            escaped = false;
            continue;
        }
        if let Some(q) = quote {
            if c == '\\' {
                escaped = true;
            } else if c == q {
                quote = None;
            }
            continue;
        }
        match c {
            '"' | '\'' => quote = Some(c),
            '{' => {
                ensure!(!braces, "nested register list");
                braces = true;
            }
            '}' => {
                ensure!(braces, "invalid register list");
                braces = false;
            }
            ',' if !braces => {
                args.push(s[start..i].trim());
                start = i + 1;
            }
            _ => {}
        }
    }
    ensure!(quote.is_none() && !braces, "unterminated operand");
    args.push(s[start..].trim());
    Ok(args)
}

fn instruction(line: &str) -> Result<(u8, Form, Vec<&str>)> {
    let (name, tail) = line.split_once(char::is_whitespace).unwrap_or((line, ""));
    let &(op, form) = OPS
        .get(name)
        .with_context(|| format!("unsupported opcode {name}"))?;
    let args = operands(tail)?;
    let count = match form {
        Form::None => 0,
        Form::R8 | Form::Jump8 | Form::Jump16 | Form::Jump32 => 1,
        Form::TwoRef | Form::Three | Form::TwoLit16 | Form::TwoLit8 | Form::Test => 3,
        _ => 2,
    };
    ensure!(
        args.len() == count,
        "{name} expects {count} operands: {line}"
    );
    Ok((op, form, args))
}

fn has_ref(form: Form) -> bool {
    matches!(
        form,
        Form::Ref16 | Form::Ref32 | Form::TwoRef | Form::List | Form::Range
    )
}

type LocalInfo<'a> = (&'a str, Option<Vec<u16>>, Option<&'a str>, Option<Vec<u16>>);

fn local_info(s: &str) -> Result<LocalInfo<'_>> {
    let args = operands(s)?;
    ensure!((1..=3).contains(&args.len()), "invalid local declaration");
    let Some(spec) = args.get(1) else {
        return Ok((args[0], None, None, None));
    };
    let (name, ty) = spec.rsplit_once(':').context("missing local type")?;
    let name = if name == "null" {
        None
    } else {
        Some(unquote(name)?)
    };
    Ok((
        args[0],
        name,
        Some(ty),
        args.get(2).map(|s| unquote(s)).transpose()?,
    ))
}

pub(super) fn collect(m: &MethodDef, p: &mut Symbols) -> Result<()> {
    let mut payload = false;
    for line in &m.body {
        if line.starts_with(".end ") {
            payload = false;
        }
        if payload {
            continue;
        }
        if line.starts_with(".array-data ")
            || line.starts_with(".packed-switch ")
            || line == ".sparse-switch"
        {
            payload = true;
            continue;
        }
        if let Some(tail) = line.strip_prefix(".catch ") {
            p.ty(tail
                .split_whitespace()
                .next()
                .context("missing handler type")?)?;
        }
        if let Some(s) = line.strip_prefix(".local ") {
            let (_, name, ty, signature) = local_info(s)?;
            p.strings.extend(name);
            p.strings.extend(signature);
            if let Some(ty) = ty {
                p.ty(ty)?;
            }
        }
        if let Some(s) = line.strip_prefix(".source ") {
            p.strings.insert(unquote(s)?);
        }
        if line.starts_with(['.', ':']) {
            continue;
        }
        let (op, form, args) = instruction(line)?;
        if has_ref(form) {
            Reference::parse(op, args.last().unwrap(), &m.id.0)?.collect(p)?;
        }
    }
    Ok(())
}

fn register(s: &str, m: &MethodDef) -> Result<u16> {
    let (prefix, n) = s.split_at_checked(1).context("empty register")?;
    let n = n
        .parse::<u16>()
        .with_context(|| format!("invalid register {s}"))?;
    let n = match prefix {
        "p" => {
            ensure!(n < m.ins, "invalid parameter register {s}");
            m.registers - m.ins + n
        }
        "v" => n,
        _ => bail!("invalid register {s}"),
    };
    ensure!(n < m.registers, "{s} exceeds .registers {}", m.registers);
    Ok(n)
}

fn bits(n: i128, width: u32) -> Result<u64> {
    ensure!(
        n >= -(1i128 << (width - 1)) && n < 1i128 << width,
        "literal {n} exceeds {width} bits"
    );
    Ok(n as u64)
}

fn literal(s: &str) -> Result<i128> {
    let hex = s.trim_start_matches('-').starts_with("0x");
    if !hex
        && !s.starts_with('\'')
        && (s.starts_with("NaN")
            || s.contains("Infinity")
            || s.contains('.')
            || s.ends_with(['f', 'F', 'd', 'D']))
    {
        if s.ends_with(['f', 'F']) {
            return Ok(i128::from(s[..s.len() - 1].parse::<f32>()?.to_bits()));
        }
        return Ok(i128::from(
            s.trim_end_matches(['d', 'D']).parse::<f64>()?.to_bits(),
        ));
    }
    integer(s)
}

#[derive(Debug)]
pub(super) struct Catch {
    pub start: u32,
    pub end: u32,
    pub ty: Option<u32>,
    pub handler: u32,
}
pub(super) struct Code {
    pub units: Vec<u16>,
    pub outs: u16,
    pub catches: Vec<Catch>,
    pub debug: Vec<u8>,
}

type Labels<'a> = HashMap<&'a str, u32>;
fn address(labels: &Labels<'_>, name: &str) -> Result<u32> {
    labels
        .get(name)
        .copied()
        .with_context(|| format!("unknown label {name}"))
}

fn register_list(args: &str, m: &MethodDef, range: bool) -> Result<(u16, Vec<u16>)> {
    let list = args
        .strip_prefix('{')
        .and_then(|v| v.strip_suffix('}'))
        .context("expected register list")?
        .trim();
    if list.is_empty() {
        return Ok((0, Vec::new()));
    }
    if range {
        let (a, b) = list.split_once("..").unwrap_or((list, list));
        let a = register(a.trim(), m)?;
        let b = register(b.trim(), m)?;
        ensure!(a <= b && b - a < 255, "invalid register range");
        Ok((b - a + 1, vec![a]))
    } else {
        let registers: Vec<_> = list
            .split(',')
            .map(|s| register(s.trim(), m))
            .collect::<Result<_>>()?;
        ensure!(
            registers.len() <= 5 && registers.iter().all(|&r| r < 16),
            "invalid five-word register list"
        );
        Ok((registers.len() as u16, registers))
    }
}

fn encode(
    line: &str,
    m: &MethodDef,
    p: &Pools,
    labels: &Labels<'_>,
    pc: u32,
    code: &mut Code,
) -> Result<()> {
    use Form::*;
    let (op, form, a) = instruction(line)?;
    let mut words = [0u16; 5];
    words[0] = u16::from(op);
    let reg = |i: usize, width: u32| -> Result<u16> {
        let n = register(a[i], m)?;
        ensure!(
            u32::from(n) < 1u32 << width,
            "{} exceeds {width}-bit operand",
            a[i]
        );
        Ok(n)
    };
    let delta = |idx: usize| -> Result<i32> {
        Ok(i32::try_from(
            i64::from(address(labels, a[idx])?) - i64::from(pc),
        )?)
    };
    let reference = if has_ref(form) {
        Some(Reference::parse(op, a.last().unwrap(), &m.id.0)?)
    } else {
        Option::None
    };
    let id = reference.as_ref().map_or(0, |r| r.index(p));
    match form {
        None => {}
        R8 => words[0] |= reg(0, 8)? << 8,
        R4R4 => words[0] |= reg(0, 4)? << 8 | reg(1, 4)? << 12,
        R8R16 => {
            words[0] |= reg(0, 8)? << 8;
            words[1] = reg(1, 16)?;
        }
        R16R16 => {
            words[1] = reg(0, 16)?;
            words[2] = reg(1, 16)?;
        }
        Lit4 => {
            let n = i8::try_from(literal(a[1])?)?;
            ensure!((-8..8).contains(&n), "invalid signed nibble");
            words[0] |= reg(0, 4)? << 8 | (n as u16) << 12;
        }
        Lit16 | Lit32 | Lit64 | High16 => {
            words[0] |= reg(0, 8)? << 8;
            let width = match op {
                0x13 | 0x16 => 16,
                0x14 | 0x15 | 0x17 => 32,
                _ => 64,
            };
            let mut n = bits(literal(a[1])?, width)?;
            if form == High16 {
                let shift = width - 16;
                ensure!(n & ((1u64 << shift) - 1) == 0, "invalid high16 literal");
                n >>= shift;
            }
            for w in &mut words[1..form.size()] {
                *w = n as u16;
                n >>= 16;
            }
        }
        Ref16 | Ref32 => {
            words[0] |= reg(0, 8)? << 8;
            if form == Ref16 {
                words[1] = u16::try_from(id)?
            } else {
                words[1] = id as u16;
                words[2] = (id >> 16) as u16;
            }
        }
        TwoRef => {
            words[0] |= reg(0, 4)? << 8 | reg(1, 4)? << 12;
            words[1] = u16::try_from(id)?;
        }
        Three => {
            words[0] |= reg(0, 8)? << 8;
            words[1] = reg(1, 8)? | reg(2, 8)? << 8;
        }
        TwoLit8 => {
            words[0] |= reg(0, 8)? << 8;
            words[1] = reg(1, 8)? | (bits(literal(a[2])?, 8)? as u16) << 8;
        }
        TwoLit16 => {
            words[0] |= reg(0, 4)? << 8 | reg(1, 4)? << 12;
            words[1] = bits(literal(a[2])?, 16)? as u16;
        }
        Jump8 => words[0] |= (i8::try_from(delta(0)?)? as u16) << 8,
        Jump16 => words[1] = i16::try_from(delta(0)?)? as u16,
        Jump32 | Payload => {
            if form == Payload {
                words[0] |= reg(0, 8)? << 8;
            }
            let d = delta(usize::from(form == Payload))? as u32;
            words[1] = d as u16;
            words[2] = (d >> 16) as u16;
        }
        Test => {
            words[0] |= reg(0, 4)? << 8 | reg(1, 4)? << 12;
            words[1] = i16::try_from(delta(2)?)? as u16;
        }
        TestZero => {
            words[0] |= reg(0, 8)? << 8;
            words[1] = i16::try_from(delta(1)?)? as u16;
        }
        List | Range => {
            let (n, regs) = register_list(a[0], m, form == Range)?;
            if let Some(Reference::Method(target)) = reference {
                ensure!(
                    usize::from(n) == target.2.words() + usize::from(!matches!(op, 0x71 | 0x77)),
                    "wrong argument word count"
                );
                code.outs = code.outs.max(n);
            }
            words[1] = u16::try_from(id)?;
            if form == Range {
                words[0] |= n << 8;
                words[2] = regs.first().copied().unwrap_or(0);
            } else {
                words[0] |= n << 12 | regs.get(4).copied().unwrap_or(0) << 8;
                for (i, r) in regs.iter().take(4).enumerate() {
                    words[2] |= *r << (4 * i);
                }
            }
        }
    }
    code.units.extend_from_slice(&words[..form.size()]);
    Ok(())
}

pub(super) fn uleb(mut n: u32, out: &mut Vec<u8>) {
    while n >= 128 {
        out.push(n as u8 | 128);
        n >>= 7;
    }
    out.push(n as u8);
}
pub(super) fn sleb(mut n: i32, out: &mut Vec<u8>) {
    loop {
        let b = n as u8 & 127;
        n >>= 7;
        if (n == 0 && b & 64 == 0) || (n == -1 && b & 64 != 0) {
            out.push(b);
            break;
        }
        out.push(b | 128);
    }
}

fn emit_debug(events: &[(u32, &str)], m: &MethodDef, p: &Pools) -> Result<Vec<u8>> {
    if events.is_empty() && m.params.iter().all(|(n, _)| n.is_none()) {
        return Ok(Vec::new());
    }
    let initial = events
        .iter()
        .find_map(|(_, s)| s.strip_prefix(".line "))
        .map(integer)
        .transpose()?
        .unwrap_or(0);
    let mut line = i32::try_from(initial)?;
    let mut pos = 0;
    let mut out = Vec::new();
    uleb(u32::try_from(line)?, &mut out);
    uleb(m.params.len() as u32, &mut out);
    for (n, _) in &m.params {
        uleb(n.as_ref().map_or(0, |s| p.strings.id(s) + 1), &mut out);
    }
    for &(pc, s) in events {
        if pc > pos {
            out.push(1);
            uleb(pc - pos, &mut out);
            pos = pc;
        }
        let (name, tail) = s.split_once(' ').unwrap_or((s, ""));
        match name {
            ".line" => {
                let new = i32::try_from(integer(tail)?)?;
                if new != line {
                    out.push(2);
                    sleb(
                        new.checked_sub(line).context("debug line overflow")?,
                        &mut out,
                    );
                    line = new;
                }
                out.push(14);
            }
            ".prologue" => out.push(7),
            ".epilogue" => out.push(8),
            ".source" => {
                out.push(9);
                uleb(p.strings.id(&unquote(tail)?) + 1, &mut out);
            }
            ".end" | ".restart" => {
                let reg = tail.strip_prefix("local ").context("invalid debug event")?;
                out.push(if name == ".end" { 5 } else { 6 });
                uleb(u32::from(register(reg, m)?), &mut out);
            }
            ".local" => {
                let (r, n, t, sig) = local_info(tail)?;
                out.push(if sig.is_some() { 4 } else { 3 });
                uleb(register(r, m)? as u32, &mut out);
                uleb(n.as_ref().map_or(0, |v| p.strings.id(v) + 1), &mut out);
                uleb(t.map_or(0, |v| p.types.id(v) + 1), &mut out);
                if let Some(sig) = sig {
                    uleb(p.strings.id(&sig) + 1, &mut out);
                }
            }
            _ => bail!("unknown debug directive {name}"),
        }
    }
    out.push(0);
    Ok(out)
}

fn push32(out: &mut Vec<u16>, n: i32) {
    out.extend([n as u16, (n as u32 >> 16) as u16]);
}

pub(super) fn assemble(m: &MethodDef, p: &Pools) -> Result<Code> {
    let mut body = std::borrow::Cow::Borrowed(m.body.as_slice());
    loop {
        let mut wider = Vec::new();
        if let Some(code) = assemble_pass(m, p, &body, &mut wider)? {
            return Ok(code);
        }
        let body = body.to_mut();
        for (index, replacement) in wider {
            body[index] = replacement;
        }
    }
}

fn assemble_pass(
    m: &MethodDef,
    p: &Pools,
    body: &[String],
    wider: &mut Vec<(usize, String)>,
) -> Result<Option<Code>> {
    let mut pc = 0u32;
    let mut labels = Labels::new();
    let mut pending = Vec::new();
    let mut records = Vec::new();
    let mut debug = Vec::new();
    let mut catches = Vec::new();
    let mut switches = HashMap::new();
    let mut i = 0;
    let mut jumps = Vec::new();
    while i < body.len() {
        let line = body[i].as_str();
        i += 1;
        if line.starts_with(':') {
            pending.push(line);
            continue;
        }
        let payload = line.starts_with(".packed-switch ")
            || line == ".sparse-switch"
            || line.starts_with(".array-data ");
        if payload && pc % 2 == 1 {
            records.push((pc, "nop", &body[0..0]));
            pc += 1;
        }
        for label in pending.drain(..) {
            ensure!(
                labels.insert(label, pc).is_none(),
                "duplicate label {label}"
            );
        }
        if payload {
            let kind = line.split_whitespace().next().unwrap();
            let end = format!(".end {}", &kind[1..]);
            let start = i;
            while i < body.len() && body[i] != end {
                i += 1;
            }
            ensure!(i < body.len(), "unterminated {kind}");
            let rows = &body[start..i];
            i += 1;
            let size = match kind {
                ".array-data" => {
                    let width = usize::try_from(integer(&line[12..])?)?;
                    ensure!([1, 2, 4, 8].contains(&width), "invalid array width");
                    4 + (width * rows.len()).div_ceil(2)
                }
                ".packed-switch" => 4 + 2 * rows.len(),
                _ => 2 + 4 * rows.len(),
            };
            records.push((pc, line, rows));
            pc = pc
                .checked_add(u32::try_from(size)?)
                .context("method too large")?;
        } else if line.starts_with(".catch") {
            catches.push(line);
        } else if line.starts_with('.') {
            debug.push((pc, line));
        } else {
            let (op, form, args) = instruction(line)?;
            if matches!(form, Form::Jump8 | Form::Jump16) {
                jumps.push((i - 1, pc, form, args[0]));
            }
            if op == 0x1a && p.strings.id(&unquote(args[1])?) > u16::MAX as u32 {
                wider.push((
                    i - 1,
                    format!("const-string/jumbo {}, {}", args[0], args[1]),
                ));
            }
            if matches!(op, 0x2b | 0x2c) {
                ensure!(
                    switches.insert(args[1], pc).is_none(),
                    "shared switch payload"
                );
            }
            records.push((pc, line, &body[0..0]));
            pc = pc
                .checked_add(form.size() as u32)
                .context("method too large")?;
        }
    }
    for label in pending {
        ensure!(
            labels.insert(label, pc).is_none(),
            "duplicate label {label}"
        );
    }
    for (i, start, form, label) in jumps {
        let distance = i64::from(address(&labels, label)?) - i64::from(start);
        if i16::try_from(distance).is_err() {
            wider.push((i, format!("goto/32 {label}")));
        } else if form == Form::Jump8 && i8::try_from(distance).is_err() {
            wider.push((i, format!("goto/16 {label}")));
        }
    }
    if !wider.is_empty() {
        return Ok(None);
    }
    let mut code = Code {
        units: Vec::with_capacity(pc as usize),
        outs: 0,
        catches: Vec::new(),
        debug: emit_debug(&debug, m, p)?,
    };
    let switch_bases: BTreeMap<_, _> = switches
        .into_iter()
        .map(|(label, pc)| Ok((address(&labels, label)?, pc)))
        .collect::<Result<_>>()?;
    for (pos, line, rows) in records {
        if let Some(s) = line.strip_prefix(".array-data ") {
            let width = usize::try_from(integer(s)?)?;
            code.units.extend([0x300, width as u16]);
            push32(&mut code.units, i32::try_from(rows.len())?);
            let mut data = Vec::new();
            for row in rows {
                data.extend_from_slice(
                    &bits(literal(row)?, (width * 8) as u32)?.to_le_bytes()[..width],
                );
            }
            if data.len() % 2 != 0 {
                data.push(0);
            }
            code.units.extend(
                data.chunks_exact(2)
                    .map(|c| u16::from_le_bytes([c[0], c[1]])),
            );
        } else if line.starts_with(".packed-switch ") || line == ".sparse-switch" {
            let base = *switch_bases
                .get(&pos)
                .context("unreferenced switch payload")?;
            let packed = line.starts_with(".packed-switch ");
            code.units.extend([
                if packed { 0x100 } else { 0x200 },
                u16::try_from(rows.len())?,
            ]);
            if let Some(first) = line.strip_prefix(".packed-switch ") {
                push32(&mut code.units, bits(integer(first)?, 32)? as i32);
            }
            let mut targets = Vec::new();
            let mut last = None;
            for row in rows {
                let target = if packed {
                    row.as_str()
                } else {
                    let (key, label) = row.split_once("->").context("invalid sparse switch")?;
                    let key = bits(integer(key.trim())?, 32)? as i32;
                    ensure!(last.is_none_or(|v| key > v), "unsorted sparse switch");
                    last = Some(key);
                    push32(&mut code.units, key);
                    label.trim()
                };
                targets.push(i32::try_from(
                    i64::from(address(&labels, target)?) - i64::from(base),
                )?);
            }
            for target in targets {
                push32(&mut code.units, target);
            }
        } else {
            encode(line, m, p, &labels, pos, &mut code)
                .with_context(|| format!("at code unit {pos}: {line}"))?;
        }
    }
    for item in catches {
        let (prefix, tail) = item.split_once('{').context("invalid catch")?;
        let (range, handler) = tail.split_once('}').context("invalid catch range")?;
        let (start, end) = range.split_once("..").context("invalid catch labels")?;
        let ty = prefix.trim().strip_prefix(".catch ").map(|s| p.types.id(s));
        let start = address(&labels, start.trim())?;
        let end = address(&labels, end.trim())?;
        ensure!(start < end, "empty or reversed catch range");
        code.catches.push(Catch {
            start,
            end,
            ty,
            handler: address(&labels, handler.trim())?,
        });
    }
    Ok(Some(code))
}
