use std::{fs, path::Path, process::Command};

fn assemble(source: &Path, output: &Path) -> std::process::Output {
    Command::new(env!("CARGO_BIN_EXE_fotok"))
        .arg("assemble-smali")
        .arg(source)
        .arg("--out")
        .arg(output)
        .output()
        .expect("run Rust assembler")
}

#[test]
fn assembles_surrogates_empty_annotations_and_long_jumps() {
    let dir = tempfile::tempdir().unwrap();
    let source = dir.path().join("Sample.smali");
    let output = dir.path().join("classes.dex");
    let body = format!(
        r#".class public Lexample/Sample;
.super Ljava/lang/Object;
.annotation runtime Lexample/Example;
    values = {{}}
.end annotation
.method public static run()V
    .registers 1
    const-string v0, "\ud800"
    goto :end
{}
    :end
    return-void
.end method
"#,
        "    nop\n".repeat(160)
    );
    fs::write(&source, &body).unwrap();
    let result = assemble(&source, &output);
    assert!(
        result.status.success(),
        "{}",
        String::from_utf8_lossy(&result.stderr)
    );
    let dex = fs::read(&output).unwrap();
    assert_eq!(&dex[..8], b"dex\n035\0");
    assert!(dex.windows(5).any(|s| s == [1, 0xed, 0xa0, 0x80, 0]));
    let map_offset = u32::from_le_bytes(dex[52..56].try_into().unwrap()) as usize;
    let count = u32::from_le_bytes(dex[map_offset..map_offset + 4].try_into().unwrap()) as usize;
    let code = dex[map_offset + 4..][..count * 12]
        .chunks_exact(12)
        .find(|entry| entry[..2] == 0x2001u16.to_le_bytes())
        .unwrap();
    let code_offset = u32::from_le_bytes(code[8..12].try_into().unwrap()) as usize;
    assert_eq!(&dex[code_offset + 20..code_offset + 24], &[0x29, 0, 162, 0]);

    let decoded = dir.path().join("decoded");
    let decode = || {
        Command::new(env!("CARGO_BIN_EXE_fotok"))
            .arg("disassemble-dex")
            .arg(&output)
            .arg("-o")
            .arg(&decoded)
            .output()
            .unwrap()
    };
    assert!(decode().status.success());
    let rebuilt = dir.path().join("rebuilt.dex");
    assert!(assemble(&decoded, &rebuilt).status.success());
    assert_eq!(fs::read(rebuilt).unwrap(), dex);
    // Publishing a second tree must preserve files already present in the destination.
    fs::write(decoded.join("keep"), b"keep").unwrap();
    assert!(!decode().status.success());
    assert_eq!(fs::read(decoded.join("keep")).unwrap(), b"keep");

    fs::write(&source, body.replace("goto :end", "goto :missing")).unwrap();
    assert!(!assemble(&source, &output).status.success());
    assert_eq!(fs::read(&output).unwrap(), dex);
}
