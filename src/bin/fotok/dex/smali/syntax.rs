use anyhow::{Context, Result, bail, ensure};

use super::pool::{Field, Method, Symbols, check_type};

#[derive(Debug)]
pub(super) enum Value {
    Number(u8, u64),
    Bool(bool),
    Null,
    String(Vec<u16>),
    Type(String),
    Field(Field, bool),
    Method(Method),
    Array(Vec<Value>),
    Annotation(Annotation),
}

#[derive(Debug)]
pub(super) struct Annotation {
    pub visibility: u8,
    pub ty: String,
    pub elements: Vec<(String, Value)>,
}

#[derive(Debug)]
pub(super) struct FieldDef {
    pub id: Field,
    pub flags: u32,
    pub value: Option<Value>,
    pub annotations: Vec<Annotation>,
}

#[derive(Debug)]
pub(super) struct MethodDef {
    pub id: Method,
    pub flags: u32,
    pub registers: u16,
    pub ins: u16,
    pub body: Vec<String>,
    pub annotations: Vec<Annotation>,
    pub params: Vec<(Option<Vec<u16>>, Vec<Annotation>)>,
}

#[derive(Debug)]
pub(super) struct Class {
    pub ty: String,
    pub flags: u32,
    pub parent: Option<String>,
    pub interfaces: Vec<String>,
    pub source: Option<Vec<u16>>,
    pub annotations: Vec<Annotation>,
    pub fields: Vec<FieldDef>,
    pub methods: Vec<MethodDef>,
}

fn uncomment(line: &str) -> &str {
    let mut quote = None;
    let mut escaped = false;
    for (i, c) in line.char_indices() {
        if escaped {
            escaped = false;
            continue;
        }
        match quote {
            Some(q) if c == q => quote = None,
            Some(_) if c == '\\' => escaped = true,
            None if c == '"' || c == '\'' => quote = Some(c),
            None if c == '#' => return line[..i].trim(),
            _ => {}
        }
    }
    line.trim()
}

pub(super) fn unquote(text: &str) -> Result<Vec<u16>> {
    let quote = text.chars().next().context("missing string")?;
    let inner = text
        .strip_prefix(quote)
        .and_then(|v| v.strip_suffix(quote))
        .context("unterminated string")?;
    let mut units = Vec::new();
    let mut chars = inner.chars();
    while let Some(c) = chars.next() {
        if c != '\\' {
            ensure!(c != quote, "unescaped quote in literal");
            units.extend_from_slice(c.encode_utf16(&mut [0; 2]));
            continue;
        }
        let c = chars.next().context("incomplete escape")?;
        let unit = match c {
            'u' => {
                let mut value = 0u16;
                for _ in 0..4 {
                    value = (value << 4)
                        | chars
                            .next()
                            .and_then(|v| v.to_digit(16))
                            .context("invalid Unicode escape")? as u16;
                }
                value
            }
            'n' => 10,
            'r' => 13,
            't' => 9,
            'b' => 8,
            'f' => 12,
            '\\' | '"' | '\'' => c as u16,
            _ => bail!("unknown string escape: {c}"),
        };
        units.push(unit);
    }
    Ok(units)
}

pub(super) fn integer(text: &str) -> Result<i128> {
    if text.starts_with('\'') {
        let s = unquote(text)?;
        ensure!(s.len() == 1, "invalid char literal");
        return Ok(i128::from(s[0]));
    }
    let digits = text.trim_end_matches(['L', 'l', 's', 'S', 't', 'T']);
    let (neg, digits) = digits
        .strip_prefix('-')
        .map_or((false, digits), |s| (true, s));
    let v = if let Some(hex) = digits.strip_prefix("0x") {
        i128::from_str_radix(hex, 16)?
    } else {
        digits.parse::<i128>()?
    };
    Ok(if neg { -v } else { v })
}

fn flags(text: &str) -> Result<u32> {
    let mut value = 0;
    for flag in text.split_whitespace() {
        value |= match flag {
            "public" => 1,
            "private" => 2,
            "protected" => 4,
            "static" => 8,
            "final" => 16,
            "synchronized" | "super" => 32,
            "volatile" | "bridge" => 64,
            "transient" | "varargs" => 128,
            "native" => 256,
            "interface" => 512,
            "abstract" => 1024,
            "strictfp" => 2048,
            "synthetic" => 4096,
            "annotation" => 8192,
            "enum" => 16384,
            "constructor" => 65536,
            "declared-synchronized" => 131072,
            _ => bail!("unknown access flag {flag}"),
        };
    }
    Ok(value)
}

fn declaration(text: &str) -> Result<(&str, u32)> {
    let text = text.trim();
    let i = text.rfind(char::is_whitespace);
    let (flags_text, member) = i.map_or(("", text), |i| (&text[..i], text[i..].trim()));
    Ok((member, flags(flags_text)?))
}

pub(super) fn value(text: &str, ty: Option<&str>, pool: &mut Symbols) -> Result<Value> {
    let s = text.trim();
    if s == "null" {
        return Ok(Value::Null);
    }
    if matches!(s, "true" | "false") {
        return Ok(Value::Bool(s == "true"));
    }
    if s.starts_with('"') {
        let string = unquote(s)?;
        pool.strings.insert(string.clone());
        return Ok(Value::String(string));
    }
    if let Some(s) = s.strip_prefix(".enum ") {
        let f = Field::parse("", s)?;
        pool.field(&f)?;
        return Ok(Value::Field(f, true));
    }
    if s.contains("->") {
        if s.contains('(') {
            let m = Method::parse("", s)?;
            pool.method(&m)?;
            return Ok(Value::Method(m));
        }
        let f = Field::parse("", s)?;
        pool.field(&f)?;
        return Ok(Value::Field(f, false));
    }
    if check_type(s, true).is_ok() {
        pool.ty(s)?;
        return Ok(Value::Type(s.into()));
    }
    let hex = s.trim_start_matches('-').starts_with("0x");
    let tag = match ty {
        Some("B") => 0,
        Some("S") => 2,
        Some("C") => 3,
        Some("J") => 6,
        Some("F") => 16,
        Some("D") => 17,
        _ if s.starts_with('\'') => 3,
        _ if s.ends_with(['t', 'T']) => 0,
        _ if s.ends_with(['s', 'S']) => 2,
        _ if s.ends_with(['l', 'L']) => 6,
        _ if !hex && s.ends_with(['f', 'F']) => 16,
        _ if !hex
            && (s.contains('.')
                || s.ends_with(['d', 'D'])
                || s.contains("Infinity")
                || s.contains("NaN")) =>
        {
            17
        }
        _ => 4,
    };
    let bits = match tag {
        16 => u64::from(s.trim_end_matches(['f', 'F']).parse::<f32>()?.to_bits()),
        17 => s.trim_end_matches(['d', 'D']).parse::<f64>()?.to_bits(),
        _ => integer(s)? as u64,
    };
    Ok(Value::Number(tag, bits))
}

struct Lines<'a> {
    lines: Vec<(usize, &'a str)>,
    pos: usize,
}

impl<'a> Lines<'a> {
    fn peek(&self) -> Option<&'a str> {
        self.lines.get(self.pos).map(|p| p.1)
    }
    fn next(&mut self) -> Result<&'a str> {
        let s = self.peek().context("unexpected end of Smali")?;
        self.pos += 1;
        Ok(s)
    }
    fn read_value(&mut self, s: &str, pool: &mut Symbols) -> Result<Value> {
        if s == "{}" {
            return Ok(Value::Array(Vec::new()));
        }
        if s.trim_end_matches(',') == "{" {
            let mut list = Vec::new();
            loop {
                let line = self.next()?.trim_end_matches(',');
                if line == "}" {
                    break;
                }
                list.push(self.read_value(line, pool)?);
            }
            Ok(Value::Array(list))
        } else if let Some(ty) = s.strip_prefix(".subannotation ") {
            Ok(Value::Annotation(self.annotation(
                ty,
                0,
                ".end subannotation",
                pool,
            )?))
        } else {
            value(s, None, pool)
        }
    }
    fn annotation(
        &mut self,
        ty: &str,
        visibility: u8,
        end: &str,
        pool: &mut Symbols,
    ) -> Result<Annotation> {
        pool.ty(ty)?;
        let mut elements = Vec::new();
        loop {
            let line = self.next()?;
            if line.trim_end_matches(',') == end {
                break;
            }
            let (key, s) = line
                .split_once('=')
                .context("expected annotation element")?;
            let key = key.trim();
            pool.strings.insert(key.encode_utf16().collect());
            elements.push((key.into(), self.read_value(s.trim(), pool)?));
        }
        Ok(Annotation {
            visibility,
            ty: ty.into(),
            elements,
        })
    }
    fn annotations(&mut self, pool: &mut Symbols) -> Result<Vec<Annotation>> {
        let mut result = Vec::new();
        while self.peek().is_some_and(|s| s.starts_with(".annotation ")) {
            let mut parts = self.next()?.split_whitespace().skip(1);
            let visibility = match parts.next() {
                Some("build") => 0,
                Some("runtime") => 1,
                Some("system") => 2,
                _ => bail!("invalid annotation visibility"),
            };
            result.push(self.annotation(
                parts.next().context("missing annotation type")?,
                visibility,
                ".end annotation",
                pool,
            )?);
        }
        Ok(result)
    }
    fn parse_class(&mut self, pool: &mut Symbols) -> Result<Class> {
        let line = self
            .next()?
            .strip_prefix(".class ")
            .context("expected .class")?;
        let (ty, flags) = declaration(line)?;
        pool.ty(ty)?;
        let mut class = Class {
            ty: ty.into(),
            flags,
            parent: None,
            interfaces: Vec::new(),
            source: None,
            annotations: Vec::new(),
            fields: Vec::new(),
            methods: Vec::new(),
        };
        while let Some(line) = self.peek() {
            if line.starts_with(".annotation ") {
                class.annotations.extend(self.annotations(pool)?);
                continue;
            }
            self.next()?;
            let (op, tail) = line
                .split_once(char::is_whitespace)
                .context("expected class directive")?;
            let tail = tail.trim();
            match op {
                ".super" => {
                    pool.ty(tail)?;
                    class.parent = Some(tail.into());
                }
                ".implements" => {
                    pool.ty(tail)?;
                    class.interfaces.push(tail.into());
                }
                ".source" => {
                    let s = unquote(tail)?;
                    pool.strings.insert(s.clone());
                    class.source = Some(s);
                }
                ".field" => {
                    let (head, init) = tail
                        .split_once(" = ")
                        .map_or((tail, None), |(a, b)| (a, Some(b)));
                    let (member, flags) = declaration(head)?;
                    let id = Field::parse(ty, member)?;
                    pool.field(&id)?;
                    let value = init.map(|s| value(s, Some(&id.2), pool)).transpose()?;
                    let annotations = self.annotations(pool)?;
                    if self.peek() == Some(".end field") {
                        self.next()?;
                    } else {
                        ensure!(annotations.is_empty(), "missing .end field");
                    }
                    class.fields.push(FieldDef {
                        id,
                        flags,
                        value,
                        annotations,
                    });
                }
                ".method" => {
                    class.methods.push(self.method(ty, tail, pool)?);
                }
                _ => bail!("unknown class directive {line}"),
            }
        }
        Ok(class)
    }
    fn method(&mut self, ty: &str, tail: &str, pool: &mut Symbols) -> Result<MethodDef> {
        let (member, flags) = declaration(tail)?;
        let id = Method::parse(ty, member)?;
        pool.method(&id)?;
        let receiver = usize::from(flags & 8 == 0);
        let ins = u16::try_from(receiver + id.2.words())?;
        let mut params: Vec<_> = id.2.args.iter().map(|_| (None, Vec::new())).collect();
        let mut registers = None;
        let mut annotations = Vec::new();
        let mut body = Vec::new();
        loop {
            let line = self.peek().context("missing .end method")?;
            if line == ".end method" {
                self.next()?;
                break;
            }
            if line.starts_with(".annotation ") {
                annotations.extend(self.annotations(pool)?);
                continue;
            }
            self.next()?;
            if let Some(n) = line.strip_prefix(".registers ") {
                ensure!(
                    registers.replace(u16::try_from(integer(n)?)?).is_none(),
                    "duplicate register count"
                );
            } else if let Some(n) = line.strip_prefix(".locals ") {
                ensure!(
                    registers
                        .replace(u16::try_from(integer(n)? + i128::from(ins))?)
                        .is_none(),
                    "duplicate register count"
                );
            } else if let Some(param) = line.strip_prefix(".param ") {
                let (reg, name) = param
                    .split_once(',')
                    .map_or((param, None), |(r, s)| (r, Some(s.trim())));
                let n = reg
                    .trim()
                    .strip_prefix('p')
                    .context("parameter must use p register")?
                    .parse::<usize>()?;
                let mut word = receiver;
                let index =
                    id.2.args
                        .iter()
                        .position(|arg| {
                            let old = word;
                            word += if matches!(arg.as_str(), "J" | "D") {
                                2
                            } else {
                                1
                            };
                            old == n
                        })
                        .context("invalid parameter index")?;
                let name = name.map(unquote).transpose()?;
                if let Some(s) = &name {
                    pool.strings.insert(s.clone());
                }
                let saved = self.pos;
                let ann = self.annotations(pool)?;
                if self.peek() == Some(".end param") {
                    self.next()?;
                    params[index] = (name, ann);
                } else {
                    self.pos = saved;
                    params[index].0 = name;
                }
            } else {
                body.push(line.to_string());
            }
        }
        ensure!(
            registers.is_some() || (body.is_empty() && flags & (0x100 | 0x400) != 0),
            "missing method register count"
        );
        let registers = registers.unwrap_or(0);
        ensure!(
            flags & (0x100 | 0x400) != 0 || registers >= ins,
            "parameter registers exceed register file"
        );
        Ok(MethodDef {
            id,
            flags,
            registers,
            ins,
            body,
            annotations,
            params,
        })
    }
}

pub(super) fn parse(text: &str, pool: &mut Symbols) -> Result<Class> {
    let mut lines = Lines {
        lines: text
            .lines()
            .enumerate()
            .filter_map(|(i, l)| {
                let l = uncomment(l);
                (!l.is_empty()).then_some((i + 1, l))
            })
            .collect(),
        pos: 0,
    };
    lines.parse_class(pool).with_context(|| {
        format!(
            "near line {}",
            lines
                .lines
                .get(lines.pos.saturating_sub(1))
                .map_or(1, |p| p.0)
        )
    })
}
