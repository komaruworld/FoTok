use std::{fs, path::Path, process::Command};

#[test]
fn bridge_implements_current_rss_and_settings_contracts() {
    let root = Path::new(env!("CARGO_MANIFEST_DIR"));
    let work = tempfile::tempdir().unwrap();
    let result = Command::new(env!("CARGO_BIN_EXE_fotok"))
        .env("FOTOK_CLASS_PROFILE", root.join("compat/48.0.4.json"))
        .args(["write-bridge-smali", "--dir"])
        .arg(work.path())
        .output()
        .unwrap();
    assert!(
        result.status.success(),
        "{}",
        String::from_utf8_lossy(&result.stderr)
    );
    for (bridge, contract) in [
        ("FoTokRssFakeMsgProtocol", "FakeMsgProtocol"),
        ("FoTokSettingsCellState", "SettingsCell"),
    ] {
        let source =
            fs::read_to_string(work.path().join(format!("dev/fotok/bridge/{bridge}.smali")))
                .unwrap();
        let interface =
            fs::read_to_string(root.join(format!("tests/fixtures/compat48/{contract}.smali")))
                .unwrap();
        for method in interface
            .lines()
            .filter_map(|line| line.strip_prefix(".method public abstract "))
        {
            assert!(
                source.contains(&format!(".method public {method}\n")),
                "{bridge} must implement {method}"
            );
        }
    }
}
