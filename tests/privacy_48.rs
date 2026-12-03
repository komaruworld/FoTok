use std::{fs, path::Path, process::Command};

#[test]
fn privacy_48_profile_skips_reused_legacy_names_and_patches_current_hosts() {
    let root = Path::new(env!("CARGO_MANIFEST_DIR"));
    let work = tempfile::tempdir().unwrap();
    let smali = work.path().join("smali");
    fs::create_dir(&smali).unwrap();
    let fixtures = [
        ("reused_story_class", "07e2.smali"),
        (
            "typing_status_sender_timer",
            "TypingStatusSenderTimer.smali",
        ),
        ("story_view_api", "StoryApi.smali"),
        ("profile_view_reporter", "ProfilePlatformViewModel.smali"),
    ];
    for (fixture, target) in fixtures {
        fs::copy(
            root.join(format!("tests/fixtures/privacy/{fixture}_48_0_4.smali")),
            smali.join(target),
        )
        .unwrap();
    }
    let unrelated = fs::read(smali.join("07e2.smali")).unwrap();
    for _ in 0..2 {
        let output = Command::new(env!("CARGO_BIN_EXE_fotok"))
            .env("FOTOK_CLASS_PROFILE", root.join("compat/48.0.4.json"))
            .args(["patch", "--external-bridge-dex", "--dir"])
            .arg(work.path())
            .output()
            .unwrap();
        assert!(
            output.status.success(),
            "{}",
            String::from_utf8_lossy(&output.stderr)
        );
    }
    assert_eq!(fs::read(smali.join("07e2.smali")).unwrap(), unrelated);
    for (_, target) in &fixtures[1..] {
        let patched = fs::read_to_string(smali.join(target)).unwrap();
        assert_eq!(
            patched
                .matches("Ldev/fotok/bridge/FoTokPrivacy;->hide")
                .count(),
            1
        );
    }
}

#[test]
fn full_48_patch_maps_inserted_feed_context_and_is_idempotent() {
    let root = Path::new(env!("CARGO_MANIFEST_DIR"));
    let work = tempfile::tempdir().unwrap();
    let smali = work.path().join("smali");
    fs::create_dir(&smali).unwrap();
    let host = smali.join("VideoFavoriteVM.smali");
    fs::write(&host, ".class public final Lcom/ss/android/ugc/aweme/feed/favorite/VideoFavoriteVM;\n.super Ljava/lang/Object;\n.method public final getZeroNumReplaceString()Ljava/lang/String;\n    .registers 2\n    const-string v0, \"0\"\n    return-object v0\n.end method\n").unwrap();
    let mut previous = None;
    for _ in 0..2 {
        let output = Command::new(env!("CARGO_BIN_EXE_fotok"))
            .env("FOTOK_CLASS_PROFILE", root.join("compat/48.0.4.json"))
            .args(["patch", "--external-bridge-dex", "--dir"])
            .arg(work.path())
            .output()
            .unwrap();
        assert!(
            output.status.success(),
            "{}",
            String::from_utf8_lossy(&output.stderr)
        );
        let patched = fs::read_to_string(&host).unwrap();
        assert!(patched.contains("LX/02rM;->LIZ()Landroid/content/Context;"));
        assert!(!patched.contains("LX/02pM;->LIZ()"));
        if let Some(previous) = previous {
            assert_eq!(patched, previous);
        }
        previous = Some(patched);
    }
}
