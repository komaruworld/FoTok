use std::fs;
use std::process::Command;

#[test]
fn patch_writes_requested_summary_with_default_options() {
    let root = std::env::temp_dir().join(format!("fotok-cli-summary-{}", std::process::id()));
    fs::create_dir(&root).expect("create test directory");
    fs::create_dir(root.join("smali")).expect("create empty smali root");
    let summary = root.join("summary.tsv");
    let status = Command::new(env!("CARGO_BIN_EXE_fotok"))
        .arg("patch")
        .arg("--dir")
        .arg(&root)
        .arg("--summary-file")
        .arg(&summary)
        .status()
        .expect("run fotok patch");

    assert!(status.success());
    assert_eq!(
        fs::read_to_string(summary).expect("read summary"),
        "smali\t0\n"
    );
    fs::remove_dir_all(root).expect("remove test directory");
}
