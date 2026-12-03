use super::*;

#[test]
fn patch_fotok_rss_fallback_conversation_list_injects_before_return() {
    let smali = r#".class public final LX/FakeConversationList;
.super Ljava/lang/Object;

.field private final context:Landroid/content/Context;

.method public final LIZ()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "LX/0Bfh;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0
.end method
"#;

    let (patched, replacements) =
        patch_fotok_rss_fallback_conversation_list(smali).expect("patch RSS fallback list");

    assert_eq!(replacements, 1);
    assert!(patched.contains(
            "invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokRssConversationBridge;->injectFallbackConversation(Ljava/lang/Object;Ljava/util/List;)V"
        ));

    let (patched_again, repeated) =
        patch_fotok_rss_fallback_conversation_list(&patched).expect("repatch RSS fallback list");
    assert_eq!(repeated, 0);
    assert_eq!(patched_again, patched);
}

#[test]
fn patch_fotok_rss_fallback_conversation_list_uses_low_p0_alias() {
    let smali = r#".class public final LX/FakeConversationList;
.super Ljava/lang/Object;

.method public final LIZ()Ljava/util/List;
    .registers 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "LX/0Bfh;",
            ">;"
        }
    .end annotation

    move-object/from16 v4, p0

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    return-object v3
.end method
"#;

    let (patched, replacements) =
        patch_fotok_rss_fallback_conversation_list(smali).expect("patch RSS fallback list");

    assert_eq!(replacements, 1);
    assert!(patched.contains(
            "invoke-static {v4, v3}, Ldev/fotok/bridge/FoTokRssConversationBridge;->injectFallbackConversation(Ljava/lang/Object;Ljava/util/List;)V"
        ));
    assert!(!patched.contains("invoke-static {p0, v3}"));
}

#[test]
fn patch_fotok_rss_fallback_conversation_list_skips_parent_scope_lists() {
    let smali = r#".class public final Lcom/ss/android/ugc/aweme/inbox/v2/InboxFragmentV2;
.super Ljava/lang/Object;

.method public final getParentScopes()Ljava/util/List;
    .registers 3

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const-class v0, Lcom/ss/android/ugc/aweme/inbox/widget/v2/InboxFragmentScope;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object v1
.end method
"#;

    let (patched, replacements) =
        patch_fotok_rss_fallback_conversation_list(smali).expect("patch RSS fallback list");

    assert_eq!(replacements, 0);
    assert!(!patched.contains("FoTokRssConversationBridge"));
}

#[test]
fn patch_fotok_rss_fallback_conversation_list_skips_member_id_lists() {
    let smali = r#".class public final Lcom/ss/android/ugc/aweme/im/contacts/api/model/IMConversation;
.super Ljava/lang/Object;

.field public memberIdList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.method public final getMemberIdList()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/ss/android/ugc/aweme/im/contacts/api/model/IMConversation;->memberIdList:Ljava/util/List;

    return-object v0
.end method
"#;

    let (patched, replacements) =
        patch_fotok_rss_fallback_conversation_list(smali).expect("patch RSS fallback list");

    assert_eq!(replacements, 0);
    assert!(!patched.contains("FoTokRssConversationBridge"));
}

#[test]
fn patch_fotok_rss_fallback_conversation_list_skips_generic_lists() {
    let smali = r#".class public final LX/FakeConversationHolder;
.super Ljava/lang/Object;

.method public final getGenericRows()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "LX/04Iy;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0
.end method
"#;

    let (patched, replacements) =
        patch_fotok_rss_fallback_conversation_list(smali).expect("patch RSS fallback list");

    assert_eq!(replacements, 0);
    assert!(!patched.contains("FoTokRssConversationBridge"));
}

#[test]
fn patch_fotok_rss_fallback_conversation_list_skips_legacy_model_alias() {
    let smali = r#".class public final LX/LegacyConversationList;
.super Ljava/lang/Object;

.method public final LIZ()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "LX/1Imo;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0
.end method
"#;

    let (patched, replacements) =
        patch_fotok_rss_fallback_conversation_list(smali).expect("inspect legacy RSS list");

    assert_eq!(replacements, 0);
    assert_eq!(patched, smali);
}

#[test]
fn patch_fotok_rss_session_list_injects_4623_current_data() {
    let smali = r#".class public final LX/0Bcu;
.super Ljava/lang/Object;

.method public final LIZJ(Z)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Ljava/util/List<",
            "LX/0BcI;",
            ">;"
        }
    .end annotation

    iget-object v2, p0, LX/0Bcu;->LJJIIJ:Ljava/util/List;

    return-object v2
.end method
"#;

    let (patched, replacements) =
        patch_fotok_rss_session_list(smali).expect("patch RSS session list");

    assert_eq!(replacements, 1);
    assert!(patched.contains(
            "invoke-static {p0, v2}, Ldev/fotok/bridge/FoTokRssInboxBridge;->injectSessionRow(Ljava/lang/Object;Ljava/util/List;)Ljava/util/List;"
        ));
    let move_result_index = patched
        .find("    move-result-object v2")
        .expect("move patched list back into result register");
    let return_index = patched
        .find("    return-object v2")
        .expect("return patched list register");
    assert!(move_result_index < return_index);

    let (patched_again, repeated) =
        patch_fotok_rss_session_list(&patched).expect("repatch RSS session list");
    assert_eq!(repeated, 0);
    assert_eq!(patched_again, patched);
}

#[test]
fn patch_fotok_rss_session_list_skips_parent_scope_lists() {
    let smali = r#".class public final Lcom/ss/android/ugc/aweme/inbox/v2/InboxFragmentV2;
.super Ljava/lang/Object;

.method public final getParentScopes()Ljava/util/List;
    .registers 3

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    return-object v1
.end method
"#;

    let (patched, replacements) =
        patch_fotok_rss_session_list(smali).expect("patch RSS session list");

    assert_eq!(replacements, 0);
    assert_eq!(patched, smali);
}

#[test]
fn patch_fotok_rss_session_list_skips_spi_service_lists() {
    let smali = r#".class public final Lcom/ss/android/ugc/aweme/im/service/Some_SPI_AAB_DELEGATE;
.super Ljava/lang/Object;

.method public final getServices()Ljava/util/List;
    .registers 2

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0
.end method
"#;

    let (patched, replacements) =
        patch_fotok_rss_session_list(smali).expect("patch RSS session list");

    assert_eq!(replacements, 0);
    assert_eq!(patched, smali);
}

#[test]
fn patch_fotok_rss_session_list_skips_legacy_model_alias() {
    let smali = r#".class public final LX/0dm8;
.super Ljava/lang/Object;

.method public final a5(Z)Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Ljava/util/List<",
            "LX/0dmQ;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, LX/0dm8;->LJIJ:Ljava/util/List;

    return-object v0
.end method
"#;

    let (patched, replacements) =
        patch_fotok_rss_session_list(smali).expect("inspect legacy RSS session model");

    assert_eq!(replacements, 0);
    assert_eq!(patched, smali);
}

#[test]
fn patch_fotok_rss_session_snapshot_patches_4623_cached_data() {
    let smali = r#".class public final LX/0hSD;
.super LX/06N0;

.annotation runtime LX/0ySP;
    c = "com.ss.android.ugc.aweme.im.core.chatlist.impl.plugin.VOSnapshotPlugin$afterPageRegistered$1"
.end annotation

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 12

    invoke-static {v0, v1}, LX/0xyt;->LJLLLL(Ljava/util/Comparator;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v5

    iget-object v0, p0, LX/0hSD;->LL:LX/0Bcu;

    iput-object v5, v0, LX/0Bcu;->LJJIIJ:Ljava/util/List;

    return-object v5
.end method
"#;

    let (patched, replacements) =
        patch_fotok_rss_session_snapshot(smali).expect("patch RSS snapshot list");

    assert_eq!(replacements, 1);
    assert!(patched.contains(
            "invoke-static {p0, v5}, Ldev/fotok/bridge/FoTokRssInboxBridge;->injectSessionRow(Ljava/lang/Object;Ljava/util/List;)Ljava/util/List;"
        ));
    let invoke_index = patched
        .find("    invoke-static {p0, v5}")
        .expect("inject cached snapshot list");
    let iput_index = patched
        .find("    iput-object v5, v0, LX/0Bcu;->LJJIIJ:Ljava/util/List;")
        .expect("store patched snapshot list");
    assert!(invoke_index < iput_index);

    let (patched_again, repeated) =
        patch_fotok_rss_session_snapshot(&patched).expect("repatch RSS snapshot list");
    assert_eq!(repeated, 0);
    assert_eq!(patched_again, patched);
}

#[test]
fn patch_fotok_rss_session_snapshot_skips_non_snapshot_cache_writer() {
    let smali = r#".class public final LX/0hSj;
.super Ljava/lang/Object;

.method public final LIZLLL(LX/0Bcu;)Ljava/util/List;
    .registers 6

    move-result-object v2

    iput-object v2, p1, LX/0Bcu;->LJJIIJ:Ljava/util/List;

    return-object v2
.end method
"#;

    let (patched, replacements) =
        patch_fotok_rss_session_snapshot(smali).expect("patch RSS snapshot list");

    assert_eq!(replacements, 0);
    assert_eq!(patched, smali);
}

#[test]
fn patch_fotok_rss_session_snapshot_skips_legacy_model_alias() {
    let smali = r#".class public final LX/0dmL;
.super LX/06N0;

.annotation runtime LX/0ySP;
    c = "com.ss.android.ugc.aweme.im.core.chatlist.impl.plugin.VOSnapshotPlugin$afterPageRegistered$1"
.end annotation

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, LX/0dmL;->LL:LX/0dm8;

    iput-object v1, v0, LX/0dm8;->LJIJ:Ljava/util/List;

    return-object v1
.end method
"#;

    let (patched, replacements) =
        patch_fotok_rss_session_snapshot(smali).expect("inspect legacy RSS snapshot model");

    assert_eq!(replacements, 0);
    assert_eq!(patched, smali);
}

#[test]
fn patch_fotok_rss_session_snapshot_patches_adapter_callback_list() {
    let smali = r#".class public final LX/0hSD;
.super LX/06N0;

.annotation runtime LX/0ySP;
    c = "com.ss.android.ugc.aweme.im.core.chatlist.impl.plugin.VOSnapshotPlugin$afterPageRegistered$1"
.end annotation

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 12

    invoke-static {v0, v1}, LX/0xyt;->LJLLLL(Ljava/util/Comparator;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v5

    iget-object v0, p0, LX/0hSD;->LL:LX/0Bcu;

    iput-object v5, v0, LX/0Bcu;->LJJIIJ:Ljava/util/List;

    iget-object v3, p0, LX/0hSD;->LL:LX/0Bcu;

    invoke-interface {v1, v3, v5, v4, v0}, LX/0fvl;->G4(LX/0gHV;Ljava/util/List;ZLjava/lang/String;)V

    return-object v5
.end method
"#;

    let (patched, replacements) =
        patch_fotok_rss_session_snapshot(smali).expect("patch RSS snapshot list");

    assert_eq!(replacements, 1);
    let invoke_index = patched
        .find("    invoke-static {p0, v5}")
        .expect("inject cached snapshot list");
    let callback_index = patched
        .find("LX/0fvl;->G4(LX/0gHV;Ljava/util/List;ZLjava/lang/String;)V")
        .expect("adapter callback receives patched snapshot list");
    assert!(invoke_index < callback_index);
}

#[test]
fn patch_fotok_rss_common_inbox_bridge_installs_synthetic_vo() {
    let smali = r#".class public final Lcom/ss/android/ugc/aweme/im/core/chatlist/impl/engine/ChatListEngine;
.super Ljava/lang/Object;

.method public final LJIILL(LX/0Bcu;Ljava/util/List;Ljava/util/List;ZLjava/lang/String;)V
    .registers 20

    move-object v7, p1

    move-object/from16 v10, p2

    move/from16 v13, p4

    move-object v6, p0

    move-object v8, v6

    move-object v9, v7

    move-object v10, v10

    move-object v11, v11

    move v12, v12

    move v13, v13

    invoke-virtual/range {v8 .. v13}, Lcom/ss/android/ugc/aweme/im/core/chatlist/impl/engine/ChatListEngine;->LJJIZ(LX/0Bcu;Ljava/util/Collection;Ljava/lang/String;ZZ)V

    return-void
.end method
"#;

    let (patched, replacements) =
        patch_fotok_rss_common_inbox_bridge(smali).expect("patch common inbox bridge");

    assert_eq!(replacements, 1);
    assert!(patched.contains("invoke-virtual {v7, v14}, LX/0Bcu;->LIZJ(Z)Ljava/util/List;"));
    assert!(
            patched.contains(
                "FoTokRssInboxUiBridge;->injectSessionWrapper(Ljava/lang/Object;LX/0Bcu;Ljava/util/List;Ljava/util/List;Z)Ljava/util/List;"
            ),
            "RSS must install the synthetic VO into the visible friend chat list"
        );
    assert!(patched.contains("move-result-object v14"));
    let inject_index = patched
        .find("    invoke-static {v6, v7, v14, v10, v13}")
        .expect("install VO before publish");
    let publish_index = patched
            .find("    invoke-virtual/range {v8 .. v13}, Lcom/ss/android/ugc/aweme/im/core/chatlist/impl/engine/ChatListEngine;->LJJIZ")
            .expect("publish converted rows");
    assert!(inject_index < publish_index);

    let (patched_again, repeated) =
        patch_fotok_rss_common_inbox_bridge(&patched).expect("repatch common inbox bridge");
    assert_eq!(repeated, 0);
    assert_eq!(patched_again, patched);
}

#[test]
fn patch_fotok_rss_common_inbox_bridge_skips_legacy_page_model() {
    let smali = r#".class public final Lcom/ss/android/ugc/aweme/im/core/chatlist/impl/engine/ChatListEngine;
.super Ljava/lang/Object;

.method public final LJIILL(LX/0dm8;Ljava/util/List;Ljava/util/List;ZLjava/lang/String;)V
    .registers 20

    invoke-virtual/range {v8 .. v13}, Lcom/ss/android/ugc/aweme/im/core/chatlist/impl/engine/ChatListEngine;->LJJIJ(LX/0dm8;Ljava/util/Collection;Ljava/lang/String;ZZ)V

    return-void
.end method
"#;

    let (patched, replacements) =
        patch_fotok_rss_common_inbox_bridge(smali).expect("inspect legacy inbox page model");

    assert_eq!(replacements, 0);
    assert_eq!(patched, smali);
}

#[test]
fn patch_fotok_rss_inbox_fragment_view_attaches_safe_row() {
    let smali = r#".class public final Lcom/ss/android/ugc/aweme/inbox/v2/InboxFragmentV2;
.super Ljava/lang/Object;

.method public final onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .registers 5

    new-instance v1, Lkotlin/jvm/internal/AwS273S0300000_24;

    invoke-virtual {v1}, Lkotlin/jvm/internal/AwS273S0300000_24;->invoke()Ljava/lang/Object;

    return-void
.end method
"#;

    let (patched, replacements) =
        patch_fotok_rss_inbox_fragment_view(smali).expect("patch RSS inbox view");

    assert_eq!(replacements, 1);
    assert!(
        patched
            .contains("FoTokRssInboxView;->attachInboxRow(Ljava/lang/Object;Landroid/view/View;)V")
    );
    let attach_index = patched
        .find("FoTokRssInboxView;->attachInboxRow")
        .expect("attach RSS inbox row");
    let return_index = patched
        .find("return-void")
        .expect("return from onViewCreated");
    assert!(attach_index < return_index);

    let (patched_again, repeated) =
        patch_fotok_rss_inbox_fragment_view(&patched).expect("repatch RSS inbox view");
    assert_eq!(repeated, 0);
    assert_eq!(patched_again, patched);
}

#[test]
fn fotok_rss_inbox_ui_bridge_installs_synthetic_session_vo() {
    let helper = FOTOK_RSS_INBOX_UI_BRIDGE_SMALI;

    assert!(helper.contains(
        "injectSessionWrapper(Ljava/lang/Object;LX/0Bcu;Ljava/util/List;Ljava/util/List;Z)Ljava/util/List;"
    ));
    assert!(helper.contains(
        "FoTokRssInboxBridge;->injectSessionRow(Ljava/lang/Object;Ljava/util/List;)Ljava/util/List;"
    ));
    assert!(helper.contains("invoke-virtual {p1}, LX/0Bcu;->LJIIIZ()LX/0C7E;"));
    assert!(helper.contains("invoke-virtual {p0}, LX/0BcL;->getKey()LX/0BcX;"));
    assert!(helper.contains(
        "invoke-interface {v0, v1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;"
    ));
    assert!(helper.contains("fotok-rss:"));
    assert!(!helper.contains("new-instance v0, LX/0r3p;"));
    assert!(!helper.contains("LX/0h97;->LIZIZ(LX/0efr;Z)LX/0CcB;"));
    assert!(!helper.contains("invoke-interface {p0}, LX/0BcL;"));
    assert!(!helper.contains("invoke-interface {v1}, LX/0BcL;"));
    assert!(!helper.contains("invoke-interface {v1}, LX/0BcP;"));
    assert!(!helper.contains("invoke-interface {v2}, LX/0BcP;"));
    assert!(
        !helper.contains("return-object p2\n\n    if-eqz p2, :return_original"),
        "RSS inbox wrapper injection must not be disabled by an early return"
    );
    assert!(!helper.contains("getOverlay()Landroid/view/ViewGroupOverlay;"));
    assert!(!helper.contains("ViewGroupOverlay;->add(Landroid/view/View;)V"));
}

#[test]
fn fotok_rss_inbox_bridge_uses_detached_synthetic_extra() {
    let bridge = FOTOK_RSS_INBOX_BRIDGE_SMALI;

    assert!(bridge.contains("patchSessionKey"));
    assert!(bridge.contains(
        "patchSessionExtra(Ljava/lang/Object;Ljava/lang/String;JLandroid/content/Context;)V"
    ));
    assert!(bridge.contains("newSingleExtra"));
    assert!(bridge.contains("new-instance v0, LX/0BcP;"));
    assert!(bridge.contains(
            "invoke-direct/range {v0 .. v26}, LX/0BcP;-><init>(ILjava/lang/String;ZZZJILjava/lang/Integer;Ljava/lang/String;IZJZZLX/0BVO;ZZLcom/ss/android/ugc/aweme/im/contacts/api/model/IMUser;ZZZZLjava/lang/String;Ljava/lang/Integer;)V"
        ));
    assert!(bridge.contains("const-string v0, \"LLLLII\""));
    assert!(bridge.contains("invoke-virtual {p0}, LX/0BcL;->getExtra()LX/0BcP;"));
    assert!(bridge.contains("invoke-virtual {p0}, LX/0BcP;->getSessionId()Ljava/lang/String;"));
    assert!(!bridge.contains("invoke-interface {v1}, LX/0BcL;"));
    assert!(!bridge.contains("invoke-interface {v2}, LX/0BcP;"));
    assert!(!bridge.contains("invoke-interface {p0}, LX/0BcL;"));
    assert!(!bridge.contains("invoke-interface {p0}, LX/0BcP;"));
    assert!(!bridge.contains("invoke-interface {v3}, LX/0BcL;"));
    assert!(
        !bridge.contains("patchExtraFields"),
        "RSS must not mutate the original row's shared extra object"
    );
    assert!(!bridge.contains("setUid"));
    assert!(!bridge.contains("setUniqueId"));
    assert!(!bridge.contains("setNickName"));
}

#[test]
fn patch_dir_injects_rss_fake_message_protocol_registry() {
    let dir = std::env::temp_dir().join(format!(
        "fotok-smali-patcher-{}-{}",
        std::process::id(),
        "rss-fake-msg-registry"
    ));
    let bridge_dir = dir.join("smali").join("dev").join("fotok").join("bridge");
    let secondary_bridge_dir = dir
        .join("smali_classes8")
        .join("dev")
        .join("fotok")
        .join("bridge");
    let registry_path = dir.join("smali_classes25").join("X").join("0pnX.smali");

    if dir.exists() {
        fs::remove_dir_all(&dir).expect("clean old temp dir");
    }

    fs::create_dir_all(&bridge_dir).expect("create temp bridge dir");
    fs::create_dir_all(&secondary_bridge_dir).expect("create secondary temp bridge dir");
    fs::create_dir_all(
        registry_path
            .parent()
            .expect("fake message registry parent directory"),
    )
    .expect("create fake message registry dir");

    fs::write(
            &registry_path,
            r#".class public final LX/0pnX;
.super Ljava/lang/Object;

.method public static LIZJ(Ljava/lang/String;)Ljava/util/List;
    .registers 2

    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    :try_start_unread
    new-instance v0, Lcom/ss/android/ugc/aweme/im/chatroom/unread/indicator/UnreadIndicatorFakeMsgProtocol;

    invoke-direct {v0}, Lcom/ss/android/ugc/aweme/im/chatroom/unread/indicator/UnreadIndicatorFakeMsgProtocol;-><init>()V

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_unread
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_unread .. :try_end_unread} :catch_unread

    :catch_unread
    :try_start_golive
    new-instance v0, Lcom/ss/android/ugc/aweme/im/b2c/golive/GoLiveFakeMsgProtocol;

    invoke-direct {v0}, Lcom/ss/android/ugc/aweme/im/b2c/golive/GoLiveFakeMsgProtocol;-><init>()V

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_golive
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_golive .. :try_end_golive} :catch_golive

    :catch_golive
    return-object p0
.end method
"#,
        )
        .expect("write fake message registry");

    patch_dir(&dir).expect("patch temp smali dir");

    let patched = fs::read_to_string(&registry_path).expect("read patched fake message registry");
    assert!(patched.contains("FoTokRssFakeMsgProtocol;-><init>()V"));
    assert!(patched.contains(":catch_fotok_rss_fake_msg"));
    assert!(patched.contains("GoLiveFakeMsgProtocol;-><init>()V"));
    assert!(patched.contains("Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z"));

    patch_dir(&dir).expect("repatch temp fake message registry");
    let patched_again =
        fs::read_to_string(&registry_path).expect("read repatched fake message registry");
    assert_eq!(patched_again, patched);

    fs::remove_dir_all(&dir).expect("remove temp smali dir");
}

#[test]
fn patch_fotok_rss_fake_message_model_skips_legacy_alias() {
    let smali = r#".class public final LX/0gYH;
.super Ljava/lang/Object;

.field public final LIZLLL:Ljava/lang/String;

.method public constructor <init>(LX/0gXu;LX/0hHR;Ljava/lang/String;)V
    .registers 4

    iput-object p3, p0, LX/0gYH;->LIZLLL:Ljava/lang/String;

    return-void
.end method

.method public final LJJJJL()Ljava/util/List;
    .registers 16

    invoke-static {v8, v1, v7}, LX/0xyo;->LJJIIJ(Ljava/util/List;Lkotlin/jvm/functions/Function1;Z)Z

    return-object v8
.end method
"#;

    let (patched, replacements) = patch_fotok_rss_fake_message_model_visible_list(smali)
        .expect("inspect legacy fake message model");

    assert_eq!(replacements, 0);
    assert_eq!(patched, smali);
}

#[test]
fn patch_dir_injects_visible_rss_messages_into_fake_message_model() {
    let dir = std::env::temp_dir().join(format!(
        "fotok-smali-patcher-{}-{}",
        std::process::id(),
        "rss-fake-msg-visible-list"
    ));
    let bridge_dir = dir.join("smali").join("dev").join("fotok").join("bridge");
    let secondary_bridge_dir = dir
        .join("smali_classes8")
        .join("dev")
        .join("fotok")
        .join("bridge");
    let model_path = dir.join("smali_classes8").join("X").join("0UMe.smali");

    if dir.exists() {
        fs::remove_dir_all(&dir).expect("clean old temp dir");
    }

    fs::create_dir_all(&bridge_dir).expect("create temp bridge dir");
    fs::create_dir_all(&secondary_bridge_dir).expect("create secondary temp bridge dir");
    fs::create_dir_all(model_path.parent().expect("fake model parent dir"))
        .expect("create fake model dir");

    fs::write(
        &model_path,
        r#".class public final LX/1Dnz;
.super Ljava/lang/Object;

.field public final LIZLLL:Ljava/lang/String;

.method public constructor <init>(LX/0UMb;LX/0UMh;Ljava/lang/String;)V
    .registers 4

    iput-object p3, p0, LX/1Dnz;->LIZLLL:Ljava/lang/String;
    return-void
.end method

.method public final getConversationId()Ljava/lang/String;
    .registers 2

    const-string v0, "fotok-rss:conversation"

    return-object v0
.end method

.method public final LJI()Ljava/util/List;
    .registers 16

    invoke-static {v7, v6, v1}, LX/035h;->LJJIIJ(Ljava/util/List;ZLkotlin/jvm/functions/Function1;)Z

    return-object v7
.end method
"#,
    )
    .expect("write fake model");

    patch_dir(&dir).expect("patch temp smali dir");

    let patched = fs::read_to_string(&model_path).expect("read patched fake model");
    assert!(patched.contains(
            "FoTokRssConversationBridge;->resolveVisibleMessages(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;"
        ));
    assert!(patched.contains(
        "invoke-virtual/range {p0 .. p0}, LX/1Dnz;->getConversationId()Ljava/lang/String;"
    ));
    assert!(patched.contains("move-result-object v7"));

    patch_dir(&dir).expect("repatch temp smali dir");
    let patched_again = fs::read_to_string(&model_path).expect("read repatched fake message model");
    assert_eq!(patched_again, patched);

    fs::remove_dir_all(&dir).expect("remove temp smali dir");
}
