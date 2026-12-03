use std::path::PathBuf;

use anyhow::{Result, bail};

pub(crate) fn root() -> Result<PathBuf> {
    let cwd = std::env::current_dir()?;
    let executable = std::env::current_exe()?;
    for start in [&cwd, &executable] {
        for dir in start.ancestors() {
            if dir.join("scripts/build.sh").is_file() && dir.join("compat/47.1.3.json").is_file() {
                return Ok(dir.to_owned());
            }
        }
    }
    bail!("run this command from a FoTok checkout")
}
