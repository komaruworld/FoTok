use super::*;

const INNER_PUSH_METHOD: &str = r#".class public final LX/0FDU;
.super Ljava/lang/Object;

.method public static LIZLLL(LX/1HbV;Lcom/ss/android/ugc/aweme/innerpush/api/model/InnerPushUITemplate;Landroid/content/Context;)V
    .registers 18

    move-object/from16 v4, p2

    :cond_1d9
    const v0, 0x7f118e1f

    invoke-virtual {v4, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_1a2
    invoke-virtual {p1, v0}, Lcom/ss/android/ugc/aweme/innerpush/api/model/InnerPushUITemplate;->setRightBtnText(Ljava/lang/String;)V

    return-void
.end method
"#;

const SECOND_INNER_PUSH_METHOD: &str = r#".class public final LX/0FDU;
.super Ljava/lang/Object;

.method public static LIZIZ(LX/1HbV;Lcom/ss/android/ugc/aweme/innerpush/api/model/InnerPushUITemplate;Landroid/content/Context;)V
    .registers 6

    move-object v2, p2
    const v0, 0x7f11440b
    invoke-virtual {v2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v1
    return-void
.end method
"#;

#[test]
fn missing_inner_push_string_uses_neutral_fallback_once() {
    let (patched, replacements) =
        patch_fotok_missing_inner_push_string(INNER_PUSH_METHOD).expect("patch inner-push string");

    assert_eq!(replacements, 1);
    assert!(!patched.contains("const-string v1, \"\""));
    assert!(patched.contains(concat!(
        "invoke-static {v4, v0}, Ldev/fotok/bridge/FoTokResources;->",
        "getInnerPushString(Landroid/content/Context;I)",
        "Ljava/lang/String;"
    )));
    assert!(!patched.contains(
        "invoke-virtual {v4, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;"
    ));

    let (repatched, second_replacements) =
        patch_fotok_missing_inner_push_string(&patched).expect("repatch inner-push string");
    assert_eq!(second_replacements, 0);
    assert_eq!(repatched, patched);
}

#[test]
fn missing_inner_push_string_does_not_patch_another_class() {
    let unrelated = INNER_PUSH_METHOD.replace("LX/0FDU;", "LX/Other;");

    let (patched, replacements) =
        patch_fotok_missing_inner_push_string(&unrelated).expect("inspect unrelated class");

    assert_eq!(replacements, 0);
    assert_eq!(patched, unrelated);
}

#[test]
fn missing_inner_push_strings_cover_current_and_legacy_resource_ids() {
    let (patched, replacements) =
        patch_fotok_missing_inner_push_string(SECOND_INNER_PUSH_METHOD).expect("patch second ID");

    assert_eq!(replacements, 1);
    assert!(patched.contains("invoke-static {v2, v0}, Ldev/fotok/bridge/FoTokResources;"));
    assert!(patched.contains(".registers 6"));
    assert!(patched.contains("move-result-object v1"));
}

#[test]
fn missing_inner_push_string_covers_both_48_notification_paths_without_clobbering_registers() {
    let source = include_str!(concat!(
        env!("CARGO_MANIFEST_DIR"),
        "/tests/fixtures/inner_push/48.0.4.smali"
    ));
    let (patched, count) = patch_fotok_missing_inner_push_string(source).unwrap();
    assert_eq!(count, 2);
    let expected = source
        .replace(
            "invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;",
            "invoke-static {v2, v3}, Ldev/fotok/bridge/FoTokResources;->getInnerPushString(Landroid/content/Context;I)Ljava/lang/String;",
        )
        .replace(
            "invoke-virtual {v4, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;",
            "invoke-static {v4, v0}, Ldev/fotok/bridge/FoTokResources;->getInnerPushString(Landroid/content/Context;I)Ljava/lang/String;",
        );
    assert_eq!(patched, expected);
    assert_eq!(
        patch_fotok_missing_inner_push_string(&patched).unwrap(),
        (patched.as_ref().into(), 0)
    );
}

#[test]
fn missing_inner_push_string_preserves_unrelated_ids_and_mismatched_registers() {
    for source in [
        INNER_PUSH_METHOD.replace("0x7f118e1f", "0x7f112a46"),
        INNER_PUSH_METHOD.replace("{v4, v0}", "{v4, v2}"),
    ] {
        assert_eq!(
            patch_fotok_missing_inner_push_string(&source).unwrap(),
            (source.as_str().into(), 0)
        );
    }
}

#[test]
fn patch_dir_materializes_obfuscation_safe_resource_fallback_bridge() {
    let dir = std::env::temp_dir().join(format!(
        "fotok-smali-patcher-{}-resource-fallback",
        std::process::id()
    ));
    if dir.exists() {
        fs::remove_dir_all(&dir).expect("clean old temp dir");
    }
    fs::create_dir_all(dir.join("smali")).expect("create smali root");

    patch_dir_with_options_and_obfuscation(
        &dir,
        PatchOptions::default(),
        "resource-fallback-test-seed",
    )
    .expect("materialize obfuscated FoTok bridge");

    let resources = fs::read_to_string(dir.join("smali/dev/fotok/bridge/FoTokResources.smali"))
        .expect("read resource fallback bridge");
    assert!(resources.contains(
        ".method public static getStringOrFallback(Landroid/content/Context;ILjava/lang/String;)Ljava/lang/String;"
    ));
    assert!(resources.contains(
        ".method public static getInnerPushString(Landroid/content/Context;I)Ljava/lang/String;"
    ));
    assert!(resources.contains(".catch Landroid/content/res/Resources$NotFoundException;"));

    fs::remove_dir_all(dir).expect("remove temp dir");
}
