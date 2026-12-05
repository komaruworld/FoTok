use super::*;

#[test]
fn v48_filters_push_before_display_and_patches_once() {
    let input = concat!(
        ".class public final Lcom/ss/android/ugc/awemepushlib/manager/MessageShowHandler;\n",
        ".method public static LJIJJLI(Landroid/content/Context;LX/1U19;ZILandroid/app/Notification;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Landroid/content/Intent;LX/1U1W;)Z\n",
        "    .registers 29\n    const-string v0, \"realNotify\"\n",
        "    invoke-static {v7, v6}, Lcom/ss/android/ugc/awemepushlib/manager/MessageShowHandler;->LIZJ(ILandroid/app/Notification;)V\n",
        "    const/4 v0, 0x1\n    return v0\n.end method\n"
    );
    let (patched, count) = patch_fotok_notification_like_lists(input).unwrap();
    assert_eq!(count, 1);
    assert!(
        patched.find("FoTokNoticeRules;->hidePush").unwrap() < patched.find("realNotify").unwrap()
    );
    assert_eq!(
        patch_fotok_notification_like_lists(&patched).unwrap(),
        (patched.as_ref().into(), 0)
    );
    assert!(
        patch_fotok_notification_like_lists(&input.replace("realNotify", "different method"))
            .is_err()
    );
}

#[test]
fn patch_fotok_notification_like_lists_filters_modern_and_legacy_reads() {
    let smali = notification_list_reads_smali();

    let (patched, replacements) =
        patch_fotok_notification_like_lists(&smali).expect("patch notification item list reads");

    assert_eq!(replacements, 2);
    assert_eq!(
        patched.matches("# FOTOK_FILTER_NOTIFICATION_LIKES").count(),
        2
    );
    assert_eq!(
        patched
            .matches("FoTokNotificationFilter;->filterList(Ljava/util/List;)Ljava/util/List;")
            .count(),
        2
    );
    assert!(patched.contains("invoke-static/range {v15 .. v15}"));
    assert!(patched.contains("move-result-object v15"));
    assert!(patched.contains("invoke-static/range {p1 .. p1}"));
    assert!(patched.contains("move-result-object p1"));

    let (idempotent, idempotent_replacements) =
        patch_fotok_notification_like_lists(&patched).expect("repatch notification item reads");
    assert_eq!(idempotent_replacements, 0);
    assert_eq!(idempotent, patched);
}

#[test]
fn patch_fotok_notification_like_lists_fails_closed_on_partial_hook() {
    let partial = notification_list_reads_smali().replace(
        "    return-object v15",
        "    # FOTOK_FILTER_NOTIFICATION_LIKES\n    return-object v15",
    );

    assert!(patch_fotok_notification_like_lists(&partial).is_err());
}

#[test]
fn patch_fotok_notification_like_lists_ignores_unrelated_fields() {
    let smali = notification_list_reads_smali()
        .replace("NoticeItems;", "OtherItems;")
        .replace("NoticeResponse;", "OtherResponse;");

    let (patched, replacements) =
        patch_fotok_notification_like_lists(&smali).expect("ignore unrelated item lists");

    assert_eq!(replacements, 0);
    assert_eq!(patched, smali);
}

fn notification_list_reads_smali() -> String {
    r#".class public final Lcom/example/NotificationConsumer;
.super Ljava/lang/Object;

.method public final modern(Lcom/ss/android/ugc/aweme/notice/repo/list/bean/NoticeItems;)Ljava/util/List;
    .registers 16

    iget-object v15, p1, Lcom/ss/android/ugc/aweme/notice/repo/list/bean/NoticeItems;->items:Ljava/util/List;

    return-object v15
.end method

.method public final legacy(Lcom/ss/android/ugc/aweme/notice/repo/list/bean/NoticeResponse;)Ljava/util/List;
    .registers 3

    iget-object p1, p1, Lcom/ss/android/ugc/aweme/notice/repo/list/bean/NoticeResponse;->items:Ljava/util/List;

    return-object p1
.end method
"#
    .to_string()
}
