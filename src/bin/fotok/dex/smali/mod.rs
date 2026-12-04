#![forbid(unsafe_code)]

mod code;
mod decode;
pub(crate) use decode::{class_sources, disassemble};
mod opcodes;
mod pool;
mod syntax;
mod writer;

use anyhow::{Context, Result, ensure};
use std::{fs, io::Write, path::Path};

pub(crate) fn assemble(input: &Path, output: &Path) -> Result<()> {
    assemble_directory(input, output, None)
}

pub(crate) fn assemble_directory(
    input: &Path,
    output: &Path,
    overflow: Option<&Path>,
) -> Result<()> {
    let mut pending = vec![input.to_owned()];
    let mut sources = Vec::new();
    while let Some(path) = pending.pop() {
        let kind = fs::symlink_metadata(&path)?.file_type();
        if kind.is_dir() {
            for entry in fs::read_dir(path)? {
                pending.push(entry?.path());
            }
        } else if kind.is_file() && path.extension().is_some_and(|ext| ext == "smali") {
            sources.push(path);
        }
    }
    ensure!(
        !sources.is_empty(),
        "no Smali sources in {}",
        input.display()
    );
    sources.sort();
    let sources = sources
        .into_iter()
        .map(|path| Ok((path.display().to_string(), fs::read_to_string(path)?)));
    if let Some(dir) = overflow {
        let parts = assemble_parts(&sources.collect::<Result<Vec<_>>>()?)?;
        if parts.len() > 1 {
            fs::create_dir(dir)?;
            for (index, bytes) in parts.iter().skip(1).enumerate() {
                write_dex(&dir.join(format!("{}.dex", index + 1)), bytes)?;
            }
        }
        return write_dex(output, &parts[0]);
    }
    write_dex(output, &assemble_sources(sources)?)
}

fn write_dex(output: &Path, bytes: &[u8]) -> Result<()> {
    let dir = output
        .parent()
        .filter(|p| !p.as_os_str().is_empty())
        .unwrap_or(Path::new("."));
    let mut temp = tempfile::NamedTempFile::new_in(dir)?;
    temp.write_all(bytes)?;
    temp.persist(output)?;
    Ok(())
}

pub(crate) fn assemble_sources<N: AsRef<str>, S: AsRef<str>>(
    sources: impl IntoIterator<Item = Result<(N, S)>>,
) -> Result<Vec<u8>> {
    let mut symbols = pool::Symbols::default();
    let mut classes = Vec::new();
    for entry in sources {
        let (name, source) = entry?;
        let name = name.as_ref();
        let class =
            syntax::parse(source.as_ref(), &mut symbols).with_context(|| name.to_owned())?;
        for method in &class.methods {
            code::collect(method, &mut symbols)
                .with_context(|| format!("{name}: {}", method.id.1))?;
        }
        classes.push(class);
    }
    writer::write(classes, pool::Pools::new(symbols)?)
}

/// Keep classes together and add DEX files only when an identifier pool overflows.
pub(crate) fn assemble_parts(sources: &[(String, String)]) -> Result<Vec<Vec<u8>>> {
    let mut sorted: Vec<_> = sources.iter().collect();
    sorted.sort_by_cached_key(|(_, source)| {
        source
            .lines()
            .find(|line| line.starts_with(".class "))
            .and_then(|line| line.split_whitespace().last())
            .unwrap_or_default()
    });
    let mut pending = vec![sorted.as_slice()];
    let mut parts = Vec::new();
    while let Some(group) = pending.pop() {
        match assemble_sources(group.iter().map(|(name, body)| Ok((name, body)))) {
            Ok(bytes) => parts.push(bytes),
            Err(error) if group.len() > 1 && error.is::<pool::IdentifierLimit>() => {
                let (first, rest) = group.split_at(group.len() / 2);
                pending.extend([rest, first]);
            }
            Err(error) => return Err(error),
        }
    }
    Ok(parts)
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::fmt::Write as _;

    #[test]
    fn overflow_keeps_each_class_and_its_methods_in_one_dex() {
        let mut sources = Vec::new();
        for descriptor in ["LB;", "LA;"] {
            let mut source = format!(".class public {descriptor}\n.super Ljava/lang/Object;\n");
            for index in 0..32_769 {
                writeln!(
                    source,
                    ".method public static native m{index}()V\n.end method"
                )
                .unwrap();
            }
            sources.push((descriptor.to_owned(), source));
        }
        let parts = assemble_parts(&sources).unwrap();
        assert_eq!(parts.len(), 2);
        for (part, name) in parts.iter().zip(["LA;", "LB;"]) {
            let classes = class_sources(part).unwrap();
            assert_eq!(classes.len(), 1);
            assert_eq!(classes[name].matches(".end method").count(), 32_769);
        }
    }
}
