use std::fs::{self, File};
use std::io::Write;
use std::path::Path;
use std::process::Command;

use serde_json::Value;
use zip::ZipWriter;
use zip::write::SimpleFileOptions;

const MODELS: &[(&str, &str)] = &[
    ("GetStickerResp", "getStickers"),
    ("GetStickerFavoritesResp", "getStickers"),
    ("GetStickerSetsResp", "getStickerSets"),
    ("PopularStickerListResponseV2", "getStickerList"),
    ("PhotoCommentStickerOnVideoResponse", "getStickers"),
];

fn run(command: &mut Command) {
    let output = command.output().unwrap();
    assert!(
        output.status.success(),
        "{command:?}\n{}\n{}",
        String::from_utf8_lossy(&output.stdout),
        String::from_utf8_lossy(&output.stderr)
    );
}

fn cli(version: &str) -> Command {
    let mut command = Command::new(env!("CARGO_BIN_EXE_fotok"));
    command.env(
        "FOTOK_CLASS_PROFILE",
        Path::new(env!("CARGO_MANIFEST_DIR")).join(format!("compat/{version}.json")),
    );
    command
}

#[test]
fn sticker_metadata_hooks_preserve_getters_in_base_and_dynamic_dex() {
    let work = tempfile::tempdir().unwrap();
    for version in ["47.1.3", "48.0.4"] {
        for dynamic in [false, true] {
            let directory = work.path().join(format!("{version}-{dynamic}"));
            let smali = directory.join("smali");
            fs::create_dir_all(&smali).unwrap();
            let mut fixtures = Vec::new();
            for (model, getter) in MODELS.iter().chain(&[("UnrelatedResp", "getStickers")]) {
                let class = format!("Lcom/ss/android/ugc/aweme/im/sticker/api/model/{model};");
                // High registers require invoke-static/range, with no register changes.
                let source = format!(
                    ".class public final {class}
.super Ljava/lang/Object;
.field public final stickers:Ljava/util/List;
.method public final {getter}()Ljava/util/List;
    .registers 21
    move-object/from16 v1, p0
    iget-object v0, v1, {class}->stickers:Ljava/util/List;
    move-object/from16 v19, v0
    return-object v19
.end method
"
                );
                let path = smali.join(format!("{model}.smali"));
                fs::write(&path, &source).unwrap();
                fixtures.push((path, source, *model != "UnrelatedResp"));
            }
            let mut patch = cli(version);
            patch
                .args(["patch", "--external-bridge-dex", "--dir"])
                .arg(&directory);
            if dynamic {
                patch.arg("--dynamic-feature");
            }
            run(&mut patch);
            let call = "    invoke-static/range {v19 .. v19}, Ldev/fotok/bridge/FoTokStickerOriginal;->remember(Ljava/util/List;)V\n\n";
            for (path, source, expected) in &fixtures {
                let patched = fs::read_to_string(path).unwrap();
                assert_eq!(patched.matches(call).count(), usize::from(*expected));
                assert_eq!(patched.replace(call, ""), *source);
            }
            run(&mut patch);
            for (path, _, expected) in &fixtures {
                assert_eq!(
                    fs::read_to_string(path).unwrap().matches(call).count(),
                    usize::from(*expected)
                );
            }
            run(cli(version)
                .arg("assemble-smali")
                .arg(&smali)
                .arg("--out")
                .arg(directory.join("patched.dex")));
        }
    }
}

#[test]
fn sticker_response_models_trigger_dex_planning() {
    let work = tempfile::tempdir().unwrap();
    let apk = work.path().join("models.apk");
    let mut zip = ZipWriter::new(File::create(&apk).unwrap());
    for (index, (model, _)) in MODELS.iter().enumerate() {
        let name = if index == 0 {
            "classes.dex".to_owned()
        } else {
            format!("classes{}.dex", index + 1)
        };
        zip.start_file(name, SimpleFileOptions::default()).unwrap();
        write!(
            zip,
            "Lcom/ss/android/ugc/aweme/im/sticker/api/model/{model};"
        )
        .unwrap();
    }
    zip.finish().unwrap();
    for version in ["47.1.3", "48.0.4"] {
        let plan = work.path().join(format!("{version}.json"));
        run(cli(version)
            .args(["plan-apk-dex", "--apk"])
            .arg(&apk)
            .arg("--out")
            .arg(&plan));
        let plan: Value = serde_json::from_slice(&fs::read(plan).unwrap()).unwrap();
        let entries = plan["dex_entries"].as_array().unwrap();
        assert_eq!(entries.len(), MODELS.len());
        for entry in entries {
            assert!(
                entry["signals"]
                    .as_array()
                    .unwrap()
                    .contains(&Value::from("comment-sticker-download"))
            );
        }
    }
}

#[test]
fn original_photo_bridge_assembles_and_obfuscates_consistently_for_both_versions() {
    let work = tempfile::tempdir().unwrap();
    let reference = regex::Regex::new(r"FoTokStickerOriginal;->([^\s]+\([^\s]+)").unwrap();
    for version in ["47.1.3", "48.0.4"] {
        let output = work.path().join(version);
        run(cli(version)
            .args(["write-bridge-smali", "--obfuscate-fotok-functions", "--dir"])
            .arg(&output));
        let bridge = output.join("dev/fotok/bridge");
        let original = fs::read_to_string(bridge.join("FoTokStickerOriginal.smali")).unwrap();
        for member in [
            "stickerBase",
            "photoCommentStickerItem",
            "commentId",
            "videoId",
            "createBuilder",
            "postBody",
        ] {
            assert!(original.contains(&format!("\"{member}\"")));
        }
        for file in [
            "FoTokStickerDownloadTask.smali",
            "FoTokStickerDownloader.smali",
        ] {
            let source = fs::read_to_string(bridge.join(file)).unwrap();
            let calls: Vec<_> = reference.captures_iter(&source).collect();
            assert!(!calls.is_empty());
            for call in calls {
                assert!(original.lines().any(|line| line.starts_with(".method ")
                    && line.ends_with(&format!(" {}", &call[1]))));
            }
        }
        run(cli(version)
            .arg("assemble-smali")
            .arg(&output)
            .arg("--out")
            .arg(work.path().join(format!("{version}.dex"))));
    }
}
