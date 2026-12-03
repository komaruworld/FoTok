use super::*;

const ACTIVITY_FIXTURE: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/tests/fixtures/privacy/activity_status_reporter_46_2_3.smali"
));
const ACTIVITY_FETCH_FIXTURE: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/tests/fixtures/privacy/activity_status_fetcher_46_2_3.smali"
));
const ACTIVITY_SERVICE_FIXTURE: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/tests/fixtures/privacy/activity_status_service_46_2_3.smali"
));
const TYPING_FIXTURE: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/tests/fixtures/privacy/typing_status_sender_timer_46_2_3.smali"
));
const STORY_FIXTURE: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/tests/fixtures/privacy/story_view_reporter_46_2_3.smali"
));
const PROFILE_FIXTURE: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/tests/fixtures/privacy/profile_view_reporter_46_9_3.smali"
));
const READ_BATCH_FIXTURE: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/tests/fixtures/privacy/read_receipt_batch_46_2_3.smali"
));
const READ_SINGLE_FIXTURE: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/tests/fixtures/privacy/read_receipt_single_46_2_3.smali"
));
const READ_LEGACY_FIXTURE: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/tests/fixtures/privacy/read_receipt_legacy_46_2_3.smali"
));

#[test]
fn privacy_guard_blocks_only_story_view_report_in_46_2_3() {
    let (patched, replacements) =
        patch_fotok_privacy_guards(STORY_FIXTURE).expect("patch story-view reporter");

    assert_eq!(replacements, 1);
    assert_eq!(
        patched.matches("FoTokPrivacy;->hideStoryViews()Z").count(),
        1
    );
    let guard_index = patched
        .find("FoTokPrivacy;->hideStoryViews()Z")
        .expect("story-view privacy guard");
    let report_index = patched
        .find("StoryApi;->reportStoryViewed(")
        .expect("stock story-view report");
    let local_label_index = patched
        .find("    :fotok_privacy_story_views_local\n")
        .expect("story-view local-state continuation");
    let local_state_index = patched
        .find("LX/07e4;->LIZ()Z")
        .expect("stock story local-state check");
    let local_runnable_index = patched
        .find("LX/0PUh;")
        .expect("stock story local-state runnable");
    assert!(guard_index < report_index);
    assert!(report_index < local_label_index);
    assert!(local_label_index < local_state_index);
    assert!(local_state_index < local_runnable_index);
    assert!(patched.contains("if-nez v0, :fotok_privacy_story_views_local"));

    let local_state_method = patched
        .split(".method public final LIZLLL(")
        .nth(1)
        .expect("story local-state method");
    assert!(!local_state_method.contains("FoTokPrivacy"));

    let (patched_again, second_replacements) =
        patch_fotok_privacy_guards(&patched).expect("patch story-view reporter twice");
    assert_eq!(second_replacements, 0);
    assert_eq!(patched_again, patched);
}

#[test]
fn privacy_guard_skips_only_profile_view_report_in_46_2_3() {
    let (patched, replacements) =
        patch_fotok_privacy_guards(PROFILE_FIXTURE).expect("patch profile-view reporter");

    assert_eq!(replacements, 1);
    assert_eq!(
        patched
            .matches("FoTokPrivacy;->hideProfileViews()Z")
            .count(),
        1
    );
    let setting_index = patched
        .find("const-string v7, \"profile_view_history\"")
        .expect("stock profile-view setting");
    let guard_index = patched
        .find("FoTokPrivacy;->hideProfileViews()Z")
        .expect("profile-view privacy guard");
    let report_index = patched
        .find("ProfileViewerApiService;->reportView(")
        .expect("stock profile-view report");
    let continuation_index = patched
        .find("    :cond_1c9\n")
        .expect("profile continuation");
    assert!(setting_index < guard_index);
    assert!(guard_index < report_index);
    assert!(report_index < continuation_index);
    assert!(patched.contains(concat!(
        "invoke-static {}, Ldev/fotok/bridge/FoTokPrivacy;->hideProfileViews()Z\n\n",
        "    move-result v7\n\n",
        "    if-nez v7, :cond_1c9"
    )));
    assert!(patched[continuation_index..].contains("User;->getFollowStatus()I"));

    let (patched_again, second_replacements) =
        patch_fotok_privacy_guards(&patched).expect("patch profile-view reporter twice");
    assert_eq!(second_replacements, 0);
    assert_eq!(patched_again, patched);
}

#[test]
fn privacy_guard_fails_closed_when_profile_view_anchor_drifts() {
    let input = PROFILE_FIXTURE.replace("if-ne v7, v2, :cond_1c9", "if-ne v13, v12, :cond_188");

    let error = patch_fotok_privacy_guards(&input).expect_err("reject drifted profile reporter");

    assert!(
        error
            .to_string()
            .contains("profile-view insertion anchor matched 0 times, expected 1")
    );
}

#[test]
fn privacy_guard_rejects_partial_profile_view_hook() {
    let input = PROFILE_FIXTURE.replace(
        "    sget-object v7, LX/11By;->LIZ:LX/02nn;",
        concat!(
            "    # FOTOK_PRIVACY_HIDE_PROFILE_VIEWS\n",
            "    sget-object v7, LX/11By;->LIZ:LX/02nn;"
        ),
    );

    let error = patch_fotok_privacy_guards(&input).expect_err("reject partial profile hook");

    assert!(
        error
            .to_string()
            .contains("partial or misplaced privacy guard")
    );
}

#[test]
fn privacy_guard_blocks_only_typing_start_in_46_2_3() {
    let (patched, replacements) =
        patch_fotok_privacy_guards(TYPING_FIXTURE).expect("patch typing-status sender");

    assert_eq!(replacements, 1);
    assert_eq!(patched.matches("FoTokPrivacy;->hideTyping()Z").count(), 1);
    let guard_index = patched
        .find("FoTokPrivacy;->hideTyping()Z")
        .expect("typing privacy guard");
    let stock_index = patched
        .find("LX/0CAt;->LIZ()LX/0CAl;")
        .expect("stock typing sender entry");
    assert!(guard_index < stock_index);
    assert!(patched.contains("if-eqz v0, :fotok_privacy_typing_continue\n\n    return-void"));

    let stop_method = patched
        .split(".method public final LIZIZ(Ljava/lang/String;)V")
        .nth(1)
        .expect("typing stop method");
    assert!(!stop_method.contains("FoTokPrivacy"));

    let (patched_again, second_replacements) =
        patch_fotok_privacy_guards(&patched).expect("patch typing-status sender twice");
    assert_eq!(second_replacements, 0);
    assert_eq!(patched_again, patched);
}

#[test]
fn privacy_guard_recognizes_typing_hook_when_marker_was_stripped() {
    let (patched, _) =
        patch_fotok_privacy_guards(TYPING_FIXTURE).expect("patch typing-status sender");
    let without_marker = patched.replace("    # FOTOK_PRIVACY_HIDE_TYPING\n", "");

    let (patched_again, replacements) =
        patch_fotok_privacy_guards(&without_marker).expect("recognize semantic typing-status hook");

    assert_eq!(replacements, 0);
    assert_eq!(patched_again, without_marker);
}

#[test]
fn privacy_guard_returns_non_null_activity_result_before_instrumentation() {
    let (patched, replacements) =
        patch_fotok_privacy_guards(ACTIVITY_FIXTURE).expect("patch activity-status reporter");

    assert_eq!(replacements, 2);
    assert_eq!(
        patched
            .matches("FoTokPrivacy;->hideActivityStatus()Z")
            .count(),
        2
    );
    let guard_index = patched
        .find("FoTokPrivacy;->hideActivityStatus()Z")
        .expect("activity privacy guard");
    let instrumentation_index = patched
        .find("MethodIDManager;->LJI(I)Z")
        .expect("stock activity instrumentation entry");
    assert!(guard_index < instrumentation_index);
    assert!(patched.contains(concat!(
        "if-eqz v0, :fotok_privacy_activity_status_continue\n\n",
        "    new-instance v0, LX/0CwS;\n\n",
        "    invoke-direct {v0}, LX/0CwS;-><init>()V\n\n",
        "    return-object v0"
    )));
    assert!(patched.contains(concat!(
        "if-eqz v0, :fotok_privacy_activity_network_continue\n\n",
        "    new-instance v0, Ljava/util/ArrayList;\n\n",
        "    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V\n\n",
        "    return-object v0"
    )));
    let network_method = patched
        .split(concat!(
            ".method public final LIZIZ(Ljava/lang/String;Ljava/lang/Integer;",
            "Ljava/lang/String;LX/03Vg;)Ljava/lang/Object;"
        ))
        .nth(1)
        .expect("activity network method");
    let network_guard_index = network_method
        .find("FoTokPrivacy;->hideActivityStatus()Z")
        .expect("activity network privacy guard");
    let network_call_index = network_method
        .find("LX/0COs;->LIZIZ(")
        .expect("activity network report");
    assert!(network_guard_index < network_call_index);

    let annotation_end = patched
        .find("    .end annotation")
        .expect("activity method annotation");
    assert!(annotation_end < guard_index);

    let (patched_again, second_replacements) =
        patch_fotok_privacy_guards(&patched).expect("patch activity-status reporter twice");
    assert_eq!(second_replacements, 0);
    assert_eq!(patched_again, patched);
}

#[test]
fn privacy_guard_keeps_status_fetch_but_disables_fetch_as_report() {
    let (patched, replacements) =
        patch_fotok_privacy_guards(ACTIVITY_FETCH_FIXTURE).expect("patch activity-status fetcher");

    assert_eq!(replacements, 1);
    let guard_index = patched
        .find("FoTokPrivacy;->hideActivityStatus()Z")
        .expect("activity fetch privacy guard");
    let network_index = patched
        .find("LX/0COs;->LIZ(")
        .expect("activity fetch network call");
    assert!(guard_index < network_index);
    assert!(patched.contains(concat!(
        "if-eqz v0, :fotok_privacy_activity_fetch_continue\n\n",
        "    const/4 v0, 0x0\n\n",
        "    move/from16 p3, v0"
    )));
    assert!(patched.contains("\"regular_fetch\""));

    let outer_method = patched
        .split(".method public final LIZ(ZLjava/util/List;ZLX/03Vg;)Ljava/lang/Object;")
        .nth(1)
        .and_then(|method| method.split(".end method").next())
        .expect("activity fetch delegating method");
    assert!(!outer_method.contains("FoTokPrivacy"));

    let (patched_again, second_replacements) =
        patch_fotok_privacy_guards(&patched).expect("patch activity fetcher twice");
    assert_eq!(second_replacements, 0);
    assert_eq!(patched_again, patched);
}

#[test]
fn privacy_guard_forces_activity_service_into_fetch_only_mode() {
    let (patched, replacements) = patch_fotok_privacy_guards(ACTIVITY_SERVICE_FIXTURE)
        .expect("patch activity-status service");

    assert_eq!(replacements, 1);
    let guard_index = patched
        .find("FoTokPrivacy;->hideActivityStatus()Z")
        .expect("activity service privacy guard");
    let activation_index = patched
        .find("LX/0CLg;->LJFF(LX/0COX;)V")
        .expect("activity service activation");
    let poller_index = patched
        .find("new-instance v1, LX/0COl;")
        .expect("activity report poller");
    assert!(guard_index < activation_index);
    assert!(activation_index < poller_index);
    assert!(patched.contains(concat!(
        "if-eqz v0, :fotok_privacy_activity_fetch_only_continue\n\n",
        "    sget-object p2, LX/0COX;->FETCH:LX/0COX;"
    )));

    let (patched_again, second_replacements) =
        patch_fotok_privacy_guards(&patched).expect("patch activity-status service twice");
    assert_eq!(second_replacements, 0);
    assert_eq!(patched_again, patched);
}

#[test]
fn privacy_guard_fails_closed_on_duplicate_target_method() {
    let duplicate = TYPING_FIXTURE
        .find(".method public final LIZ(Ljava/lang/String;)V")
        .map(|start| &TYPING_FIXTURE[start..])
        .expect("typing method fixture");
    let input = format!("{TYPING_FIXTURE}\n{duplicate}");

    let error = patch_fotok_privacy_guards(&input).expect_err("reject duplicate typing method");

    assert!(error.to_string().contains("matched 2 times, expected 1"));
}

#[test]
fn privacy_guard_fails_closed_when_46_2_3_anchor_drifts() {
    let input = ACTIVITY_FIXTURE.replace("\"enter_foreground\"", "\"foreground\"");

    let error =
        patch_fotok_privacy_guards(&input).expect_err("reject drifted activity-status reporter");

    assert!(
        error
            .to_string()
            .contains("activity-status event mapping matched 0 times")
    );
}

#[test]
fn privacy_guard_rejects_partial_hook_in_target_method() {
    let input = TYPING_FIXTURE.replace(
        "    invoke-static {}, LX/0CAt;->LIZ()LX/0CAl;",
        concat!(
            "    # FOTOK_PRIVACY_HIDE_TYPING\n",
            "    invoke-static {}, LX/0CAt;->LIZ()LX/0CAl;"
        ),
    );

    let error = patch_fotok_privacy_guards(&input).expect_err("reject partial typing hook");

    assert!(
        error
            .to_string()
            .contains("partial or misplaced privacy guard")
    );
}

#[test]
fn privacy_guard_blocks_only_single_read_receipt_network_call_in_46_2_3() {
    let (patched, replacements) =
        patch_fotok_privacy_guards(READ_SINGLE_FIXTURE).expect("patch single read-receipt sender");

    assert_eq!(replacements, 1);
    assert_eq!(
        patched
            .matches("FoTokPrivacy;->hideReadReceipts()Z")
            .count(),
        1
    );
    let guard_index = patched
        .find("FoTokPrivacy;->hideReadReceipts()Z")
        .expect("single read-receipt guard");
    let network_index = patched
        .find("LX/0BOS;->LLJIJIL(")
        .expect("single read-receipt network call");
    assert!(guard_index < network_index);
    assert!(patched.contains(concat!(
        "if-eqz v0, :fotok_privacy_single_read_continue\n\n",
        "    new-instance v0, LX/0bir;"
    )));
    assert!(patched.contains(concat!(
        "invoke-direct {v0, v1, v2, v3, v4}, LX/0bir;-><init>",
        "(ZLjava/lang/String;ILjava/lang/Exception;)V"
    )));

    let local_method = patched
        .split(concat!(
            ".method public final LJFF(Lcom/bytedance/im/core/proto/Request;",
            "LX/03Vg;)Ljava/lang/Object;"
        ))
        .next()
        .expect("single read-receipt local method");
    assert!(local_method.contains("LX/0BKX;->LJI()LX/0Zk4;"));
    assert!(!local_method.contains("FoTokPrivacy"));

    let (patched_again, second_replacements) =
        patch_fotok_privacy_guards(&patched).expect("patch single read-receipt sender twice");
    assert_eq!(second_replacements, 0);
    assert_eq!(patched_again, patched);
}

#[test]
fn privacy_guard_blocks_only_batch_read_receipt_network_call_in_46_2_3() {
    let (patched, replacements) =
        patch_fotok_privacy_guards(READ_BATCH_FIXTURE).expect("patch batch read-receipt sender");

    assert_eq!(replacements, 1);
    assert_eq!(
        patched
            .matches("FoTokPrivacy;->hideReadReceipts()Z")
            .count(),
        1
    );
    let local_update_index = patched
        .find("LX/0gF9;->LJI(")
        .expect("batch read-receipt local update");
    let guard_index = patched
        .find("FoTokPrivacy;->hideReadReceipts()Z")
        .expect("batch read-receipt guard");
    let network_index = patched
        .find("LX/0BOS;->LLJIJIL(")
        .expect("batch read-receipt network call");
    assert!(local_update_index < guard_index);
    assert!(guard_index < network_index);
    assert!(patched.contains(concat!(
        "if-eqz v0, :fotok_privacy_batch_read_continue\n\n",
        "    sget-object v0, Lkotlin/Unit;->LIZ:Lkotlin/Unit;\n\n",
        "    return-object v0"
    )));

    let local_method = patched
        .split(".method public final LIZIZ(Ljava/util/List;LX/03Vg;)Ljava/lang/Object;")
        .next()
        .expect("batch read-receipt local method");
    assert!(local_method.contains("LX/0gF9;->LJI("));
    assert!(!local_method.contains("FoTokPrivacy"));

    let (patched_again, second_replacements) =
        patch_fotok_privacy_guards(&patched).expect("patch batch read-receipt sender twice");
    assert_eq!(second_replacements, 0);
    assert_eq!(patched_again, patched);
}

#[test]
fn privacy_guard_blocks_legacy_read_receipt_network_call_in_46_2_3() {
    let (patched, replacements) =
        patch_fotok_privacy_guards(READ_LEGACY_FIXTURE).expect("patch legacy read-receipt sender");

    assert_eq!(replacements, 1);
    let guard_index = patched
        .find("FoTokPrivacy;->hideReadReceipts()Z")
        .expect("legacy read-receipt guard");
    let request_index = patched
        .find("LX/0BzU;->LJIIIZ(")
        .expect("legacy read-receipt network call");
    assert!(guard_index < request_index);
    assert!(patched.contains(concat!(
        "if-eqz v0, :fotok_privacy_legacy_read_continue\n\n",
        "    return-void"
    )));

    let (patched_again, second_replacements) =
        patch_fotok_privacy_guards(&patched).expect("patch legacy read-receipt sender twice");
    assert_eq!(second_replacements, 0);
    assert_eq!(patched_again, patched);
}

#[test]
fn privacy_guard_fails_closed_when_read_receipt_anchor_drifts() {
    let input = READ_SINGLE_FIXTURE.replace(
        "const-string v4, \"MarkConversationReadUseCase\"",
        "const-string v4, \"ReadUseCase\"",
    );

    let error =
        patch_fotok_privacy_guards(&input).expect_err("reject drifted single read-receipt sender");

    assert!(
        error
            .to_string()
            .contains("single read-receipt use case matched 0 times")
    );
}

#[test]
fn privacy_bridge_uses_exact_preferences_and_retries_initialization() {
    let bridge = include_str!(concat!(
        env!("CARGO_MANIFEST_DIR"),
        "/android/smali/dev/fotok/bridge/privacy/FoTokPrivacy.smali"
    ));

    for signature in [
        ".method public static init(Landroid/content/Context;)V",
        ".method public static hideActivityStatus()Z",
        ".method public static hideProfileViews()Z",
        ".method public static hideReadReceipts()Z",
        ".method public static hideStoryViews()Z",
        ".method public static hideTyping()Z",
        ".method public static setHideActivityStatus(Z)Z",
        ".method public static setHideProfileViews(Z)Z",
        ".method public static setHideReadReceipts(Z)Z",
        ".method public static setHideStoryViews(Z)Z",
        ".method public static setHideTyping(Z)Z",
    ] {
        assert!(
            bridge.contains(signature),
            "missing bridge API: {signature}"
        );
    }
    for key in [
        "fotok.privacy.hide_activity_status",
        "fotok.privacy.hide_profile_views",
        "fotok.privacy.hide_read_receipts",
        "fotok.privacy.hide_story_views",
        "fotok.privacy.hide_typing",
    ] {
        assert_eq!(bridge.matches(key).count(), 2, "unexpected key use: {key}");
    }
    assert!(bridge.contains("const-string v1, \"android.app.ActivityThread\""));
    assert!(bridge.contains("const-string v2, \"currentApplication\""));
    assert!(bridge.contains("->context:Landroid/content/Context;"));
    assert!(bridge.contains("Landroid/content/SharedPreferences$Editor;->commit()Z"));
    assert!(bridge.contains(concat!(
        ":initialization_error\n",
        "    move-exception v0\n\n",
        "    :done\n",
        "    return-void"
    )));
    assert!(!bridge.contains(":fail_closed"));
    for setter in [
        "setHideActivityStatus",
        "setHideProfileViews",
        "setHideReadReceipts",
        "setHideStoryViews",
        "setHideTyping",
    ] {
        let method = bridge
            .split(&format!(".method public static {setter}(Z)Z"))
            .nth(1)
            .and_then(|tail| tail.split(".end method").next())
            .expect("privacy setter body");
        let failed = method
            .rsplit_once("    :failed\n")
            .map(|(_, failed)| failed)
            .expect("privacy setter failure branch");
        assert!(!failed.contains("sput-boolean"));
    }
}

#[test]
fn screen_capture_callbacks_are_disabled_idempotently() {
    let smali = r#".class public final LX/18mA;
.super Ljava/lang/Object;

.method public final LIZ()V
    .registers 4

    invoke-virtual {v2, v0, v1}, Landroid/app/Activity;->registerScreenCaptureCallback(Ljava/util/concurrent/Executor;Landroid/app/Activity$ScreenCaptureCallback;)V

    invoke-virtual {v2, v1}, Landroid/app/Activity;->unregisterScreenCaptureCallback(Landroid/app/Activity$ScreenCaptureCallback;)V

    return-void
.end method
"#;

    let (patched, replacements) =
        patch_fotok_screen_capture_detection(smali).expect("disable screen-capture callbacks");

    assert_eq!(replacements, 2);
    assert_eq!(
        patched
            .matches("# FOTOK_DISABLE_SCREEN_CAPTURE_CALLBACK")
            .count(),
        2
    );
    assert_eq!(patched.matches("    nop").count(), 2);
    assert!(!patched.contains("registerScreenCaptureCallback("));
    assert!(!patched.contains("unregisterScreenCaptureCallback("));

    let (repatched, repeated_replacements) =
        patch_fotok_screen_capture_detection(&patched).expect("repatch screen-capture callbacks");
    assert_eq!(repeated_replacements, 0);
    assert_eq!(repatched, patched);
}

#[test]
fn clear_mode_display_callbacks_return_before_detection_logic() {
    let smali = r#".class public final Lcom/ss/android/ugc/feed/platform/panel/clearmode/ClearModePanelComponent;
.super Ljava/lang/Object;

.method public final onDisplayAdded(I)V
    .registers 3

    const-string v0, "[onDisplayAdded]"

    return-void
.end method

.method public final onDisplayRemoved(I)V
    .locals 1

    const-string v0, "[onDisplayRemoved]"

    return-void
.end method
"#;

    let (patched, replacements) =
        patch_fotok_screen_capture_detection(smali).expect("disable display callbacks");

    assert_eq!(replacements, 2);
    assert!(patched.contains(concat!(
        ".registers 3\n\n",
        "    # FOTOK_DISABLE_DISPLAY_ADDED\n",
        "    return-void"
    )));
    assert!(patched.contains(concat!(
        ".locals 1\n\n",
        "    # FOTOK_DISABLE_DISPLAY_REMOVED\n",
        "    return-void"
    )));

    let (repatched, repeated_replacements) =
        patch_fotok_screen_capture_detection(&patched).expect("repatch display callbacks");
    assert_eq!(repeated_replacements, 0);
    assert_eq!(repatched, patched);
}
