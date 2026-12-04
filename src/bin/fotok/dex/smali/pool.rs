use std::collections::{BTreeMap, BTreeSet};

use anyhow::{Context, Result, bail, ensure};

#[derive(Debug)]
pub(super) struct IdentifierLimit;

impl std::fmt::Display for IdentifierLimit {
    fn fmt(&self, out: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        out.write_str("DEX identifier table exceeds 16-bit index space")
    }
}

impl std::error::Error for IdentifierLimit {}

#[derive(Clone, Debug, Eq, Ord, PartialEq, PartialOrd)]
pub(super) struct Proto {
    pub result: String,
    pub args: Vec<String>,
}

fn take_type(text: &str, allow_void: bool) -> Result<(&str, &str)> {
    let tail = text.trim_start_matches('[');
    let end = match tail.as_bytes().first() {
        Some(b'L') => {
            tail.find(';')
                .filter(|&i| i > 1)
                .context("invalid object descriptor")?
                + 1
        }
        Some(b'Z' | b'B' | b'S' | b'C' | b'I' | b'J' | b'F' | b'D') => 1,
        Some(b'V') if allow_void && tail.len() == text.len() => 1,
        _ => bail!("invalid DEX type: {text}"),
    };
    Ok(text.split_at(text.len() - tail.len() + end))
}

pub(super) fn check_type(text: &str, allow_void: bool) -> Result<()> {
    ensure!(
        take_type(text, allow_void)?.1.is_empty(),
        "invalid descriptor: {text}"
    );
    Ok(())
}

impl Proto {
    pub fn parse(text: &str) -> Result<Self> {
        let (mut params, result) = text
            .strip_prefix('(')
            .and_then(|v| v.split_once(')'))
            .context("invalid prototype")?;
        check_type(result, true)?;
        let mut args = Vec::new();
        while !params.is_empty() {
            let (ty, rest) = take_type(params, false)?;
            args.push(ty.to_owned());
            params = rest;
        }
        Ok(Self {
            result: result.to_owned(),
            args,
        })
    }

    pub fn shorty(&self) -> String {
        std::iter::once(&self.result)
            .chain(&self.args)
            .map(|s| {
                if s.starts_with('[') {
                    'L'
                } else {
                    char::from(s.as_bytes()[0])
                }
            })
            .collect()
    }

    pub fn words(&self) -> usize {
        self.args
            .iter()
            .map(|s| {
                if matches!(s.as_str(), "D" | "J") {
                    2
                } else {
                    1
                }
            })
            .sum()
    }
}

#[derive(Clone, Debug, PartialEq, Eq, PartialOrd, Ord)]
pub(super) struct Field(pub String, pub String, pub String);

#[derive(Clone, Debug, PartialEq, Eq, PartialOrd, Ord)]
pub(super) struct Method(pub String, pub String, pub Proto);

impl Field {
    pub fn parse(owner: &str, text: &str) -> Result<Self> {
        let (owner, member) = text.split_once("->").unwrap_or((owner, text));
        let (name, ty) = member.split_once(':').context("invalid field reference")?;
        check_type(owner, false)?;
        check_type(ty, false)?;
        ensure!(!name.is_empty(), "empty field name");
        Ok(Self(owner.into(), name.into(), ty.into()))
    }
}

impl Method {
    pub fn parse(owner: &str, text: &str) -> Result<Self> {
        let (owner, member) = text.split_once("->").unwrap_or((owner, text));
        let start = member.find('(').context("invalid method reference")?;
        check_type(owner, false)?;
        ensure!(start > 0, "empty method name");
        Ok(Self(
            owner.into(),
            member[..start].into(),
            Proto::parse(&member[start..])?,
        ))
    }
}

#[derive(Default)]
pub(super) struct Symbols {
    pub strings: BTreeSet<Vec<u16>>,
    pub types: BTreeSet<String>,
    pub protos: BTreeSet<Proto>,
    pub fields: BTreeSet<Field>,
    pub methods: BTreeSet<Method>,
}

impl Symbols {
    pub fn ty(&mut self, ty: &str) -> Result<()> {
        check_type(ty, true)?;
        if self.types.insert(ty.into()) {
            self.strings.insert(ty.encode_utf16().collect());
        }
        Ok(())
    }
    pub fn proto(&mut self, proto: &Proto) -> Result<()> {
        if self.protos.insert(proto.clone()) {
            self.strings.insert(proto.shorty().encode_utf16().collect());
            self.ty(&proto.result)?;
            for arg in &proto.args {
                self.ty(arg)?;
            }
        }
        Ok(())
    }
    pub fn field(&mut self, field: &Field) -> Result<()> {
        if self.fields.insert(field.clone()) {
            self.ty(&field.0)?;
            self.strings.insert(field.1.encode_utf16().collect());
            self.ty(&field.2)?;
        }
        Ok(())
    }
    pub fn method(&mut self, method: &Method) -> Result<()> {
        if self.methods.insert(method.clone()) {
            self.ty(&method.0)?;
            self.strings.insert(method.1.encode_utf16().collect());
            self.proto(&method.2)?;
        }
        Ok(())
    }
}

pub(super) struct Table<T> {
    pub items: Vec<T>,
    indexes: BTreeMap<T, u32>,
}

impl<T: Ord + Clone> Table<T> {
    fn new(items: Vec<T>) -> Self {
        let indexes = items
            .iter()
            .cloned()
            .enumerate()
            .map(|(i, x)| (x, i as u32))
            .collect();
        Self { items, indexes }
    }
    pub fn id<Q: Ord + ?Sized>(&self, item: &Q) -> u32
    where
        T: std::borrow::Borrow<Q>,
    {
        self.indexes[item]
    }
}

pub(super) struct Pools {
    pub strings: Table<Vec<u16>>,
    pub types: Table<String>,
    pub protos: Table<Proto>,
    pub fields: Table<Field>,
    pub methods: Table<Method>,
}

impl Pools {
    pub fn new(symbols: Symbols) -> Result<Self> {
        let strings = Table::new(symbols.strings.into_iter().collect());
        let mut types: Vec<_> = symbols.types.into_iter().collect();
        types.sort_by_cached_key(|s| strings.text_id(s));
        let types = Table::new(types);
        let mut protos: Vec<_> = symbols.protos.into_iter().collect();
        protos.sort_by(|a, b| {
            types.id(&a.result).cmp(&types.id(&b.result)).then_with(|| {
                a.args
                    .iter()
                    .map(|t| types.id(t))
                    .cmp(b.args.iter().map(|t| types.id(t)))
            })
        });
        let protos = Table::new(protos);
        let mut fields: Vec<_> = symbols.fields.into_iter().collect();
        fields.sort_by_cached_key(|v| (types.id(&v.0), strings.text_id(&v.1), types.id(&v.2)));
        let mut methods: Vec<_> = symbols.methods.into_iter().collect();
        methods.sort_by_cached_key(|v| (types.id(&v.0), strings.text_id(&v.1), protos.id(&v.2)));
        for n in [
            types.items.len(),
            protos.items.len(),
            fields.len(),
            methods.len(),
        ] {
            ensure!(n <= 65536, IdentifierLimit);
        }
        Ok(Self {
            strings,
            types,
            protos,
            fields: Table::new(fields),
            methods: Table::new(methods),
        })
    }
}

impl Table<Vec<u16>> {
    pub fn text_id(&self, name: &str) -> u32 {
        self.id(&name.encode_utf16().collect::<Vec<_>>())
    }
}
