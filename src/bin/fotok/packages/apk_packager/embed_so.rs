use std::path::PathBuf;

use anyhow::{Context, Result, bail};
use zip::CompressionMethod;

use super::validate_apk_paths;
use super::zip_rewrite::{ApkEntryReplacement, ReplacementContent, rewrite_apk_entries};

pub struct EmbedSoRequest {
    pub apk: PathBuf,
    pub so: PathBuf,
    pub abi_dir: String,
    pub out: PathBuf,
    pub lib_name: Option<String>,
}

pub struct EmbedSoResult {
    pub output_apk: PathBuf,
    pub apk_entry: String,
}

pub fn embed_so(request: EmbedSoRequest) -> Result<EmbedSoResult> {
    validate_request(&request)?;

    let lib_name = match request.lib_name {
        Some(name) => name,
        None => request
            .so
            .file_name()
            .and_then(|name| name.to_str())
            .context("could not derive .so filename")?
            .to_string(),
    };
    if !lib_name.starts_with("lib") || !lib_name.ends_with(".so") {
        bail!("library name must look like libname.so");
    }

    let apk_entry = format!("lib/{}/{}", request.abi_dir, lib_name);
    let replacement = ApkEntryReplacement {
        name: apk_entry.clone(),
        content: ReplacementContent::File(request.so),
        compression: CompressionMethod::Stored,
        unix_permissions: Some(0o755),
    };
    rewrite_apk_entries(&request.apk, &request.out, vec![replacement])?;

    Ok(EmbedSoResult {
        output_apk: request.out,
        apk_entry,
    })
}

fn validate_request(request: &EmbedSoRequest) -> Result<()> {
    validate_apk_paths(&request.apk, &request.out)?;
    if !request.so.is_file() {
        bail!("input .so does not exist: {}", request.so.display());
    }
    if request
        .so
        .extension()
        .is_none_or(|extension| extension != "so")
    {
        bail!("--so must point to a .so file");
    }
    Ok(())
}
