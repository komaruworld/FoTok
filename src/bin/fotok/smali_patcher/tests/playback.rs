use super::*;

#[test]
fn clear_display_4842_uses_the_current_page_on_select_and_idle() {
    let panel = "Lcom/ss/android/ugc/feed/platform/panel/clearmode/ClearModePanelComponent;";
    let pager = "Lcom/ss/android/ugc/feed/platform/panel/viewpager/IViewPagerComponentAbility;";
    let source = format!(
        r#".class public final LX/0Dqg;
.super Ljava/lang/Object;
.field public final synthetic LL:{panel}
.method public final onPageScrollStateChanged(I)V
    .registers 6
    invoke-interface {{v0}}, {pager}->LJLJJL()LX/04Vl;

    move-result-object v3

    :goto_c
    return-void
.end method
.method public final onPageSelected(I)V
    .registers 7
    invoke-interface {{v1, v0}}, {pager}->ep2(Z)LX/04Vl;
    move-result-object v1
    invoke-virtual {{v0, v1}}, {panel}->Yt(LX/04Vl;)V
    invoke-interface {{v0}}, {pager}->LJLJJL()LX/04Vl;

    move-result-object v0

    if-eqz v0, :cond_53
    invoke-interface {{v0}}, LX/04Vl;->getAweme()Lcom/ss/android/ugc/aweme/feed/model/Aweme;
    :cond_53
    return-void
.end method
.method public final onPageUnSelected(LX/04Vl;)V
    .registers 33
    invoke-static {{v5, v6, v4, v4, v0}}, {panel}->lu({panel}LX/04Vl;ZZI)V
    return-void
.end method
"#
    );
    let (patched, count) = patch_clear_swipe_4842(&source).unwrap();
    assert_eq!(count, 3);
    let restore = "LX/0Dqg;->fotokRestoreClear(LX/04Vl;)V";
    assert_eq!(patched.matches(restore).count(), 2);
    assert!(patched.contains(&format!(
        "if-eqz v0, :cond_53\n    invoke-direct {{p0, v0}}, {restore}"
    )));
    assert!(patched.contains(&format!(
        "if-nez p1, :fotok_clear_scroll_done\n    invoke-direct {{p0, v3}}, {restore}"
    )));
    assert!(!patched.contains("fotokKeepClear"));
    assert!(patched.contains("->clearDisplayLockEnabled()Z"));
    assert!(patched.contains("LX/08bn;->LIZLLL(Ljava/lang/String;)Z"));
    assert!(
        patched.contains("if-nez v1, :done\n    invoke-interface {p1, v0, v1}, LX/04Vl;->P(ZZ)V")
    );
    assert_eq!(patch_clear_swipe_4842(&patched).unwrap().1, 0);
    assert!(patch_clear_swipe_4842(&patched.replacen(restore, "LX/Other;->hide()V", 1)).is_err());
    assert!(patch_clear_swipe_4842(&source.replace("->LJLJJL()", "->other()")).is_err());
}

#[test]
fn clear_display_lock_wraps_panel_and_listener_reads_once() {
    let panel = "Lcom/ss/android/ugc/feed/platform/panel/clearmode/ClearModePanelComponent;";
    let hook = "Ldev/fotok/bridge/FoTokPlayback;->keepClearDisplayOnSwipe(Z)Z";
    let source = format!(
        r#"    iget-boolean v1, p0, {panel}->LLJJL:Z
    if-eqz v1, :skip
    iget-boolean v0, v0, {panel}->LLJJL:Z
    if-nez v0, :skip
    iput-boolean v1, p0, {panel}->LLJJL:Z
    iget-boolean v2, p0, {panel}->LLLF:Z
    iget-boolean v3, v0, LX/Other;->LLJJL:Z
    :skip
    return-void"#
    );
    let (patched, count) = patch_clear_display_lock(&source).unwrap();
    assert_eq!(count, 2);
    for (register, branch) in [("v1", "if-eqz"), ("v0", "if-nez")] {
        assert!(patched.contains(&format!(
            "{panel}->LLJJL:Z\n\n    invoke-static {{{register}}}, {hook}\n\n    move-result {register}\n    {branch} {register}, :skip"
        )));
    }
    let unchanged = source.find("    iput-boolean").unwrap();
    assert!(patched.ends_with(&source[unchanged..]));
    assert_eq!(patch_clear_display_lock(&patched).unwrap().1, 0);
    let partial = patched.replacen(hook, "LX/Other;->read(Z)Z", 1);
    assert!(patch_clear_display_lock(&partial).is_err());
}

#[test]
fn clear_display_lock_preserves_native_reset_outside_clear_mode() {
    let panel = "Lcom/ss/android/ugc/feed/platform/panel/clearmode/ClearModePanelComponent;";
    let hook = "Ldev/fotok/bridge/FoTokPlayback;->keepClearDisplayOnSwipe(Z)Z";
    for (holder, owner, state) in [
        ("LX/06k7;", "v5", "LX/08TZ;->LIZJ"),
        ("LX/03kM;", "v6", "LX/07ij;->LIZLLL"),
    ] {
        let source = format!(
            r#".method public final onPageUnSelected({holder})V
    .registers 40
    iget-boolean v3, {owner}, {panel}->LLJJL:Z
    invoke-virtual {{v4, v14}}, {state}(Ljava/lang/String;)Z
    move-result v4
    if-eqz v4, :reset
    invoke-static {{v3}}, LX/Feed;->recordSwipe(Z)V
    :reset
    iget-boolean v0, {owner}, {panel}->LLJJL:Z
    if-nez v0, :done
    invoke-static {{v9}}, LX/Feed;->restore({holder})V
    :done
    return-void
.end method"#
        );
        let (patched, count) = patch_clear_display_lock(&source).unwrap();
        assert_eq!(count, 3);
        let (normal, active) = patched.split_once("\n    :fotok_clear_active\n").unwrap();
        assert!(!normal.contains(hook));
        assert!(normal.trim_end().ends_with(
            "if-nez v4, :fotok_clear_active\n    move v0, v3\n    goto/16 :fotok_clear_native_reset"
        ));
        let (locked, native) = active
            .split_once("\n    :fotok_clear_native_reset\n")
            .unwrap();
        assert_eq!(locked.matches(hook).count(), 2);
        assert!(
            native.starts_with("    if-nez v0, :done\n    invoke-static {v9}, LX/Feed;->restore")
        );
        assert_eq!(patch_clear_display_lock(&patched).unwrap().1, 0);
        assert!(patch_clear_display_lock(&source.replace(state, "LX/Other;->read")).is_err());
        assert!(patch_clear_display_lock(&source.replace("if-nez v0", "if-eqz v0")).is_err());
    }
}

#[test]
fn clear_display_lock_reapplies_to_the_selected_holder_only_in_active_mode() {
    let panel = "Lcom/ss/android/ugc/feed/platform/panel/clearmode/ClearModePanelComponent;";
    let hook = "Ldev/fotok/bridge/FoTokPlayback;->clearDisplayLockEnabled()Z";
    for (holder, hide) in [("LX/06k7;", "Cq"), ("LX/03kM;", "zr")] {
        let source = format!(
            r#".method public final onPageSelected(I)V
    .registers 15
    invoke-interface {{v0}}, {holder}->getAweme()Lcom/ss/android/ugc/aweme/feed/model/Aweme;
    move-result-object v3
    iget-boolean v0, v2, {panel}->LLJJL:Z
    if-eqz v0, :done
    invoke-virtual {{v2, v0}}, LX/State;->isImmersive(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :done
    const-string v6, "auto_hold"
    invoke-interface {{v0}}, LX/Pager;->current(){holder}
    move-result-object v0
    if-eqz v0, :missing
    .line 99
    invoke-interface {{v0}}, {holder}->getAweme()Lcom/ss/android/ugc/aweme/feed/model/Aweme;
    move-result-object v7
    const-string v8, "auto_hold"
    :missing
    :done
    return-void
.end method"#
        );
        let (patched, count) = patch_clear_display_lock(&source).unwrap();
        assert_eq!(count, 2);
        assert_eq!(patched.matches(hook).count(), 1);
        assert!(patched.contains(&format!(
            r#"if-eqz v0, :missing
    .line 99
    # FOTOK_CLEAR_SELECTED_VIDEO
    invoke-static {{}}, {hook}
    move-result v7
    if-eqz v7, :fotok_clear_display_done
    const/4 v8, 0x0
    invoke-static {{v0, v7, v8}}, {panel}->{hide}({holder}ZZ)V
    :fotok_clear_display_done
    invoke-interface {{v0}}, {holder}->getAweme()"#
        )));
        assert_eq!(patch_clear_display_lock(&patched).unwrap().1, 0);
        assert!(patch_clear_display_lock(&patched.replace(hook, "LX/Other;->read()Z")).is_err());
        assert!(patch_clear_display_lock(&source.replace(holder, "LX/Unknown;")).is_err());
    }
}

#[test]
fn playback_speed_inherits_remembered_speed_only_for_a_different_item() {
    let getter = |name, item, field| {
        format!(
            r#".method public static {name}(Lcom/ss/android/ugc/aweme/feed/model/Aweme;)F
    .registers 3

    sget-object v0, LX/SpeedState;->{item}:Lcom/ss/android/ugc/aweme/feed/model/Aweme;

    invoke-static {{v1, v0}}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :same_item

    const/high16 v0, 0x3f800000

    return v0

    :same_item
    sget v0, LX/SpeedState;->{field}:F

    return v0
.end method
"#
        )
    };
    let stored_selection = r#".method public static select()V
    .registers 1

    const-string v0, "swipe_up_lock_persist"

    return-void
.end method
"#;
    for (item, selected, current) in [
        ("LIZIZ", "LIZLLL", "LIZJ"), // 47.1.3 and 48.0.4
        ("LIZ", "LIZJ", "LIZIZ"),    // 48.4.2
    ] {
        let smali = format!(
            ".class public final LX/SpeedState;\n.super Ljava/lang/Object;\n\n{}\n{}\n{stored_selection}",
            getter("LIZIZ", item, selected),
            getter("LIZJ", item, current)
        );

        let (patched, replacements) =
            patch_fotok_playback_speed(&smali).expect("patch speed inherited by the next item");
        assert_eq!(replacements, 2, "item field {item}");
        for (method, field) in patched.split(".end method").zip([selected, current]) {
            let same_item_branch = method.find("if-nez v0, :same_item").unwrap();
            let remembered = method.find("FoTokPlayback;->getPlaybackSpeed()F").unwrap();
            let read = format!(":same_item\n    sget v0, LX/SpeedState;->{field}:F");
            let same_item_read = method.find(&read).unwrap();
            assert!(same_item_branch < remembered && remembered < same_item_read);
        }
        assert!(patched.ends_with(stored_selection));
        let (repatched, replacements) =
            patch_fotok_playback_speed(&patched).expect("repatch inherited speed");
        assert_eq!(replacements, 0);
        assert_eq!(repatched, patched);
    }
}

#[test]
fn playback_speed_ignores_gesture_caller_with_the_same_lock_marker() {
    let smali = r#".class public final LX/EdgeSpeedupAssem;
.super Ljava/lang/Object;

.method public final lock()V
    .registers 2
    const-string/jumbo v0, "swipe_up_lock_persist"
    sget-object v0, LX/SpeedState;->LIZ:Lcom/ss/android/ugc/aweme/feed/model/Aweme;
    return-void
.end method
"#;
    let (patched, replacements) = patch_fotok_playback_speed(smali).unwrap();
    assert_eq!(replacements, 0);
    assert_eq!(patched, smali);
}

#[test]
fn playback_speed_remembers_first_selected_speed_result() {
    let smali = r#".class public abstract Lcom/ss/android/ugc/aweme/feed/panel/BaseListFragmentPanel;
.super LX/0Pnz;

.method public onFeedSpeedSelectedEvent(LX/0Hq8;)V
    .registers 9
    .annotation runtime LX/1BLq;
    .end annotation

    invoke-static {v0}, LX/0Hq7;->LIZIZ(Lcom/ss/android/ugc/aweme/feed/model/Aweme;)F

    move-result v1

    invoke-static {v0}, LX/0fmq;->LLLLIILL(Lcom/ss/android/ugc/aweme/feed/model/Aweme;)F

    move-result v0

    mul-float/2addr v1, v0

    return-void
.end method
"#;

    let (patched, replacements) =
        patch_fotok_playback_speed(smali).expect("remember selected playback speed");

    assert_eq!(replacements, 1);
    let first_result = patched.find("move-result v1").expect("first float result");
    let remember_hook = patched
        .find("FoTokPlayback;->rememberPlaybackSpeed(F)V")
        .expect("remember speed hook");
    let second_float_call = patched
        .find("LX/0fmq;->LLLLIILL")
        .expect("second float call");
    assert!(first_result < remember_hook);
    assert!(remember_hook < second_float_call);
    assert!(patched.contains("invoke-static {v1}, Ldev/fotok/bridge/FoTokPlayback;"));

    let (patched_again, second_replacements) =
        patch_fotok_playback_speed(&patched).expect("repatch selected playback speed");
    assert_eq!(second_replacements, 0);
    assert_eq!(patched_again, patched);
}

const PLAYBACK_CONTROLLER_SMALI: &str = r#".class public Lcom/ss/android/ugc/aweme/feed/controller/PlayerController;
.super Lcom/ss/android/ugc/aweme/feed/controller/BaseController;

.method public final onRenderFirstFrame(LX/09dX;)V
    .registers 5
    .annotation runtime LX/0Example;
    .end annotation

    const v0, 0x118c6

    return-void
.end method

.method public final synthetic onRenderFirstFrame(Ljava/lang/String;LX/09dX;)V
    .registers 3

    return-void
.end method

.method public final LJJIJLIJ(F)V
    .registers 5

    new-instance v2, Ljava/util/HashMap;
    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V
    const-string v1, "stage"
    const-string v0, "speed_begin"
    invoke-virtual {v2, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const-string v1, "action"
    const-string v0, "click"
    invoke-virtual {v2, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const-string v1, "begin_speed"
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v0
    invoke-virtual {v2, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    invoke-static {}, LX/037p;->LJIILIIL()LX/037o;
    move-result-object v0
    invoke-interface {v0, v2}, LX/037o;->LJLIIIL(Ljava/util/HashMap;)V
    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/feed/controller/PlayerController;->getPlayerManager()LX/037o;
    move-result-object v0
    invoke-interface {v0, p1}, LX/037o;->LJJIJLIJ(F)V
    return-void
.end method
"#;

#[test]
fn playback_speed_restores_speed_before_first_frame_body() {
    let (patched, replacements) = patch_fotok_playback_speed(PLAYBACK_CONTROLLER_SMALI)
        .expect("restore playback speed on first frame");

    assert_eq!(replacements, 1);
    let annotation_end = patched.find(".end annotation").expect("method annotation");
    let restore_hook = patched
        .find("# FOTOK_RESTORE_PLAYBACK_SPEED")
        .expect("restore speed hook");
    let original_body = patched.find("const v0, 0x118c6").expect("original body");
    assert!(annotation_end < restore_hook);
    assert!(restore_hook < original_body);
    assert!(patched.contains("FoTokPlayback;->getPlaybackSpeed()F"));
    assert!(patched.contains("invoke-virtual {p0, v0}, Lcom/ss/android/ugc/aweme/feed/controller/PlayerController;->LJJIJLIJ(F)V"));
    assert!(!patched.contains("PlayerController;->setSpeed(F)V"));
    assert_eq!(patched.matches("# FOTOK_RESTORE_PLAYBACK_SPEED").count(), 1);

    let (patched_again, second_replacements) =
        patch_fotok_playback_speed(&patched).expect("repatch restored playback speed");
    assert_eq!(second_replacements, 0);
    assert_eq!(patched_again, patched);
}

#[test]
fn playback_speed_restores_speed_with_renamed_first_frame_event() {
    let smali = PLAYBACK_CONTROLLER_SMALI
        .replace("LX/09dX;", "LX/09WE;")
        .replace("LJJIJLIJ", "LIZ");
    let (patched, replacements) =
        patch_fotok_playback_speed(&smali).expect("patch renamed first-frame event");
    assert_eq!(replacements, 1);
    let (callback, synthetic) = patched
        .split_once(".method public final synthetic")
        .unwrap();
    assert!(callback.contains("onRenderFirstFrame(LX/09WE;)V"));
    assert!(callback.contains("PlayerController;->LIZ(F)V"));
    assert!(!synthetic.contains("FoTokPlayback;"));
    let (repatched, replacements) =
        patch_fotok_playback_speed(&patched).expect("repatch renamed first-frame event");
    assert_eq!(replacements, 0);
    assert_eq!(repatched, patched);
}

#[test]
fn playback_speed_rejects_unconfirmed_or_ambiguous_first_frame_event() {
    let unconfirmed = PLAYBACK_CONTROLLER_SMALI.replacen(
        "onRenderFirstFrame(LX/09dX;)V",
        "onRenderFirstFrame(LX/09WE;)V",
        1,
    );
    let error = patch_fotok_playback_speed(&unconfirmed).expect_err("reject unconfirmed event");
    assert!(error.to_string().contains("unconfirmed"));

    let ambiguous = format!(
        "{PLAYBACK_CONTROLLER_SMALI}\n.method public final onRenderFirstFrame(LX/09WE;)V\n    .locals 0\n    return-void\n.end method\n"
    );
    let error = patch_fotok_playback_speed(&ambiguous).expect_err("reject ambiguous callbacks");
    assert!(error.to_string().contains("matched 2 methods"));
}

#[test]
fn playback_speed_resolves_renamed_setter_from_its_body() {
    for name in ["setSpeed", "renamedSpeedSetter"] {
        let smali = PLAYBACK_CONTROLLER_SMALI.replace("LJJIJLIJ", name);
        let (patched, replacements) =
            patch_fotok_playback_speed(&smali).expect("resolve renamed speed setter");
        assert_eq!(replacements, 1);
        assert!(patched.contains(&format!("PlayerController;->{name}(F)V")));
    }
}

#[test]
fn playback_speed_rejects_missing_or_ambiguous_setter() {
    let (callbacks, setter_body) = PLAYBACK_CONTROLLER_SMALI
        .split_once(".method public final LJJIJLIJ(F)V")
        .expect("speed setter fixture");
    let ambiguous =
        format!("{PLAYBACK_CONTROLLER_SMALI}\n.method public final otherSpeed(F)V{setter_body}");
    for smali in [callbacks, ambiguous.as_str()] {
        let error = patch_fotok_playback_speed(smali).expect_err("reject unresolved speed setter");
        assert!(error.to_string().contains("speed setter"));
    }
}

#[test]
fn playback_speed_rejects_stale_restore_call() {
    let stale_hook = concat!(
        "    # FOTOK_RESTORE_PLAYBACK_SPEED\n",
        "    invoke-static {}, Ldev/fotok/bridge/FoTokPlayback;->getPlaybackSpeed()F\n",
        "    move-result v0\n",
        "    invoke-virtual {p0, v0}, Lcom/ss/android/ugc/aweme/feed/controller/PlayerController;->setSpeed(F)V\n",
        "    const v0, 0x118c6"
    );
    let smali = PLAYBACK_CONTROLLER_SMALI.replace("    const v0, 0x118c6", stale_hook);
    let error = patch_fotok_playback_speed(&smali).expect_err("reject stale restore call");
    assert!(error.to_string().contains("speed setter"));
}

#[test]
fn long_press_speed_lock_patches_tiktok_46_2_3_experiment_results() {
    let enable_smali = r#".class public final LX/0BZ4;
.super Ljava/lang/Object;

.method public static constructor <clinit>()V
    .registers 5

    invoke-static {}, LX/0BSe;->LJIIIZ()LX/0BSe;

    move-result-object v4

    const/16 v3, 0x7c00

    const/4 v2, 0x0

    const-string v1, "long_press_speed_up_enable"

    const/4 v0, 0x1

    invoke-virtual {v4, v3, v1, v0, v2}, LX/0BSe;->LIZJ(ILjava/lang/String;ZZ)Z

    move-result v0

    sput-boolean v0, LX/0BZ4;->LIZ:Z

    return-void
.end method
"#;
    let lock_smali = r#".class public final LX/0BQa;
.super Ljava/lang/Object;

.method public final invoke()Ljava/lang/Object;
    .registers 6

    invoke-static {}, LX/0BSe;->LJIIIZ()LX/0BSe;

    move-result-object v4

    const-string v3, "long_press_speed_up_lock"

    const/4 v2, 0x1

    const/16 v1, 0x7c00

    const/4 v0, 0x0

    invoke-virtual {v4, v1, v0, v3, v2}, LX/0BSe;->LJIIJJI(IILjava/lang/String;Z)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method
"#;

    let (patched_enable, enable_replacements) =
        patch_fotok_long_press_speed_lock(enable_smali).expect("patch long-press enable gate");
    let (patched_lock, lock_replacements) =
        patch_fotok_long_press_speed_lock(lock_smali).expect("patch long-press lock distance");

    assert_eq!(enable_replacements, 1);
    assert!(patched_enable.contains("# FOTOK_ENABLE_LONG_PRESS_SPEED"));
    assert!(patched_enable.contains("FoTokPlayback;->overrideLongPressSpeedUpEnabled(Z)Z"));
    assert_eq!(lock_replacements, 1);
    assert!(patched_lock.contains("# FOTOK_ENABLE_LONG_PRESS_SPEED_LOCK"));
    assert!(patched_lock.contains("FoTokPlayback;->overrideLongPressSpeedUpLockDistance(I)I"));

    let (patched_enable_again, second_enable_replacements) =
        patch_fotok_long_press_speed_lock(&patched_enable).expect("repatch long-press enable gate");
    let (patched_lock_again, second_lock_replacements) =
        patch_fotok_long_press_speed_lock(&patched_lock).expect("repatch long-press lock distance");
    assert_eq!(second_enable_replacements, 0);
    assert_eq!(second_lock_replacements, 0);
    assert_eq!(patched_enable_again, patched_enable);
    assert_eq!(patched_lock_again, patched_lock);
}

#[test]
fn long_press_speed_lock_ignores_ab_registry_defaults() {
    let registry_smali = r#".class public final LX/09JC;
.super Ljava/lang/Object;

.method public static constructor <clinit>()V
    .registers 4

    const-string v1, "long_press_speed_up_enable"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "long_press_speed_up_lock"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
"#;

    let (patched, replacements) =
        patch_fotok_long_press_speed_lock(registry_smali).expect("ignore AB registry defaults");

    assert_eq!(replacements, 0);
    assert_eq!(patched, registry_smali);
}

#[test]
fn long_press_speed_lock_rejects_partial_hook() {
    let smali = r#".class public final LX/0BZ4;
.super Ljava/lang/Object;

.method public static constructor <clinit>()V
    .registers 5

    const-string v1, "long_press_speed_up_enable"

    invoke-virtual {v4, v3, v1, v0, v2}, LX/0BSe;->LIZJ(ILjava/lang/String;ZZ)Z

    move-result v0

    # FOTOK_ENABLE_LONG_PRESS_SPEED
    return-void
.end method
"#;

    let error = patch_fotok_long_press_speed_lock(smali).expect_err("reject partial playback hook");
    assert!(error.to_string().contains("partial or duplicate"));
}
