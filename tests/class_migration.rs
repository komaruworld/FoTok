use std::fs::{self, File};
use std::io::Write;
use std::path::Path;
use std::process::Command;

use serde_json::Value;
use zip::ZipWriter;
use zip::write::SimpleFileOptions;

#[test]
fn migration_preserves_hook_roles_and_rejects_incomplete_or_conflicting_input() {
    let root = Path::new(env!("CARGO_MANIFEST_DIR"));
    let work = std::env::temp_dir().join(format!("fotok-hook-migration-{}", std::process::id()));
    fs::create_dir(&work).unwrap();
    let source = work.join("source.json");
    let report = work.join("report.json");
    let output = work.join("profile.json");
    let mut profile: Value = serde_json::from_str(include_str!("../compat/48.0.4.json")).unwrap();
    let hooks: Value = serde_json::from_str(include_str!("../compat/48.0.4/hooks.json")).unwrap();
    let classes = profile["classes"].as_object().unwrap();
    let mut findings = serde_json::Map::new();
    let statuses = [
        "unoc_verified",
        "unique_constructor",
        "unique_linked_return",
    ];
    for (role, old) in classes.iter().chain(hooks.as_object().unwrap()) {
        if role == "photo_comment_like_v2" {
            continue;
        }
        let id = findings.len();
        findings.entry(old.as_str().unwrap()).or_insert_with(
            || serde_json::json!({"status": statuses[id % 3], "target": format!("Lnext/T{id};")}),
        );
    }
    let hook_only = hooks
        .as_object()
        .unwrap()
        .iter()
        .find(|(role, _)| !classes.contains_key(*role))
        .unwrap()
        .1
        .as_str()
        .unwrap();
    let shared = hooks
        .as_object()
        .unwrap()
        .keys()
        .find(|role| classes.contains_key(*role))
        .unwrap();
    let run = |input: &Value, matches: &serde_json::Map<String, Value>| {
        fs::write(&source, serde_json::to_vec(input).unwrap()).unwrap();
        fs::write(&report, serde_json::to_vec(matches).unwrap()).unwrap();
        Command::new("python3")
            .arg(root.join("scripts/migrate-classes.py"))
            .arg("--profile")
            .arg(&source)
            .arg("--fotok-report")
            .arg(&report)
            .args(["--to-version", "48.4.2", "--out"])
            .arg(&output)
            .output()
            .unwrap()
    };
    let result = run(&profile, &findings);
    assert!(
        result.status.success(),
        "{}",
        String::from_utf8_lossy(&result.stderr)
    );
    let migrated: Value = serde_json::from_slice(&fs::read(&output).unwrap()).unwrap();
    assert_eq!(migrated["bridge_adapter"], "48.4.2");
    assert_eq!(
        migrated["classes"].as_object().unwrap().len(),
        classes.len() - 1
    );
    assert!(migrated["classes"].get("photo_comment_like_v2").is_none());
    assert_eq!(
        migrated["hooks"].as_object().unwrap().len(),
        hooks.as_object().unwrap().len()
    );
    for (role, old) in hooks.as_object().unwrap() {
        assert_eq!(
            migrated["hooks"][role],
            findings[old.as_str().unwrap()]["target"]
        );
    }
    assert_eq!(migrated["classes"][shared], migrated["hooks"][shared]);
    fs::remove_file(&output).unwrap();

    profile["hooks"] = hooks.clone();
    let mut incomplete = findings.clone();
    incomplete.remove(hook_only);
    let missing = run(&profile, &incomplete);
    assert!(!missing.status.success());
    assert!(String::from_utf8_lossy(&missing.stderr).contains("no verified match"));
    assert!(!output.exists());
    profile["hooks"][shared] = Value::from("Lwrong/Owner;");
    let conflict = run(&profile, &findings);
    assert!(!conflict.status.success());
    assert!(String::from_utf8_lossy(&conflict.stderr).contains("hook and template disagree"));
    assert!(!output.exists());
    fs::remove_dir_all(work).unwrap();
}

#[test]
fn migrated_classes_drive_planning_and_patching() {
    let root = Path::new(env!("CARGO_MANIFEST_DIR"));
    let work = std::env::temp_dir().join(format!("fotok-class-migration-{}", std::process::id()));
    fs::create_dir(&work).unwrap();
    let profile = work.join("target.json");
    let base: Value = serde_json::from_str(include_str!("../compat/47.1.3.json")).unwrap();
    let mut verified = String::from("old\tnew\tscore\tstatus\treasons\n");
    for (role, old) in base["classes"].as_object().unwrap() {
        let old = old.as_str().unwrap();
        let new = match role.as_str() {
            "like_drawable" => "Lnext/Like$View;",
            "LX/0BVO;" => "Lnext/Message;",
            "LX/1I3c;" => "Lnext/MessageHelper;",
            _ => old,
        };
        verified.push_str(&format!("{old} (old.apk!classes.dex#1)\t{new} (new.apk!classes.dex#2)\t1.00\tMatched\tverified: exact class fingerprint\n"));
    }
    let report = work.join("verified.txt");
    fs::write(&report, &verified).unwrap();
    let mut migrate = Command::new("python3");
    migrate
        .arg(root.join("scripts/migrate-classes.py"))
        .arg("--report")
        .arg(&work)
        .args(["--to-version", "fixture", "--out"])
        .arg(&profile);
    let result = migrate.output().unwrap();
    assert!(
        result.status.success(),
        "{}",
        String::from_utf8_lossy(&result.stderr)
    );

    let apk = work.join("target.apk");
    let mut zip = ZipWriter::new(File::create(&apk).unwrap());
    zip.start_file("classes.dex", SimpleFileOptions::default())
        .unwrap();
    zip.write_all(b"Lnext/Like$View;").unwrap();
    zip.finish().unwrap();
    let plan = work.join("plan.json");
    let binary = env!("CARGO_BIN_EXE_fotok");
    let bridge = work.join("bridge");
    assert!(
        Command::new(binary)
            .env("FOTOK_CLASS_PROFILE", &profile)
            .args(["write-bridge-smali", "--dir"])
            .arg(&bridge)
            .status()
            .unwrap()
            .success()
    );
    let message =
        fs::read_to_string(bridge.join("dev/fotok/bridge/FoTokMessageJson.smali")).unwrap();
    assert!(message.contains("Lnext/Message;"));
    assert!(!message.contains("LX/0BVO;"));
    assert!(message.contains("\"next.MessageHelper\""));
    assert!(
        Command::new(binary)
            .env("FOTOK_CLASS_PROFILE", &profile)
            .args(["plan-apk-dex", "--apk"])
            .arg(apk)
            .arg("--out")
            .arg(&plan)
            .status()
            .unwrap()
            .success()
    );
    let plan: Value = serde_json::from_slice(&fs::read(plan).unwrap()).unwrap();
    assert_eq!(
        plan["dex_entries"][0]["signals"],
        serde_json::json!(["fotok-hooks"])
    );

    let smali = work.join("smali");
    fs::create_dir(&smali).unwrap();
    let host = smali.join("Like.smali");
    fs::write(
        &host,
        r#".class public Lnext/Like$View;
.super Landroid/widget/ImageView;
.method public onDraw(Landroid/graphics/Canvas;)V
    .registers 3
    :try_start_0
    invoke-super {p0, p1}, Landroid/widget/ImageView;->onDraw(Landroid/graphics/Canvas;)V
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_4} :catch_4
    return-void
    :catch_4
    move-exception v0
    throw v0
.end method
"#,
    )
    .unwrap();
    assert!(
        Command::new(binary)
            .env("FOTOK_CLASS_PROFILE", &profile)
            .args(["patch", "--external-bridge-dex", "--dir"])
            .arg(&work)
            .status()
            .unwrap()
            .success()
    );
    let patched = fs::read_to_string(host).unwrap();
    assert!(patched.contains("instance-of v0, v0, LX/00R6;"));
    assert!(patched.contains("FoTokAccentView;->beginLikeFrame("));
    assert_eq!(
        patched.matches("FoTokAccentView;->endLikeFrame(").count(),
        2
    );

    fs::remove_file(&profile).unwrap();
    verified.push_str("LX/09TD; (split.apk!classes.dex#1)\tLother/View; (new.apk!classes.dex#3)\t0.99\tMatched\tverified: duplicate\n");
    fs::write(report, verified).unwrap();
    let result = migrate.output().unwrap();
    assert!(!result.status.success());
    assert!(String::from_utf8_lossy(&result.stderr).contains("ambiguous verified match"));
    assert!(!profile.exists());
    let findings = work.join("findings.json");
    let mut matched = serde_json::Map::new();
    for descriptor in base["classes"].as_object().unwrap().values() {
        matched.insert(
            descriptor.as_str().unwrap().to_owned(),
            serde_json::json!({
                "status": "matched", "target": descriptor, "witnesses": 2
            }),
        );
    }
    let import = || {
        Command::new("python3")
            .arg(root.join("scripts/migrate-classes.py"))
            .arg("--fotok-report")
            .arg(&findings)
            .args(["--to-version", "fixture", "--out"])
            .arg(&profile)
            .output()
            .unwrap()
    };
    fs::write(&findings, serde_json::to_vec(&matched).unwrap()).unwrap();
    assert!(import().status.success());
    let imported: Value = serde_json::from_slice(&fs::read(&profile).unwrap()).unwrap();
    assert_eq!(imported["classes"], base["classes"]);
    fs::remove_file(&profile).unwrap();
    matched.values_mut().next().unwrap()["status"] = "conflicting_target".into();
    fs::write(findings.clone(), serde_json::to_vec(&matched).unwrap()).unwrap();
    assert!(!import().status.success());
    assert!(!profile.exists());
    fs::remove_dir_all(work).unwrap();
}
