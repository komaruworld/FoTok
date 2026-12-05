use super::*;

#[test]
fn patch_fotok_count_getters_overrides_video_and_comment_counts() {
    let statistics_smali = r#".class public Lcom/ss/android/ugc/aweme/feed/model/AwemeStatistics;
.super Ljava/lang/Object;

.field public collectCount:J
.field public commentCount:J
.field public diggCount:J
.field public forwardCount:J
.field public playCount:J
.field public repostCount:J
.field public shareCount:J

.method public getCollectCount()J
    .registers 3

    iget-wide v0, p0, Lcom/ss/android/ugc/aweme/feed/model/AwemeStatistics;->collectCount:J

    return-wide v0
.end method

.method public getCommentCount()J
    .registers 3

    iget-wide v0, p0, Lcom/ss/android/ugc/aweme/feed/model/AwemeStatistics;->commentCount:J

    return-wide v0
.end method

.method public getDiggCount()J
    .registers 3

    iget-wide v0, p0, Lcom/ss/android/ugc/aweme/feed/model/AwemeStatistics;->diggCount:J

    return-wide v0
.end method

.method public getForwardCount()J
    .registers 3

    iget-wide v0, p0, Lcom/ss/android/ugc/aweme/feed/model/AwemeStatistics;->forwardCount:J

    return-wide v0
.end method

.method public getPlayCount()J
    .registers 3

    iget-wide v0, p0, Lcom/ss/android/ugc/aweme/feed/model/AwemeStatistics;->playCount:J

    return-wide v0
.end method

.method public getRepostCount()J
    .registers 3

    iget-wide v0, p0, Lcom/ss/android/ugc/aweme/feed/model/AwemeStatistics;->repostCount:J

    return-wide v0
.end method

.method public getShareCount()J
    .registers 3

    iget-wide v0, p0, Lcom/ss/android/ugc/aweme/feed/model/AwemeStatistics;->shareCount:J

    return-wide v0
.end method
"#;
    let comment_smali = r#".class public Lcom/ss/android/ugc/aweme/comment/model/Comment;
.super Ljava/lang/Object;

.field public diggCount:I
.field public replyCount:I
.field public replyCommentTotal:J

.method public getDiggCount()I
    .registers 2

    iget v0, p0, Lcom/ss/android/ugc/aweme/comment/model/Comment;->diggCount:I

    return v0
.end method

.method public getReplyCount()I
    .registers 2

    iget v0, p0, Lcom/ss/android/ugc/aweme/comment/model/Comment;->replyCount:I

    return v0
.end method

.method public getReplyCommentTotal()J
    .registers 3

    iget-wide v0, p0, Lcom/ss/android/ugc/aweme/comment/model/Comment;->replyCommentTotal:J

    return-wide v0
.end method
"#;

    let (patched_statistics, statistics_replacements) =
        patch_fotok_count_getters(statistics_smali).expect("patch statistics getters");
    assert_eq!(statistics_replacements, 7);
    assert_eq!(
        patched_statistics.matches("FoTokCountOverride;->").count(),
        7
    );
    assert!(patched_statistics.contains("FoTokCountOverride;->views(J)J"));
    assert!(patched_statistics.contains("FoTokCountOverride;->likes(J)J"));
    assert!(patched_statistics.contains("FoTokCountOverride;->comments(J)J"));
    assert!(patched_statistics.contains("FoTokCountOverride;->saves(J)J"));
    assert_eq!(
        patched_statistics
            .matches("FoTokCountOverride;->reposts(J)J")
            .count(),
        3
    );
    let (patched_comment, comment_replacements) =
        patch_fotok_count_getters(comment_smali).expect("patch comment getters");
    assert_eq!(comment_replacements, 3);
    assert!(patched_comment.contains("FoTokCountOverride;->likes(I)I"));
    assert!(patched_comment.contains("FoTokCountOverride;->replies(I)I"));
    assert!(patched_comment.contains("FoTokCountOverride;->replies(J)J"));

    let (second_statistics, second_statistics_replacements) =
        patch_fotok_count_getters(&patched_statistics).expect("patch statistics twice");
    assert_eq!(second_statistics_replacements, 0);
    assert_eq!(second_statistics, patched_statistics);

    let (second_comment, second_comment_replacements) =
        patch_fotok_count_getters(&patched_comment).expect("patch comment twice");
    assert_eq!(second_comment_replacements, 0);
    assert_eq!(second_comment, patched_comment);
}

#[test]
fn patch_fotok_zero_count_labels_respects_each_hide_setting() {
    for (class_descriptor, preference_key) in [
        (
            "Lcom/ss/android/ugc/aweme/feed/assem/digg/VideoDiggVM;",
            "fotok.hide_count.likes",
        ),
        (
            "Lcom/ss/android/ugc/aweme/feed/favorite/VideoFavoriteVM;",
            "fotok.hide_count.saves",
        ),
    ] {
        let smali = zero_count_label_smali(class_descriptor);

        let (patched, replacements) =
            patch_fotok_zero_count_labels(&smali).expect("patch zero-count label");

        assert_eq!(replacements, 1);
        assert!(patched.contains("# FOTOK_ZERO_COUNT_PREFERENCE"));
        assert!(patched.contains("    .registers 5"));
        assert!(patched.contains("fotok.enabled"));
        assert!(patched.contains(preference_key));
        assert_eq!(patched.matches("SharedPreferences;->getBoolean").count(), 2);
        assert!(patched.contains("    const-string v0, \"\""));
        assert!(patched.contains("    const-string v0, \"0\""));
        assert!(patched.contains("    return-object v0"));
        assert!(!patched.contains("FoTokCountOverride;->"));
    }
}

#[test]
fn patch_fotok_zero_count_labels_is_idempotent() {
    let smali = zero_count_label_smali("Lcom/ss/android/ugc/aweme/feed/assem/digg/VideoDiggVM;");
    let (patched, replacements) =
        patch_fotok_zero_count_labels(&smali).expect("patch zero-count label");
    assert_eq!(replacements, 1);

    let (second, second_replacements) =
        patch_fotok_zero_count_labels(&patched).expect("patch zero-count label twice");

    assert_eq!(second_replacements, 0);
    assert_eq!(second, patched);

    let marker_stripped = patched.replace("    # FOTOK_ZERO_COUNT_PREFERENCE\n", "");
    let (repackaged, repackaged_replacements) = patch_fotok_zero_count_labels(&marker_stripped)
        .expect("patch marker-stripped zero-count label");
    assert_eq!(repackaged_replacements, 1);
    assert_eq!(repackaged, patched);
}

#[test]
fn patch_fotok_zero_count_labels_migrates_unconditional_empty_text() {
    let old_method = concat!(
        ".method public final getZeroNumReplaceString()Ljava/lang/String;\n",
        "    .registers 2\n\n",
        "    # FOTOK_EMPTY_ZERO_COUNT\n",
        "    const-string v0, \"\"\n\n",
        "    return-object v0\n",
        ".end method\n"
    );
    let smali = format!(
        ".class public final Lcom/ss/android/ugc/aweme/feed/assem/digg/VideoDiggVM;\n{old_method}"
    );

    let (patched, replacements) =
        patch_fotok_zero_count_labels(&smali).expect("migrate unconditional zero label");

    assert_eq!(replacements, 1);
    assert!(!patched.contains("FOTOK_EMPTY_ZERO_COUNT"));
    assert!(patched.contains("FOTOK_ZERO_COUNT_PREFERENCE"));
    assert!(patched.contains("fotok.hide_count.likes"));
    assert!(patched.contains("const-string v0, \"0\""));
}

#[test]
fn patch_fotok_zero_count_labels_ignores_unrelated_classes() {
    let smali = zero_count_label_smali("Lcom/example/UnrelatedVideoVM;");

    let (patched, replacements) =
        patch_fotok_zero_count_labels(&smali).expect("ignore unrelated class");

    assert_eq!(replacements, 0);
    assert_eq!(patched, smali);
}

#[test]
fn patch_fotok_zero_count_labels_fails_closed_for_unexpected_target_shape() {
    let class_declaration =
        ".class public final Lcom/ss/android/ugc/aweme/feed/assem/digg/VideoDiggVM;\n";
    let missing_method_error = patch_fotok_zero_count_labels(class_declaration)
        .expect_err("target without zero-count method must fail");
    assert!(missing_method_error.to_string().contains("found 0"));

    let method = zero_count_label_method();
    let duplicate_methods = format!("{class_declaration}{method}\n{method}");
    let duplicate_method_error = patch_fotok_zero_count_labels(&duplicate_methods)
        .expect_err("target with duplicate zero-count methods must fail");
    assert!(duplicate_method_error.to_string().contains("found 2"));

    let incomplete_method = zero_count_label_method().replace(
        "    const-string v0, \"zero\"",
        "    # FOTOK_ZERO_COUNT_PREFERENCE\n    const-string v0, \"\"",
    );
    let incomplete_hook = format!("{class_declaration}{incomplete_method}");
    let incomplete_hook_error = patch_fotok_zero_count_labels(&incomplete_hook)
        .expect_err("incomplete zero-count hook must fail");
    assert!(
        incomplete_hook_error
            .to_string()
            .contains("hook is incomplete")
    );
}

fn zero_count_label_smali(class_descriptor: &str) -> String {
    format!(
        ".class public final {class_descriptor}\n{}",
        zero_count_label_method()
    )
}

fn zero_count_label_method() -> &'static str {
    r#".method public final getZeroNumReplaceString()Ljava/lang/String;
    .registers 2

    const-string v0, "zero"

    return-object v0
.end method
"#
}

#[test]
fn patch_fotok_comment_item_lists_filters_model_getter_and_setter() {
    let smali = r#".class public Lcom/ss/android/ugc/aweme/comment/model/CommentItemList;
.super Ljava/lang/Object;

.field public items:Ljava/util/List;

.method public getItems()Ljava/util/List;
    .registers 2

    iget-object v0, p0, Lcom/ss/android/ugc/aweme/comment/model/CommentItemList;->items:Ljava/util/List;

    return-object v0
.end method

.method public setItems(Ljava/util/List;)V
    .registers 2

    iput-object p1, p0, Lcom/ss/android/ugc/aweme/comment/model/CommentItemList;->items:Ljava/util/List;

    return-void
.end method
"#;

    let (patched, replacements) =
        patch_fotok_comment_item_lists(smali).expect("patch comment item list smali");

    assert_eq!(replacements, 2);
    assert!(patched.contains(
            "invoke-static {v0}, Ldev/fotok/bridge/FoTokCommentFilter;->filterList(Ljava/util/List;)Ljava/util/List;"
        ));
    assert!(patched.contains("    move-result-object v0"));
    assert!(patched.contains("    return-object v0"));
    assert!(patched.contains(
            "invoke-static {p1}, Ldev/fotok/bridge/FoTokCommentFilter;->filterList(Ljava/util/List;)Ljava/util/List;"
        ));
    assert!(patched.contains("    move-result-object p1"));
    assert!(patched.contains(
            "    iput-object p1, p0, Lcom/ss/android/ugc/aweme/comment/model/CommentItemList;->items:Ljava/util/List;"
        ));
}

#[test]
fn patch_fotok_comment_item_lists_filters_external_field_reads() {
    let smali = r#".class public final LX/FakeCommentConsumer;
.super Ljava/lang/Object;

.method public final LIZ(Lcom/ss/android/ugc/aweme/comment/model/CommentItemList;)Ljava/util/List;
    .registers 2

    iget-object v0, p1, Lcom/ss/android/ugc/aweme/comment/model/CommentItemList;->items:Ljava/util/List;

    return-object v0
.end method
"#;

    let (patched, replacements) =
        patch_fotok_comment_item_lists(smali).expect("patch comment item list smali");

    assert_eq!(replacements, 1);
    assert!(patched.contains(
            "invoke-static {v0}, Ldev/fotok/bridge/FoTokCommentFilter;->filterList(Ljava/util/List;)Ljava/util/List;"
        ));
    assert!(patched.contains("    move-result-object v0"));
    assert!(patched.contains("    return-object v0"));
}

#[test]
fn patch_fotok_comment_item_lists_skips_unrelated_items_fields() {
    let smali = r#".class public final LX/FakeCollectionConsumer;
.super Ljava/lang/Object;

.method public final LIZ(Lcom/ss/android/ugc/aweme/favorites/business/collection/CollectionListResponse;)Ljava/util/List;
    .registers 2

    iget-object v0, p1, Lcom/ss/android/ugc/aweme/favorites/business/collection/CollectionListResponse;->items:Ljava/util/List;

    return-object v0
.end method
"#;

    let (patched, replacements) =
        patch_fotok_comment_item_lists(smali).expect("patch comment item list smali");

    assert_eq!(replacements, 0);
    assert_eq!(patched, smali);
}

#[test]
fn patch_fotok_comment_item_lists_is_idempotent() {
    let smali = r#".class public Lcom/ss/android/ugc/aweme/comment/model/CommentItemList;
.super Ljava/lang/Object;

.field public items:Ljava/util/List;

.method public getItems()Ljava/util/List;
    .registers 2

    iget-object v0, p0, Lcom/ss/android/ugc/aweme/comment/model/CommentItemList;->items:Ljava/util/List;
    invoke-static {v0}, Ldev/fotok/bridge/FoTokCommentFilter;->filterList(Ljava/util/List;)Ljava/util/List;
    move-result-object v0

    return-object v0
.end method

.method public setItems(Ljava/util/List;)V
    .registers 2

    invoke-static {p1}, Ldev/fotok/bridge/FoTokCommentFilter;->filterList(Ljava/util/List;)Ljava/util/List;
    move-result-object p1
    iput-object p1, p0, Lcom/ss/android/ugc/aweme/comment/model/CommentItemList;->items:Ljava/util/List;

    return-void
.end method
"#;

    let (patched, replacements) =
        patch_fotok_comment_item_lists(smali).expect("patch comment item list smali");

    assert_eq!(replacements, 0);
    assert_eq!(patched, smali);
}

#[test]
fn patch_comment_timestamp_layout_only_changes_both_date_views() {
    let smali = r#".method public d9(IZ)V
    .registers 14
    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokCommentTime;->format(J)Ljava/lang/String;
    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    invoke-static {v7, v0}, Ldev/fotok/bridge/FoTokVersionText;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V
    invoke-static {v9, v0}, Ldev/fotok/bridge/FoTokVersionText;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V
    return-void
.end method
"#;

    let (patched, replacements) =
        super::super::transforms::patch_comment_timestamp_layout(smali).unwrap();
    assert_eq!(replacements, 2);
    assert_eq!(
        patched.matches("FoTokCommentTimeLayout;->setText").count(),
        2
    );
    assert!(patched.contains("{v9, v0}, Ldev/fotok/bridge/FoTokVersionText;->setText"));

    let (reapplied, replacements) =
        super::super::transforms::patch_comment_timestamp_layout(&patched).unwrap();
    assert_eq!(replacements, 0);
    assert_eq!(reapplied, patched);

    let legacy = smali.replace("d9(IZ)V", "U8(IZ)V").replacen(
        "invoke-static {v7, v0}",
        "invoke-static {v8, v0}",
        1,
    );
    let (patched, replacements) =
        super::super::transforms::patch_comment_timestamp_layout(&legacy).unwrap();
    assert_eq!(replacements, 2);
    assert!(patched.contains("{v8, v0}, Ldev/fotok/bridge/FoTokCommentTimeLayout;->setText"));
}

#[test]
fn patch_fotok_comment_timestamps_formats_both_current_comment_layouts() {
    let smali = comment_timestamp_cell_smali();

    let (patched, replacements) =
        patch_fotok_comment_timestamps(smali).expect("patch comment timestamps");

    assert_eq!(replacements, 2);
    assert_eq!(
        patched,
        smali
            .replace(
                "LX/0JDo;->LJFF(",
                "Ldev/fotok/bridge/FoTokCommentTime;->format("
            )
            .replace(
                "LX/07Ql;->LIZJ(",
                "Ldev/fotok/bridge/FoTokCommentTime;->format("
            )
    );
}

#[test]
fn patch_fotok_comment_timestamps_is_idempotent() {
    let (patched, replacements) = patch_fotok_comment_timestamps(comment_timestamp_cell_smali())
        .expect("patch comment timestamps");
    assert_eq!(replacements, 2);

    let (second, second_replacements) =
        patch_fotok_comment_timestamps(&patched).expect("patch comment timestamps twice");

    assert_eq!(second_replacements, 0);
    assert_eq!(second, patched);
}

#[test]
fn patch_fotok_comment_timestamps_rejects_incomplete_supported_layout() {
    let incomplete = comment_timestamp_cell_smali().replacen(
        "invoke-static {v0, v1, v7}, LX/07Ql;->LIZJ(JLandroid/content/Context;)Ljava/lang/String;",
        "invoke-static {v0, v1, v7}, LX/Fake;->format(JLandroid/content/Context;)Ljava/lang/String;",
        1,
    );

    let error = patch_fotok_comment_timestamps(&incomplete)
        .expect_err("incomplete supported layout must fail closed");

    assert!(
        error
            .to_string()
            .contains("expected 1 comment timestamp calls")
    );
}

fn comment_timestamp_cell_smali() -> &'static str {
    r#".class public Lcom/ss/android/ugc/aweme/commentv2/commentlist/powercell/BaseCommentCell;
.super Ljava/lang/Object;

.method public bind()V
    .registers 11

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/commentv2/commentlist/powercell/BaseCommentCell;->J6()Lcom/ss/android/ugc/aweme/comment/model/Comment;
    move-result-object v3
    invoke-virtual {v3}, Lcom/ss/android/ugc/aweme/comment/model/Comment;->getCreateTime()I
    move-result v0
    int-to-long v0, v0
    invoke-static {v0, v1}, LX/0JDo;->LJFF(J)Ljava/lang/String;
    move-result-object v0
    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/commentv2/commentlist/powercell/BaseCommentCell;->J6()Lcom/ss/android/ugc/aweme/comment/model/Comment;
    move-result-object v3
    invoke-virtual {v3}, Lcom/ss/android/ugc/aweme/comment/model/Comment;->getCreateTime()I
    move-result v0
    int-to-long v0, v0
    invoke-static {v0, v1, v7}, LX/07Ql;->LIZJ(JLandroid/content/Context;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
"#
}

#[test]
fn patch_fotok_settings_list_appends_hook_to_settings_cells() {
    let smali = r#".class public final LX/FakeSettings;
.super Ljava/lang/Object;

.method public final LIZ()Ljava/util/List;
    .registers 3

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, LX/RealCell;

    invoke-direct {v1}, LX/RealCell;-><init>()V

    check-cast v1, LX/1Mn9;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method
"#;

    let (patched, replacements) =
        patch_fotok_settings_list(smali).expect("patch settings list smali");

    assert_eq!(replacements, 1);
    assert!(patched.contains(
            "invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokSettingsHook;->appendIfSupported(Ljava/lang/Object;Ljava/util/List;)V"
        ));
    assert!(patched.contains("    return-object v0"));
}

#[test]
fn patch_fotok_settings_list_skips_rvmp_settings_group() {
    let smali = r#".class public abstract Lcom/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/BaseGroupSettingsVM;
.super Lcom/bytedance/assem/arch/viewModel/AssemViewModel;

.method public final PN2(Landroidx/fragment/app/Fragment;)Ljava/util/List;
    .registers 8

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object v5
.end method
"#;

    let (patched, replacements) =
        patch_fotok_settings_list(smali).expect("patch rvmp settings list smali");

    assert_eq!(replacements, 0);
    assert_eq!(patched, smali);
}

#[test]
fn patch_fotok_settings_list_is_idempotent() {
    let smali = r#".class public final LX/FakeSettings;
.super Ljava/lang/Object;

.method public final LIZ()Ljava/util/List;
    .registers 3

    new-instance v0, Ljava/util/ArrayList;

    check-cast v1, LX/1Mn9;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokSettingsHook;->appendIfSupported(Ljava/lang/Object;Ljava/util/List;)V

    return-object v0
.end method
"#;

    let (patched, replacements) =
        patch_fotok_settings_list(smali).expect("patch settings list smali");

    assert_eq!(replacements, 0);
    assert_eq!(patched, smali);
}

#[test]
fn patch_fotok_group_chat_visibility_enables_4593_inbox_gate() {
    let smali = r#".class public final LX/0CCO;
.super Ljava/lang/Object;

.method public static final LIZ()Z
    .registers 3

    invoke-static {}, LX/0CCO;->LIZIZ()Ljava/lang/Boolean;

    move-result-object v2

    sget-object v1, LX/0CCO;->LIZIZ:LX/1GLj;

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->LJFF(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method
"#;

    let (patched, replacements) =
        patch_fotok_group_chat_visibility(smali).expect("patch 45.9.3 group chat gate");

    assert_eq!(replacements, 1);
    assert!(patched.contains("FoTokGroups;->isEnabled()Z"));
    assert!(patched.contains("const/4 v0, 0x1"));
    assert!(patched.contains("return v0"));

    let (patched_again, second_replacements) =
        patch_fotok_group_chat_visibility(&patched).expect("repatch 45.9.3 group chat gate");
    assert_eq!(second_replacements, 0);
    assert_eq!(patched_again, patched);
}

#[test]
fn patch_fotok_group_chat_visibility_enables_overrides() {
    let smali = r#".class public final LX/0CCO;
.super Ljava/lang/Object;


# static fields
.field public static final LIZ:LX/03DT;

# direct methods
.method public static LIZ()Z
    .registers 1

    sget-object v0, LX/0CCO;->LIZ:LX/03DT;

    invoke-interface {v0}, LX/03DT;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    return v0

    :cond_10
    const/4 v0, 0x0

    return v0
.end method
"#;

    let (patched, replacements) =
        patch_fotok_group_chat_visibility(smali).expect("patch group chat visibility");

    assert_eq!(replacements, 1);
    assert!(patched.contains("FoTokGroups;->isEnabled()Z"));
    assert!(patched.contains("const/4 v0, 0x1"));
    assert!(patched.contains("return v0"));

    let (patched_again, second_replacements) =
        patch_fotok_group_chat_visibility(&patched).expect("patch group chat visibility twice");
    assert_eq!(second_replacements, 0);
    assert_eq!(patched_again, patched);
}
