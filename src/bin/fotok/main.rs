mod args;
mod class_profile;
mod commands;
mod dex;
mod output;
mod packages;
mod project;
mod smali_patcher;
mod wallpaper;

use anyhow::Result;

fn main() -> Result<()> {
    let cli = args::parse();
    if let Some(path) = std::env::var_os("FOTOK_CLASS_PROFILE") {
        class_profile::load(std::path::Path::new(&path))?;
    }
    commands::run(cli)
}
