use super::*;

#[test]
fn patch_open_edit_page_handler_forwards_story_streak_params() {
    let smali = r#".class public final Lcom/ss/android/ugc/aweme/main/replace/OpenEditPageHandlerActivity;
.super Lcom/bytedance/ies/foundation/activity/BaseActivity;

.method public final openVideoEdit()V
    .registers 5

    const-string v0, "//openVideoEdit"

    invoke-static {p0, v0}, Lcom/bytedance/router/SmartRouter;->buildRoute(Landroid/content/Context;Ljava/lang/String;)Lcom/bytedance/router/SmartRoute;

    move-result-object v3

    invoke-virtual {p0}, Lcom/bytedance/ies/foundation/activity/BaseActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "creative_initial_model"

    invoke-static {v0, v1}, Lcom/ss/android/ugc/aweme/main/replace/OpenEditPageHandlerActivity;->INVOKEVIRTUAL_com_ss_android_ugc_aweme_main_replace_OpenEditPageHandlerActivity_com_ss_android_ugc_aweme_lancet_IntentLancet_getStringExtra(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v1, v0}, Lcom/bytedance/router/SmartRoute;->withParam(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/router/SmartRoute;

    invoke-virtual {v3}, Lcom/bytedance/router/SmartRoute;->open()V

    return-void
.end method
"#;

    let (patched, replacements) =
        patch_open_edit_page_handler_streak_params(smali).expect("patch open edit handler");
    assert_eq!(replacements, 2);
    assert!(patched.contains("story_streak_data"));
    assert!(patched.contains("story_streak_gif_path"));
    assert!(
        patched
            .contains("invoke-virtual {v3, v1, v0}, Lcom/bytedance/router/SmartRoute;->withParam")
    );

    let (_patched_again, replacements_again) = patch_open_edit_page_handler_streak_params(&patched)
        .expect("patch open edit handler twice");
    assert_eq!(replacements_again, 0);
}

#[test]
fn patch_fotok_rss_scheduler_start_injects_application_attach() {
    let smali = r#".class public Lcom/zhiliaoapp/musically/AwemeHostApplication;
.super Landroid/app/Application;

.method protected attachBaseContext(Landroid/content/Context;)V
    .registers 2

    invoke-super {p0, p1}, Landroid/app/Application;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method
"#;

    let (patched, replacements) =
        patch_fotok_rss_scheduler_start(smali).expect("patch RSS scheduler start");

    assert_eq!(replacements, 3);
    assert!(patched.contains(
            "invoke-static/range {p1 .. p1}, Ldev/fotok/bridge/FoTokRssScheduler;->start(Landroid/content/Context;)V"
        ));
    assert!(patched.contains(
            "invoke-static/range {p1 .. p1}, Ldev/fotok/bridge/FoTokStreakScheduler;->start(Landroid/content/Context;)V"
        ));
    assert!(patched.contains(
            "invoke-static/range {p0 .. p0}, Ldev/fotok/bridge/FoTokViewInspector;->registerApplication(Landroid/app/Application;)V"
        ));
}

#[test]
fn patch_fotok_streak_session_bind_records_bound_sessions() {
    let smali = r#".class public abstract Lcom/ss/android/ugc/aweme/im/chatlist/impl/ui/viewholder/v2/SessionListBaseVH;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

.method public final S5(LX/1RG2;)Z
    .registers 18

    invoke-interface {p1}, LX/1RG2;->getSessionId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LX/0kB8;->LIZIZ(Ljava/lang/String;)LX/0kJ4;

    move-result-object v6

    invoke-virtual {v6}, LX/0kJ4;->getConversationId()Ljava/lang/String;

    move-result-object v9

    const/4 v0, 0x1

    return v0
.end method
"#;

    let (patched, replacements) =
        patch_fotok_streak_session_bind(smali).expect("patch streak session bind");

    assert_eq!(replacements, 1);
    assert!(patched.contains(
            "iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;"
        ));
    assert!(patched.contains(
            "invoke-static {v0, v9}, Ldev/fotok/bridge/FoTokStreakScheduler;->recordSession(Landroid/content/Context;Ljava/lang/String;)V"
        ));
    assert!(patched.contains(
            "invoke-static {v0, v9}, Ldev/fotok/bridge/FoTokStreakAuto;->checkAndSendById(Landroid/content/Context;Ljava/lang/String;)V"
        ));

    let (patched_again, repeated) =
        patch_fotok_streak_session_bind(&patched).expect("repatch streak session bind");
    assert_eq!(repeated, 0);
    assert_eq!(patched_again, patched);
}

#[test]
fn patch_fotok_streak_session_bind_records_4623_bound_sessions() {
    let smali = r#".class public abstract Lcom/ss/android/ugc/aweme/im/chatlist/impl/ui/viewholder/v2/SessionListBaseVH;
.super LX/0hEa;

.method public final K5(LX/0CcB;I)V
    .registers 25

    move-object/from16 v3, p0

    invoke-interface {v1}, LX/1RG2;->getSessionId()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v6, v5, v4}, LX/0Bk6;->LIZ(Ljava/lang/String;Ljava/lang/String;)LX/0Bk6;

    return-void
.end method
"#;

    let (patched, replacements) =
        patch_fotok_streak_session_bind(smali).expect("patch 46.2.3 streak session bind");

    assert_eq!(replacements, 1);
    assert!(patched.contains(
            "iget-object v7, v3, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;"
        ));
    let session_id_index = patched
        .find("LX/1RG2;->getSessionId()Ljava/lang/String;")
        .expect("session ID read");
    let record_index = patched
        .find("FoTokStreakScheduler;->recordSession")
        .expect("session recorder");
    let auto_send_index = patched
        .find("FoTokStreakAuto;->checkAndSendById")
        .expect("streak auto-send");
    let stock_consumer_index = patched
        .find("LX/0Bk6;->LIZ(Ljava/lang/String;Ljava/lang/String;)LX/0Bk6;")
        .expect("stock session ID consumer");
    assert!(session_id_index < record_index);
    assert!(record_index < auto_send_index);
    assert!(auto_send_index < stock_consumer_index);

    let (patched_again, repeated) =
        patch_fotok_streak_session_bind(&patched).expect("repatch 46.2.3 streak session bind");
    assert_eq!(repeated, 0);
    assert_eq!(patched_again, patched);
}

#[test]
fn patch_fotok_streak_session_bind_rejects_inexact_4623_hosts() {
    let fixtures = [
        (
            "wrong class",
            r#".class public abstract LX/FakeSessionListBaseVH;
.super LX/0hEa;

.method public final K5(LX/0CcB;I)V
    .registers 25

    move-object/from16 v3, p0

    invoke-interface {v1}, LX/1RG2;->getSessionId()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v6, v5, v4}, LX/0Bk6;->LIZ(Ljava/lang/String;Ljava/lang/String;)LX/0Bk6;

    return-void
.end method
"#,
        ),
        (
            "wrong register layout",
            r#".class public abstract Lcom/ss/android/ugc/aweme/im/chatlist/impl/ui/viewholder/v2/SessionListBaseVH;
.super LX/0hEa;

.method public final K5(LX/0CcB;I)V
    .registers 24

    move-object/from16 v3, p0

    invoke-interface {v1}, LX/1RG2;->getSessionId()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v6, v5, v4}, LX/0Bk6;->LIZ(Ljava/lang/String;Ljava/lang/String;)LX/0Bk6;

    return-void
.end method
"#,
        ),
        (
            "wrong model",
            r#".class public abstract Lcom/ss/android/ugc/aweme/im/chatlist/impl/ui/viewholder/v2/SessionListBaseVH;
.super LX/0hEa;

.method public final K5(LX/0CcB;I)V
    .registers 25

    move-object/from16 v3, p0

    invoke-interface {v1}, LX/03SW;->getSessionId()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v6, v5, v4}, LX/0Bk6;->LIZ(Ljava/lang/String;Ljava/lang/String;)LX/0Bk6;

    return-void
.end method
"#,
        ),
    ];

    for (name, smali) in fixtures {
        let (patched, replacements) =
            patch_fotok_streak_session_bind(smali).expect("inspect inexact 46.2.3 host");

        assert_eq!(replacements, 0, "{name}");
        assert_eq!(patched, smali, "{name}");
    }
}

#[test]
fn patch_fotok_streak_session_bind_records_4582_bound_sessions() {
    let smali = r#".class public abstract Lcom/ss/android/ugc/aweme/im/chatlist/impl/ui/viewholder/v2/SessionListBaseVH;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

.method public final P5(LX/1RG2;)Z
    .registers 18

    move-object/from16 v3, p1

    invoke-interface {v3}, LX/1RG2;->getSessionId()Ljava/lang/String;

    move-result-object v0

    sget-object v1, LX/0eyV;->LIZ:LX/0wMe;

    invoke-static {v1}, LX/0wMe;->LIZIZ(LX/0wMe;)LX/0eyV;

    move-result-object v1

    invoke-interface {v1, v0}, LX/0eyV;->LIZ(Ljava/lang/String;)LX/0ycp;

    move-result-object v6

    const/4 v0, 0x1

    return v0
.end method
"#;

    let (patched, replacements) =
        patch_fotok_streak_session_bind(smali).expect("patch 45.8.2 streak session bind");

    assert_eq!(replacements, 1);
    assert!(patched.contains(
            "invoke-static {v12, v0}, Ldev/fotok/bridge/FoTokStreakScheduler;->recordSession(Landroid/content/Context;Ljava/lang/String;)V"
        ));
    assert!(patched.contains(
            "invoke-static {v12, v0}, Ldev/fotok/bridge/FoTokStreakAuto;->checkAndSendById(Landroid/content/Context;Ljava/lang/String;)V"
        ));
}

#[test]
fn patch_fotok_streak_session_bind_records_current_session_model() {
    let smali = r#".class public abstract Lcom/ss/android/ugc/aweme/im/chatlist/impl/ui/viewholder/v2/SessionListBaseVH;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

.method public c6(LX/1RG2;I)V
    .registers 10

    invoke-static {}, LX/0Bel;->LJIIIZ()LX/0Bel;

    move-result-object v2

    return-void
.end method
"#;

    let (patched, replacements) =
        patch_fotok_streak_session_bind(smali).expect("patch current streak session bind");

    assert_eq!(replacements, 1);
    assert!(patched.contains("invoke-interface {p1}, LX/1RG2;->getSessionId()Ljava/lang/String;"));
    assert!(patched.contains(
            "invoke-static {v8, v9}, Ldev/fotok/bridge/FoTokStreakScheduler;->recordSession(Landroid/content/Context;Ljava/lang/String;)V"
        ));
    assert!(patched.contains(
            "invoke-static {v8, v9}, Ldev/fotok/bridge/FoTokStreakAuto;->checkAndSendById(Landroid/content/Context;Ljava/lang/String;)V"
        ));

    let (patched_again, repeated) =
        patch_fotok_streak_session_bind(&patched).expect("repatch current streak bind");
    assert_eq!(repeated, 0);
    assert_eq!(patched_again, patched);
}

#[test]
fn patch_fotok_streak_session_bind_records_4593_bound_sessions() {
    let smali = r#".class public abstract Lcom/ss/android/ugc/aweme/im/chatlist/impl/ui/viewholder/v2/SessionListBaseVH;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

.method public final G5(LX/1RG2;)Z
    .registers 18

    move-object/from16 v3, p1

    invoke-interface {v3}, LX/1RG2;->getSessionId()Ljava/lang/String;

    move-result-object v0

    const/4 v0, 0x1

    return v0
.end method
"#;

    let (patched, replacements) =
        patch_fotok_streak_session_bind(smali).expect("patch 45.9.3 streak session bind");

    assert_eq!(replacements, 1);
    assert!(patched.contains(
            "invoke-static {v12, v0}, Ldev/fotok/bridge/FoTokStreakScheduler;->recordSession(Landroid/content/Context;Ljava/lang/String;)V"
        ));
    assert!(patched.contains(
            "invoke-static {v12, v0}, Ldev/fotok/bridge/FoTokStreakAuto;->checkAndSendById(Landroid/content/Context;Ljava/lang/String;)V"
        ));
}

#[test]
fn patch_fotok_streak_session_bind_records_4593_session_model() {
    let smali = r#".class public abstract Lcom/ss/android/ugc/aweme/im/chatlist/impl/ui/viewholder/v2/SessionListBaseVH;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

.method public W5(LX/1RG2;I)V
    .registers 10

    invoke-static {}, LX/0Bn1;->LJIIIZ()LX/0Bn1;

    move-result-object v2

    return-void
.end method
"#;

    let (patched, replacements) =
        patch_fotok_streak_session_bind(smali).expect("patch 45.9.3 streak session model");

    assert_eq!(replacements, 1);
    assert!(patched.contains("invoke-interface {p1}, LX/1RG2;->getSessionId()Ljava/lang/String;"));
    assert!(patched.contains(
            "invoke-static {v8, v9}, Ldev/fotok/bridge/FoTokStreakScheduler;->recordSession(Landroid/content/Context;Ljava/lang/String;)V"
        ));
    assert!(patched.contains(
            "invoke-static {v8, v9}, Ldev/fotok/bridge/FoTokStreakAuto;->checkAndSendById(Landroid/content/Context;Ljava/lang/String;)V"
        ));
}

#[test]
fn patch_fotok_streak_session_bind_records_chat_list_vo_sessions() {
    let smali = r#".class public Lcom/ss/android/ugc/aweme/im/chatlist/impl/ui/viewholder/chatlistvo/ChatListSingleChatVH;
.super Lcom/ss/android/ugc/aweme/im/chatlist/impl/ui/viewholder/chatlistvo/ChatListIMBaseVH;

.method public final e8(LX/0BcL;I)V
    .registers 5

    invoke-virtual {p0, p1}, Lcom/ss/android/ugc/aweme/im/chatlist/impl/ui/viewholder/chatlistvo/ChatListSingleChatVH;->Q7(LX/0BcL;)V

    return-void
.end method
"#;

    let (patched, replacements) =
        patch_fotok_streak_session_bind(smali).expect("patch chat list streak bind");

    assert_eq!(replacements, 1);
    assert!(patched.contains("invoke-virtual {p1}, LX/0BcL;->getExtra()LX/0BcP;"));
    assert!(patched.contains("invoke-virtual {v0}, LX/0BcP;->getSessionId()Ljava/lang/String;"));
    let record = patched
        .find("FoTokStreakScheduler;->recordSession")
        .expect("record bound session");
    let stock_bind = patched.find("->Q7(LX/0BcL;)V").expect("stock bind");
    assert!(record < stock_bind);
    assert!(patched.contains("FoTokStreakAuto;->checkAndSendById"));

    let (repatched, repeated) =
        patch_fotok_streak_session_bind(&patched).expect("repatch chat list streak bind");
    assert_eq!(repeated, 0);
    assert_eq!(repatched, patched);

    let cramped = smali.replace(".registers 5", ".registers 4");
    assert!(patch_fotok_streak_session_bind(&cramped).is_err());
}
