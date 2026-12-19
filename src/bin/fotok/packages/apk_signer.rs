use std::collections::BTreeMap;
use std::ffi::OsStr;
use std::fs::{self, File};
use std::io::Read;
use std::path::{Path, PathBuf};
use std::process::Command;
use std::time::{SystemTime, UNIX_EPOCH};

use anyhow::{Context, Result, bail};
use zip::ZipArchive;

type V1SignatureData = BTreeMap<String, Vec<u8>>;

pub struct SignApkRequest {
    pub apk: PathBuf,
    pub out: PathBuf,
    pub tmp_dir: PathBuf,
    pub zipalign_bin: PathBuf,
    pub apksigner_bin: PathBuf,
    pub keystore: PathBuf,
    pub key_alias: String,
    pub storepass: String,
    pub keypass: String,
    pub min_sdk: u32,
    pub verify_min_sdk: u32,
    pub v1_signing_enabled: bool,
    pub keep_original_v1_signature: bool,
}

pub fn sign_apk(request: SignApkRequest) -> Result<PathBuf> {
    validate_signing_options(&request)?;
    fs::create_dir_all(&request.tmp_dir)
        .with_context(|| format!("create temp directory {}", request.tmp_dir.display()))?;
    if let Some(parent) = request.out.parent() {
        fs::create_dir_all(parent)
            .with_context(|| format!("create output directory {}", parent.display()))?;
    }

    let aligned_apk = unique_temp_path(&request.tmp_dir, "aligned", "apk")?;
    let signed_apk = unique_temp_path(&request.tmp_dir, "signed", "apk")?;
    let original_v1_signature = request
        .keep_original_v1_signature
        .then(|| read_v1_signature_data(&request.apk))
        .transpose()?;
    let result = sign_apk_with_temps(
        &request,
        &aligned_apk,
        &signed_apk,
        original_v1_signature.as_ref(),
    );

    let _ = fs::remove_file(&aligned_apk);
    if result.is_err() {
        let _ = fs::remove_file(&signed_apk);
    }
    result
}

fn sign_apk_with_temps(
    request: &SignApkRequest,
    aligned_apk: &Path,
    signed_apk: &Path,
    original_v1_signature: Option<&V1SignatureData>,
) -> Result<PathBuf> {
    run_command(
        Command::new(&request.zipalign_bin)
            .args(["-P", "16"])
            .arg("-f")
            .arg("4")
            .arg(&request.apk)
            .arg(aligned_apk),
        "zipalign APK",
    )?;

    run_command(
        &mut build_apksigner_command(request, aligned_apk, signed_apk),
        "sign APK",
    )?;

    if let Some(expected) = original_v1_signature {
        verify_v1_signature_data(signed_apk, expected)?;
    }

    run_command(
        Command::new(&request.apksigner_bin)
            .arg("verify")
            .arg("--min-sdk-version")
            .arg(request.verify_min_sdk.to_string())
            .arg("-v")
            .arg(signed_apk),
        "verify signed APK",
    )?;

    fs::rename(signed_apk, &request.out)
        .with_context(|| format!("move signed APK to {}", request.out.display()))?;
    Ok(request.out.clone())
}

fn validate_signing_options(request: &SignApkRequest) -> Result<()> {
    if request.keep_original_v1_signature && request.v1_signing_enabled {
        bail!("keeping the original V1 signature cannot be combined with new V1 signing");
    }
    if request.keep_original_v1_signature && request.verify_min_sdk < 24 {
        bail!("keeping the original V1 signature requires verify-min-sdk 24 or newer");
    }
    Ok(())
}

fn build_apksigner_command(
    request: &SignApkRequest,
    aligned_apk: &Path,
    signed_apk: &Path,
) -> Command {
    let mut command = Command::new(&request.apksigner_bin);
    command.arg("sign");
    if request.keep_original_v1_signature {
        command.arg("--append-signature");
    }
    command
        .arg("--ks")
        .arg(&request.keystore)
        .arg("--ks-pass")
        .arg(format!("pass:{}", request.storepass))
        .arg("--key-pass")
        .arg(format!("pass:{}", request.keypass))
        .arg("--ks-key-alias")
        .arg(&request.key_alias)
        .arg("--min-sdk-version")
        .arg(request.min_sdk.to_string())
        .arg("--v1-signing-enabled")
        .arg(if request.v1_signing_enabled {
            "true"
        } else {
            "false"
        })
        .arg("--v2-signing-enabled")
        .arg("true")
        .arg("--v3-signing-enabled")
        .arg("true")
        .arg("--out")
        .arg(signed_apk)
        .arg(aligned_apk);
    command
}

fn read_v1_signature_data(apk: &Path) -> Result<V1SignatureData> {
    let input = File::open(apk).with_context(|| format!("open APK {}", apk.display()))?;
    let mut archive = ZipArchive::new(input)
        .with_context(|| format!("read APK as ZIP archive {}", apk.display()))?;
    let mut signature_data = V1SignatureData::new();

    for index in 0..archive.len() {
        let mut entry = archive.by_index(index)?;
        let name = entry.name().to_string();
        if !is_v1_signature_entry(&name) {
            continue;
        }

        let mut content = Vec::new();
        entry
            .read_to_end(&mut content)
            .with_context(|| format!("read V1 signature entry {name}"))?;
        if signature_data.insert(name.clone(), content).is_some() {
            bail!("APK contains duplicate V1 signature entry {name}");
        }
    }

    validate_v1_signature_data(apk, &signature_data)?;
    Ok(signature_data)
}

fn validate_v1_signature_data(apk: &Path, signature_data: &V1SignatureData) -> Result<()> {
    let has_manifest = signature_data
        .keys()
        .any(|name| name.eq_ignore_ascii_case("META-INF/MANIFEST.MF"));
    let has_signature_file = signature_data
        .keys()
        .any(|name| has_v1_extension(name, &["SF"]));
    let has_signature_block = signature_data
        .keys()
        .any(|name| has_v1_extension(name, &["RSA", "DSA", "EC"]));

    if !has_manifest || !has_signature_file || !has_signature_block {
        bail!(
            "APK {} does not contain complete original V1 signature data",
            apk.display()
        );
    }
    Ok(())
}

fn verify_v1_signature_data(apk: &Path, expected: &V1SignatureData) -> Result<()> {
    let actual = read_v1_signature_data(apk)?;
    if actual != *expected {
        bail!(
            "apksigner did not preserve original V1 signature data in {}",
            apk.display()
        );
    }
    Ok(())
}

fn is_v1_signature_entry(name: &str) -> bool {
    if name.eq_ignore_ascii_case("META-INF/MANIFEST.MF") {
        return true;
    }
    has_v1_extension(name, &["SF", "RSA", "DSA", "EC"])
}

fn has_v1_extension(name: &str, extensions: &[&str]) -> bool {
    let Some(relative_name) = name.strip_prefix("META-INF/") else {
        return false;
    };
    if relative_name.contains('/') {
        return false;
    }
    let Some((_, extension)) = relative_name.rsplit_once('.') else {
        return false;
    };
    extensions
        .iter()
        .any(|candidate| extension.eq_ignore_ascii_case(candidate))
}

fn run_command(command: &mut Command, description: &str) -> Result<()> {
    let program = command.get_program().to_owned();
    let status = command
        .status()
        .with_context(|| format!("run {description} command {}", display_os(&program)))?;
    if !status.success() {
        bail!("{description} failed with {status}");
    }
    Ok(())
}

fn unique_temp_path(dir: &Path, prefix: &str, extension: &str) -> Result<PathBuf> {
    let timestamp = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .context("system clock is before unix epoch")?
        .as_nanos();
    let file_name = format!("{prefix}-{}-{timestamp}.{extension}", std::process::id());
    Ok(dir.join(file_name))
}

fn display_os(value: &OsStr) -> String {
    value.to_string_lossy().into_owned()
}

#[cfg(test)]
mod tests {
    use std::fs;
    use std::io::Write;
    use std::path::{Path, PathBuf};
    use std::time::{SystemTime, UNIX_EPOCH};

    use zip::ZipWriter;
    use zip::write::SimpleFileOptions;

    use super::{SignApkRequest, build_apksigner_command, read_v1_signature_data};

    #[test]
    fn reads_complete_original_v1_signature_data() {
        let test_dir = temp_dir("fotok-v1-signature");
        fs::create_dir_all(&test_dir).expect("create test directory");
        let apk = test_dir.join("input.apk");
        write_apk(
            &apk,
            &[
                ("classes.dex", b"dex"),
                ("META-INF/MANIFEST.MF", b"manifest"),
                ("META-INF/BNDLTOOL.SF", b"signature-file"),
                ("META-INF/BNDLTOOL.RSA", b"signature-block"),
                ("META-INF/services/example", b"service"),
            ],
        );

        let signature_data = read_v1_signature_data(&apk).expect("read V1 signature data");

        assert_eq!(signature_data.len(), 3);
        assert_eq!(signature_data["META-INF/MANIFEST.MF"], b"manifest");
        assert_eq!(signature_data["META-INF/BNDLTOOL.SF"], b"signature-file");
        assert_eq!(signature_data["META-INF/BNDLTOOL.RSA"], b"signature-block");
        fs::remove_dir_all(test_dir).ok();
    }

    #[test]
    fn rejects_incomplete_original_v1_signature_data() {
        let test_dir = temp_dir("fotok-incomplete-v1-signature");
        fs::create_dir_all(&test_dir).expect("create test directory");
        let apk = test_dir.join("input.apk");
        write_apk(
            &apk,
            &[
                ("META-INF/MANIFEST.MF", b"manifest"),
                ("META-INF/BNDLTOOL.SF", b"signature-file"),
            ],
        );

        let error = read_v1_signature_data(&apk).expect_err("reject missing signature block");

        assert!(error.to_string().contains("does not contain complete"));
        fs::remove_dir_all(test_dir).ok();
    }

    #[test]
    fn appends_signature_when_original_v1_data_must_be_kept() {
        let request = test_request(true);
        let command =
            build_apksigner_command(&request, Path::new("aligned.apk"), Path::new("signed.apk"));
        let arguments = command
            .get_args()
            .map(|argument| argument.to_string_lossy().into_owned())
            .collect::<Vec<_>>();

        assert!(
            arguments
                .iter()
                .any(|argument| argument == "--append-signature")
        );
        assert!(arguments.windows(2).any(|arguments| {
            arguments == ["--v1-signing-enabled".to_string(), "false".to_string()]
        }));
    }

    fn test_request(keep_original_v1_signature: bool) -> SignApkRequest {
        SignApkRequest {
            apk: PathBuf::from("input.apk"),
            out: PathBuf::from("output.apk"),
            tmp_dir: PathBuf::from("tmp"),
            zipalign_bin: PathBuf::from("zipalign"),
            apksigner_bin: PathBuf::from("apksigner"),
            keystore: PathBuf::from("key.jks"),
            key_alias: "key".to_string(),
            storepass: "storepass".to_string(),
            keypass: "keypass".to_string(),
            min_sdk: 21,
            verify_min_sdk: 24,
            v1_signing_enabled: false,
            keep_original_v1_signature,
        }
    }

    fn write_apk(path: &Path, entries: &[(&str, &[u8])]) {
        let file = fs::File::create(path).expect("create test APK");
        let mut writer = ZipWriter::new(file);
        for (name, content) in entries {
            writer
                .start_file(*name, SimpleFileOptions::default())
                .expect("start APK entry");
            writer.write_all(content).expect("write APK entry");
        }
        writer.finish().expect("finish test APK");
    }

    fn temp_dir(prefix: &str) -> PathBuf {
        let nonce = SystemTime::now()
            .duration_since(UNIX_EPOCH)
            .expect("system time")
            .as_nanos();
        std::env::temp_dir().join(format!("{prefix}-{nonce}"))
    }
}
