use std::fs;
use std::path::Path;

fn read_template(file_name: &str) -> String {
    let path = Path::new(env!("CARGO_MANIFEST_DIR"))
        .join("android/smali/dev/fotok/bridge")
        .join(file_name);
    fs::read_to_string(&path)
        .unwrap_or_else(|error| panic!("failed to read {}: {error}", path.display()))
}

fn method_body<'a>(template: &'a str, signature: &str) -> &'a str {
    let start = template
        .find(signature)
        .unwrap_or_else(|| panic!("missing method {signature}"));
    let relative_end = template[start..]
        .find(".end method")
        .unwrap_or_else(|| panic!("missing end marker for {signature}"));
    &template[start..start + relative_end]
}

#[test]
fn rss_native_session_does_not_require_an_existing_direct_message() {
    let bridge = read_template("rss/FoTokRssInboxBridge.smali");
    let inject = method_body(
        &bridge,
        ".method public static injectSessionRow(Ljava/lang/Object;Ljava/util/List;)Ljava/util/List;",
    );

    assert!(
        !inject.contains("if-eqz v3, :return_original"),
        "an empty account must not require a direct-message row to clone"
    );
    assert!(inject.contains(
        "newNativeSession(Ljava/lang/Object;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;IJLandroid/content/Context;Ljava/lang/String;)LX/0BcL;"
    ));
    assert!(inject.contains("RSS: native inbox session row created"));
    assert!(inject.contains("FoTokRssPrefs;->channelDescription"));

    let native_session = inject
        .find("->newNativeSession(")
        .expect("RSS row must use the native TikTok session constructor");
    let cloned_session = inject
        .find("->findTemplate(")
        .expect("RSS row must retain cloning as a compatibility fallback");
    assert!(
        native_session < cloned_session,
        "RSS identity must be constructed directly before trying the reflective clone fallback"
    );
    assert!(inject.contains(".catchall {:try_start_native .. :try_end_native} :native_failed"));
    assert!(inject.contains(":native_failed\n    move-exception v8\n\n    :clone_fallback"));
}

#[test]
fn rss_native_session_uses_stock_single_chat_contract() {
    let bridge = read_template("rss/FoTokRssInboxBridge.smali");
    let adapter = include_str!("../compat/47.1.3/FoTokTikTokApi.smali");
    let factory = method_body(
        &bridge,
        ".method private static newNativeSession(Ljava/lang/Object;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;IJLandroid/content/Context;Ljava/lang/String;)LX/0BcL;",
    );
    let resolve_page_key = method_body(
        &bridge,
        ".method private static resolvePageKey(Ljava/lang/Object;Ljava/util/List;)LX/0BaM;",
    );

    assert!(factory.contains(".locals 43"));
    assert!(factory.contains("sget-object v2, LX/0BcW;->INSTANCE:LX/0BcW;"));
    assert!(factory.contains("new-instance v3, LX/0BcY;"));
    assert!(factory.contains("new-instance v6, LX/0Bcg;"));
    assert!(
        factory.contains("newSingleExtra(Ljava/lang/String;JLandroid/content/Context;)LX/0BcP;")
    );
    assert!(factory.contains("FoTokTikTokApi;->createRssSession("));
    assert!(adapter.contains(
        "invoke-direct/range {v0 .. v42}, LX/0BcL;-><init>(LX/0BaM;LX/0BcR;LX/0BcX;JLX/0Bce;Ljava/lang/String;Ljava/lang/CharSequence;LX/0Bcb;Ljava/lang/String;LX/0BcG;Ljava/lang/CharSequence;ZLX/0IUc;Ljava/lang/String;LX/0O28;LX/0BcH;Lcom/ss/android/ugc/aweme/im/message/content/SystemContent;Lcom/ss/android/ugc/aweme/im/chatlist/api/adapter/vo/rightview/VOLightInteractionEntryConf;LX/0O2E;LX/0Bch;LX/0Cc2;Ljava/lang/String;Lcom/ss/android/ugc/aweme/im/chatlist/api/adapter/vo/rightview/VORightOperationType;ZZZLX/0CbH;ZZZLjava/lang/String;Ljava/lang/CharSequence;ZZLX/0Cc3;Lcom/ss/android/ugc/aweme/im/common/model/RelationshipCelebrationTarget;Ljava/util/List;Ljava/lang/CharSequence;Lcom/ss/android/ugc/aweme/social/thought/api/model/ThoughtInfo;LX/0Cc4;LX/0BcP;)V"
    ));

    assert!(resolve_page_key.contains("instance-of v1, p0, LX/0Bcu;"));
    assert!(resolve_page_key.contains("const-string v1, \"LL\""));
    assert!(resolve_page_key.contains("LX/0BaX;->getKey()LX/0BaM;"));
    assert!(resolve_page_key.contains("LX/0BcI;->getPageKey()LX/0BaM;"));
}

#[test]
fn rss_vo_is_installed_without_reentering_stock_conversion() {
    let bridge = read_template("rss/FoTokRssInboxUiBridge.smali");
    let inject = method_body(
        &bridge,
        ".method public static injectSessionWrapper(Ljava/lang/Object;LX/0Bcu;Ljava/util/List;Ljava/util/List;Z)Ljava/util/List;",
    );

    assert!(inject.contains("invoke-virtual {p1}, LX/0Bcu;->LJIIIZ()LX/0C7E;"));
    assert!(inject.contains("LX/0C7E;->LIZ()Ljava/util/Map;"));
    assert!(inject.contains("invoke-virtual {p0}, LX/0BcL;->getKey()LX/0BcX;"));
    assert!(inject.contains(
        "invoke-interface {v0, v1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;"
    ));
    assert!(!bridge.contains("new-instance v0, LX/0r3p;"));
    assert!(!bridge.contains("LX/0h97;->LIZIZ(LX/0efr;Z)LX/0CcB;"));
}
