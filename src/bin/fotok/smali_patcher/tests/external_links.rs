use super::*;

#[test]
fn external_links_patch_tiktok_46_2_3_targets_idempotently() {
    let router = r#".class public final LX/14xq;
.super Ljava/lang/Object;

.method public static LIZIZ(Landroid/content/Context;Lcom/bytedance/hybrid/spark/third/router/SparkThirdContext;)V
    .registers 8

    const-string v1, "ContainerId"
    const-string v0, "Context_startActivity_1"
    return-void
.end method
"#;
    let story = r#".class public final LX/1IEL;
.super Ljava/lang/Object;

.method public final LIZIZ(Lcom/ss/android/ugc/aweme/sticker/data/InteractStickerStruct;)V
    .registers 14

    const-string v0, "external_website_security_pop_up_window_show"
    return-void
.end method
"#;
    let activity = r#".class public final Lcom/bytedance/hybrid/spark/page/SparkActivity;
.super LX/1A1G;

.method public final onCreate(Landroid/os/Bundle;)V
    .registers 15

    const-string v11, "SparkContextContainerId"
    invoke-super {p0, p1}, LX/1A1G;->onCreate(Landroid/os/Bundle;)V
    invoke-virtual {p0}, Lcom/bytedance/hybrid/spark/page/SparkActivity;->LLLLZIL()Landroid/view/View;
    return-void
.end method
"#;

    for (source, marker, hook) in [
        (
            router,
            "# FOTOK_OPEN_SPARK_THIRD_EXTERNALLY",
            "openSparkThirdContext",
        ),
        (story, "# FOTOK_OPEN_STORY_LINK_EXTERNALLY", "openStoryLink"),
        (
            activity,
            "# FOTOK_OPEN_SPARK_ACTIVITY_EXTERNALLY",
            "openSparkActivity",
        ),
    ] {
        let (patched, replacements) =
            patch_fotok_external_links(source).expect("patch external-link target");
        assert_eq!(replacements, 1);
        assert!(patched.contains(marker));
        assert!(patched.contains(hook));
        assert!(patched.contains("if-eqz v0, :fotok_external_"));

        let (patched_again, second_replacements) =
            patch_fotok_external_links(&patched).expect("repatch external-link target");
        assert_eq!(second_replacements, 0);
        assert_eq!(patched_again, patched);
    }
}

#[test]
fn external_links_run_spark_activity_hook_after_super_on_create() {
    let smali = r#".class public final Lcom/bytedance/hybrid/spark/page/SparkActivity;
.super LX/1A1G;

.method public final onCreate(Landroid/os/Bundle;)V
    .registers 15

    const-string v11, "SparkContextContainerId"
    invoke-super {p0, p1}, LX/1A1G;->onCreate(Landroid/os/Bundle;)V
    const/4 v0, 0x0
    return-void
.end method
"#;

    let (patched, replacements) = patch_fotok_external_links(smali).expect("patch Spark activity");

    assert_eq!(replacements, 1);
    let super_call = patched.find("invoke-super").expect("super onCreate call");
    let hook = patched
        .find("FoTokExternalBrowser;->openSparkActivity")
        .expect("external browser hook");
    let original_body = patched.find("const/4 v0, 0x0").expect("original body");
    assert!(super_call < hook);
    assert!(hook < original_body);
}

#[test]
fn external_links_reject_partial_hooks() {
    let smali = r#".class public final LX/14xq;
.super Ljava/lang/Object;

.method public static LIZIZ(Landroid/content/Context;Lcom/bytedance/hybrid/spark/third/router/SparkThirdContext;)V
    .registers 8

    # FOTOK_OPEN_SPARK_THIRD_EXTERNALLY
    const-string v1, "ContainerId"
    const-string v0, "Context_startActivity_1"
    return-void
.end method
"#;

    let error = patch_fotok_external_links(smali).expect_err("reject partial external-link hook");
    assert!(error.to_string().contains("partial or duplicate"));
}
