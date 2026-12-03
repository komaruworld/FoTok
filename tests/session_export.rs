use std::{fs, path::Path, process::Command};

#[test]
fn session_export_is_packaged_and_remapped_for_each_supported_version() {
    let root = Path::new(env!("CARGO_MANIFEST_DIR"));
    let work = tempfile::tempdir().unwrap();
    for (version, token_manager) in [("47.1.3", "X.0742"), ("48.0.4", "X.07kS")] {
        let output = work.path().join(version);
        let result = Command::new(env!("CARGO_BIN_EXE_fotok"))
            .env(
                "FOTOK_CLASS_PROFILE",
                root.join(format!("compat/{version}.json")),
            )
            .args(["write-bridge-smali", "--obfuscate-fotok-functions", "--dir"])
            .arg(&output)
            .output()
            .unwrap();
        assert!(
            result.status.success(),
            "{}",
            String::from_utf8_lossy(&result.stderr)
        );

        let bridge = output.join("dev/fotok/bridge");
        let exporter = fs::read_to_string(bridge.join("FoTokSessionExport.smali")).unwrap();
        assert!(exporter.contains(&format!("\"{token_manager}\"")));
        if version == "48.0.4" {
            assert!(!exporter.contains("\"X.0742\""));
        }
        // Reflection field names and Android callbacks must survive method obfuscation.
        for field in ["LLLFF", "LLJJJ", "LIZ", "LIZIZ", "LIZJ"] {
            assert!(exporter.contains(&format!("\"{field}\"")));
        }
        assert!(exporter.contains(" onClick(Landroid/content/DialogInterface;I)V"));

        let notice = fs::read_to_string(bridge.join("FoTokTokenNotice.smali")).unwrap();
        assert!(notice.contains("AlertDialog$Builder;->setPositiveButton("));
        assert!(notice.contains("FoTokSessionExport;-><init>(Landroid/content/Context;)V"));

        let page = fs::read_to_string(bridge.join("FoTokSmartUi.smali")).unwrap();
        assert!(page.contains("FoTokTokenNotice;-><init>()V"));
        assert!(!page.contains("Пока недоступно"));

        let dex = work.path().join(format!("{version}.dex"));
        let result = Command::new(env!("CARGO_BIN_EXE_fotok"))
            .arg("assemble-smali")
            .arg(&output)
            .arg("--out")
            .arg(&dex)
            .output()
            .unwrap();
        assert!(
            result.status.success(),
            "{}",
            String::from_utf8_lossy(&result.stderr)
        );
        let bytes = fs::read(dex).unwrap();
        for descriptor in [
            "Ldev/fotok/bridge/FoTokSessionExport;",
            "Ldev/fotok/bridge/FoTokTokenNotice;",
            "android.content.extra.IS_SENSITIVE",
        ] {
            assert!(
                bytes
                    .windows(descriptor.len())
                    .any(|part| part == descriptor.as_bytes())
            );
        }
    }
}
