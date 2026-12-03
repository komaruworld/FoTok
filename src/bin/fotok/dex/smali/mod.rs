#![forbid(unsafe_code)]

mod code;
mod decode;
pub(crate) use decode::disassemble;
mod opcodes;
mod pool;
mod syntax;
mod writer;

use anyhow::{Context, Result, ensure};
use std::{fs, io::Write, path::Path};

pub(crate) fn assemble(input: &Path, output: &Path) -> Result<()> {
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
    let mut symbols = pool::Symbols::default();
    let mut classes = Vec::new();
    for path in sources {
        let source = fs::read_to_string(&path)?;
        let class =
            syntax::parse(&source, &mut symbols).with_context(|| path.display().to_string())?;
        for method in &class.methods {
            code::collect(method, &mut symbols)
                .with_context(|| format!("{}: {}", path.display(), method.id.1))?;
        }
        classes.push(class);
    }
    let bytes = writer::write(classes, pool::Pools::new(symbols)?)?;
    let dir = output
        .parent()
        .filter(|p| !p.as_os_str().is_empty())
        .unwrap_or(Path::new("."));
    let mut temp = tempfile::NamedTempFile::new_in(dir)?;
    temp.write_all(&bytes)?;
    temp.persist(output)?;
    Ok(())
}
