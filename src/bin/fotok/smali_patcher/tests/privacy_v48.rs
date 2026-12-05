use super::*;
use crate::dex::smali;
use crate::smali_patcher::transforms::PatchPipeline;

const FIXTURES: &[(&str, &str, usize, &[&str])] = &[
    (
        "activity_status_reporter",
        "X/0H2t.smali",
        2,
        &["LIZ(", "LIZIZ("],
    ),
    ("activity_status_fetcher", "X/0JDF.smali", 1, &["LIZIZ("]),
    (
        "activity_status_service",
        "com/ss/android/ugc/aweme/im/activity/status/sdk/core/ActivityStatusContainer.smali",
        1,
        &["LJIIJ("],
    ),
    ("read_receipt_single", "X/0GLU.smali", 1, &["LJIILJJIL("]),
    ("read_receipt_batch", "X/0mQT.smali", 1, &["LIZIZ("]),
    ("read_receipt_legacy", "X/0NgJ.smali", 1, &["LJIIJJI("]),
    (
        "typing_status_sender_timer",
        "com/ss/android/ugc/aweme/im/typingindicator/timer/TypingStatusSenderTimer.smali",
        1,
        &["LIZ("],
    ),
    (
        "typing_status_coroutine",
        "X/0mlG.smali",
        1,
        &["invokeSuspend("],
    ),
    (
        "story_view_api",
        "com/ss/android/ugc/aweme/story/api/StoryApi.smali",
        1,
        &["reportStoryViewed("],
    ),
    (
        "profile_view_reporter",
        "com/ss/android/ugc/profile/platform/base/viewmodel/ProfilePlatformViewModel.smali",
        1,
        &["wa3("],
    ),
];

fn fixture(name: &str) -> String {
    fs::read_to_string(
        std::path::Path::new(env!("CARGO_MANIFEST_DIR"))
            .join(format!("tests/fixtures/privacy/{name}_48_0_4.smali")),
    )
    .unwrap()
}

#[test]
fn privacy_v48_guards_assemble_and_preserve_local_operations() {
    let work = tempfile::tempdir().unwrap();
    let sources = work.path().join("sources");
    fs::create_dir(&sources).unwrap();
    for (name, path, count, guarded_methods) in FIXTURES {
        let source = fixture(name);
        let (patched, replacements) = patch_fotok_privacy_guards(&source).unwrap();
        assert_eq!(replacements, *count, "{name}");
        // Preserve the local helper methods alongside the guarded network calls.
        for method in source.split(".method ").skip(1) {
            let (body, _) = method.split_once(".end method").unwrap();
            let header = body.lines().next().unwrap();
            if !guarded_methods.iter().any(|name| header.contains(name)) {
                assert!(
                    patched.contains(&format!(".method {body}.end method")),
                    "changed {name}: {header}"
                );
            }
        }
        assert_eq!(
            patch_fotok_privacy_guards(&patched).unwrap(),
            (patched.clone(), 0)
        );
        let target = sources.join(path);
        fs::create_dir_all(target.parent().unwrap()).unwrap();
        fs::write(target, patched.as_bytes()).unwrap();
    }
    let dex = work.path().join("privacy.dex");
    smali::assemble(&sources, &dex).unwrap();
    let decoded = work.path().join("decoded");
    smali::disassemble(&dex, &decoded).unwrap();
    for (name, path, count, _) in FIXTURES {
        let source = fs::read_to_string(decoded.join(path)).unwrap();
        assert_eq!(
            source
                .matches("Ldev/fotok/bridge/FoTokPrivacy;->hide")
                .count(),
            *count,
            "{name}"
        );
        assert_eq!(patch_fotok_privacy_guards(&source).unwrap().1, 0, "{name}");
    }
}

#[test]
fn privacy_v48_fetch_disables_only_own_report_and_reporter_returns_valid_results() {
    let source = fixture("activity_status_fetcher");
    let (fetch, _) = patch_fotok_privacy_guards(&source).unwrap();
    assert!(fetch.contains("move/from16 p4, v0"));
    assert!(!fetch.contains("move/from16 p3, v0"));
    let guard = fetch.find("FoTokPrivacy;->hideActivityStatus()Z").unwrap();
    let network = fetch.find("LX/0H21;->LIZIZ(").unwrap();
    assert!(guard < network);
    let source = fixture("activity_status_reporter");
    let (reporter, _) = patch_fotok_privacy_guards(&source).unwrap();
    assert!(
        reporter
            .find("FoTokPrivacy;->hideActivityStatus()Z")
            .unwrap()
            < reporter.find("MethodIDManager;->push(I)Z").unwrap()
    );
    assert!(reporter.contains("invoke-direct {v0}, LX/0IBC;-><init>()V"));
    assert!(reporter.contains("invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V"));
    let source = fixture("read_receipt_single");
    let (single, _) = patch_fotok_privacy_guards(&source).unwrap();
    assert!(single.contains("const/4 v1, 0x1"));
    assert!(single.contains("invoke-direct {v0, v1, v2, v3, v4}, LX/0YbD;-><init>(ZLjava/lang/String;ILjava/lang/Exception;)V"));
}

#[test]
fn privacy_v48_dynamic_feature_installs_all_guards() {
    for (name, _, count, _) in FIXTURES {
        let result = PatchPipeline::dynamic_feature()
            .apply(&fixture(name))
            .unwrap();
        assert_eq!(result.replacements, *count, "{name}");
    }
}

#[test]
fn privacy_v48_rejects_drifted_network_contracts() {
    for (name, anchor) in [
        ("activity_status_fetcher", "LX/0H21;->LIZIZ("),
        ("activity_status_reporter", "LX/0H21;->LIZ("),
        ("activity_status_service", "LX/0Gem;->LJI("),
        ("read_receipt_single", "LX/0C11;->LLJJJ("),
        ("read_receipt_batch", "LX/0C11;->LLJJJ("),
        ("read_receipt_legacy", "LX/0G9R;->LJIIIZ("),
        ("typing_status_sender_timer", "LX/0GIS;->LIZ("),
        ("typing_status_coroutine", "LX/0F1z;->LIZ("),
        ("story_view_api", "IStoryApi;->reportStoryViewed("),
        (
            "profile_view_reporter",
            "ProfileViewerApiService;->reportView(",
        ),
    ] {
        let changed = fixture(name).replace(anchor, "Lchanged/API;->send(");
        assert!(patch_fotok_privacy_guards(&changed).is_err(), "{name}");
    }
}

#[test]
fn privacy_v48_typing_stops_before_scheduling_and_before_queued_work() {
    for (name, anchor, return_instruction) in [
        (
            "typing_status_sender_timer",
            "LX/0GIS;->LIZ()",
            "return-void",
        ),
        (
            "typing_status_coroutine",
            "LX/02oJ;->LIZ(",
            "return-object v0",
        ),
    ] {
        let source = fixture(name);
        let (patched, _) = patch_fotok_privacy_guards(&source).unwrap();
        let guard = patched.find("FoTokPrivacy;->hideTyping()Z").unwrap();
        let work = patched.find(anchor).unwrap();
        assert!(guard < work);
        assert!(patched[guard..work].contains(return_instruction));
    }
}

#[test]
fn privacy_v48_story_returns_success_after_annotations_before_network() {
    let source = fixture("story_view_api");
    let (patched, _) = patch_fotok_privacy_guards(&source).unwrap();
    let method = patched
        .split(".method public reportStoryViewed(")
        .nth(1)
        .unwrap();
    let method = method.split(".end method").next().unwrap();
    let guard = method.find("FoTokPrivacy;->hideStoryViews()Z").unwrap();
    assert!(method.rfind(".end annotation").unwrap() < guard);
    assert!(method.rfind(".end param").unwrap() < guard);
    let network = method.find("IStoryApi;->reportStoryViewed(").unwrap();
    assert!(guard < network);
    assert!(method[guard..network].contains("BaseResponse;-><init>()V"));
    assert!(method[guard..network].contains("LX/074S;->LJIL(Ljava/lang/Object;)LX/1Ryt;"));
    assert!(method[guard..network].contains("return-object v0"));
}

#[test]
fn privacy_v48_profile_skips_report_and_keeps_follow_state_updates() {
    let original = fixture("profile_view_reporter");
    let (patched, _) = patch_fotok_privacy_guards(&original).unwrap();
    let guard = patched.find("FoTokPrivacy;->hideProfileViews()Z").unwrap();
    let monitor = patched[guard..].find("monitor-enter v11").unwrap() + guard;
    let report = patched
        .find("ProfileViewerApiService;->reportView(")
        .unwrap();
    assert!(guard < monitor && monitor < report);
    assert!(patched[guard..monitor].contains("if-nez v7, :cond_1cb"));
    let original_tail = original.split_once("    :cond_1cb\n").unwrap().1;
    let patched_tail = patched.split_once("    :cond_1cb\n").unwrap().1;
    assert_eq!(patched_tail, original_tail);
    assert!(patched_tail.contains("User;->getFollowStatus()I"));
}
