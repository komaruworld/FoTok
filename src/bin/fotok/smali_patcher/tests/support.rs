use super::*;

#[test]
fn patch_open_debug_state_icon_replaces_both_stock_icon_fields() {
    let smali = r#".class public final LX/0HQM;
.super Ljava/lang/Object;

.field public final LLILLL:LX/08Bi;
.field public final LLILZLL:LX/08Bi;

.method public constructor <init>(Ljava/lang/Integer;Ljava/lang/Object;)V
    .registers 5

    sget-object v1, LX/0M9L;->LLLLLZL:LX/08Bi;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, LX/0HQM;->LLILLL:LX/08Bi;

    iput-object v1, p0, LX/0HQM;->LLILZLL:LX/08Bi;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    const-string v0, "OpenDebugCellState(eventSink="

    return-object v0
.end method
"#;

    let (patched, replacements) =
        patch_open_debug_state_icon(smali).expect("patch OpenDebug state icon");

    assert_eq!(replacements, 1);
    assert!(patched.contains("Ldev/fotok/bridge/FoTokSettingsIcon;->resourceId()I"));
    assert!(patched.contains("new-instance v1, LX/08Bi;"));
    assert!(patched.contains("invoke-direct {v1, v0}, LX/08Bi;-><init>(I)V"));
    assert!(!patched.contains("LX/0M9L;->LLLLLZL:LX/08Bi;"));

    let (repatched, repeated_replacements) =
        patch_open_debug_state_icon(&patched).expect("repatch OpenDebug state icon");
    assert_eq!(repeated_replacements, 0);
    assert_eq!(repatched, patched);
}

#[test]
fn patch_open_debug_state_icon_rejects_incomplete_state_shape() {
    let smali = r#".class public final LX/0HQM;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .registers 3

    sget-object v1, LX/0M9L;->LLLLLZL:LX/08Bi;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, LX/0HQM;->LLILLL:LX/08Bi;

    return-void
.end method

# OpenDebugCellState(eventSink=
"#;

    let (patched, replacements) =
        patch_open_debug_state_icon(smali).expect("reject incomplete state icon");

    assert_eq!(replacements, 0);
    assert_eq!(patched, smali);
}

#[test]
fn patch_tux_icon_drawable_resolver_wraps_resolved_drawable() {
    let smali = r#".class public Lcom/bytedance/tux/drawable/TuxIconDrawable;
.super Landroid/graphics/drawable/Drawable;

.field public LIZ:Landroid/graphics/drawable/Drawable;
.field public iconRes:I

.method public constructor <init>(Landroid/content/Context;I)V
    .registers 6

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    const/4 v2, 0x0

    move-object v1, v2

    iput-object v1, p0, Lcom/bytedance/tux/drawable/TuxIconDrawable;->LIZ:Landroid/graphics/drawable/Drawable;

    iput p2, p0, Lcom/bytedance/tux/drawable/TuxIconDrawable;->iconRes:I

    return-void
.end method

.method public final isStateful()Z
    .registers 2
    const/4 v0, 0x0
    return v0
.end method

.method public final onStateChange([I)Z
    .registers 3
    const/4 v0, 0x0
    return v0
.end method
"#;

    let (patched, replacements) =
        patch_tux_icon_drawable_resolver(smali).expect("patch Tux icon resolver");

    assert_eq!(replacements, 1);
    let resolver_offset = patched
        .find(
            "FoTokSettingsIcon;->resolve(Landroid/content/Context;I\
             Landroid/graphics/drawable/Drawable;)",
        )
        .expect("resolver call");
    let store_offset = patched
        .find("iput-object v1, p0, Lcom/bytedance/tux/drawable/TuxIconDrawable;->LIZ")
        .expect("drawable store");
    assert!(resolver_offset < store_offset);
    assert!(patched.contains("invoke-static {p1, p2, v1}"));
    assert!(patched.contains("move-result-object v1"));
    assert!(patched.contains("Drawable;->setState([I)Z"));
    assert!(patched.contains("iget-object v0, p0, Lcom/bytedance/tux/drawable/TuxIconDrawable;->LIZ:Landroid/graphics/drawable/Drawable;"));

    let (repatched, repeated_replacements) =
        patch_tux_icon_drawable_resolver(&patched).expect("repatch Tux icon resolver");
    assert_eq!(repeated_replacements, 0);
    assert_eq!(repatched, patched);
}

#[test]
fn patch_tux_icon_drawable_resolver_rejects_lookalike_class() {
    let smali = r#".class public Lcom/example/TuxIconDrawable;
.super Landroid/graphics/drawable/Drawable;

.method public constructor <init>(Landroid/content/Context;I)V
    .registers 4

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    iput-object v0, p0, Lcom/example/TuxIconDrawable;->icon:Landroid/graphics/drawable/Drawable;

    return-void
.end method
"#;

    let (patched, replacements) =
        patch_tux_icon_drawable_resolver(smali).expect("reject Tux lookalike");

    assert_eq!(replacements, 0);
    assert_eq!(patched, smali);
}

#[test]
fn patch_fotok_compose_support_menu_injects_open_debug_after_about() {
    let smali = r#".class public final LX/0lFx;
.super Ljava/lang/Object;

.method public final LJIIIIZZ()V
    .registers 15

    invoke-static/range {v9 .. v14}, LX/0l6l;->LIZIZ(ZZLcom/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/support/cells/AboutCellVM;LX/009W;II)V

    invoke-virtual {v6, v3}, LX/01XG;->LJJJJJL(Z)V

    goto :goto_49
.end method
"#;

    let (patched, replacements) =
        patch_fotok_compose_support_menu(smali).expect("patch compose support menu");

    assert_eq!(replacements, 1);
    assert!(patched.contains(
            "invoke-static/range {v9 .. v14}, LX/0lHM;->LIZIZ(ZZLcom/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/support/cells/OpenDebugCellVM;LX/009W;II)V"
        ));
}

#[test]
fn patch_fotok_compose_support_menu_adds_rvmp_open_debug_row() {
    let smali = r#".class public final Lcom/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/support/SupportGroupVM;
.super Lcom/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/BaseGroupSettingsVM;

.method public final defaultState()LX/005F;
    .registers 7

    sget-object v0, LX/1MWA;->ABOUT:LX/1MWA;

    invoke-virtual {v5, v0}, LX/05tj;->add(Ljava/lang/Object;)Z

    invoke-static {v5}, LX/148A;->LIZ(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method
"#;

    let (patched, replacements) =
        patch_fotok_compose_support_menu(smali).expect("patch rvmp support menu");

    assert_eq!(replacements, 2);
    assert!(patched.contains(
            "invoke-static {v5}, Ldev/fotok/bridge/FoTokSupportGroupHook;->appendOpenDebugRvmp(Ljava/util/List;)V"
        ));
}

#[test]
fn patch_fotok_compose_support_menu_adds_4582_open_debug_row() {
    let smali = r#".class public final Lcom/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/support/SupportGroupVM;
.super Lcom/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/BaseGroupSettingsVM;

.method public final defaultState()LX/00NO;
    .registers 7

    sget-object v0, LX/1MWA;->ABOUT:LX/1MWA;

    invoke-virtual {v5, v0}, LX/05tj;->add(Ljava/lang/Object;)Z

    invoke-static {v5}, LX/0VS4;->LIZ(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method
"#;

    let (patched, replacements) =
        patch_fotok_compose_support_menu(smali).expect("patch 45.8.2 support menu");

    assert_eq!(replacements, 2);
    assert!(patched.contains("sget-object v0, LX/1MWA;->OPEN_DEBUG:LX/1MWA;"));
    assert!(patched.contains("invoke-virtual {v5, v0}, LX/05tj;->add(Ljava/lang/Object;)Z"));
}

#[test]
fn patch_fotok_compose_support_menu_adds_4593_open_debug_after_filters() {
    let smali = r#".class public final Lcom/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/support/SupportGroupVM;
.super Lcom/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/BaseGroupSettingsVM;

.method public final defaultState()LX/00NO;
    .registers 7

    sget-object v0, LX/0pbL;->ABOUT:LX/0pbL;

    invoke-virtual {v5, v0}, LX/1525;->add(Ljava/lang/Object;)Z

    invoke-static {v5}, LX/0xyr;->LIZ(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, LX/1GNb;->LIZ(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, LX/1GNb;->LIZIZ(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    goto/16 :goto_8
.end method
"#;

    let (patched, replacements) =
        patch_fotok_compose_support_menu(smali).expect("patch 45.9.3 support menu");

    assert_eq!(replacements, 1);
    assert!(patched.contains("new-instance v5, Ljava/util/ArrayList;"));
    assert!(
            patched.contains(
                "invoke-static {v5}, Ldev/fotok/bridge/FoTokSupportGroupHook;->appendOpenDebugRvmp(Ljava/util/List;)V"
            )
        );
    assert!(patched.contains("move-object v1, v5"));

    let (repatched, second_replacements) =
        patch_fotok_compose_support_menu(&patched).expect("repatch 45.9.3 support menu");
    assert_eq!(second_replacements, 0);
    assert_eq!(repatched, patched);
}

#[test]
fn patch_fotok_compose_support_menu_adds_current_row_at_state_convergence() {
    let smali = r#".class public final Lcom/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/support/SupportGroupVM;
.super Lcom/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/BaseGroupSettingsVM;

.method public final defaultState()LX/004J;
    .registers 7

    sget-boolean v0, LX/058l;->LIZ:Z

    if-eqz v0, :cond_e

    invoke-static {}, LX/18z0;->getEntries()LX/0VNU;

    move-result-object v1

    :goto_8
    new-instance v0, LX/0Y9O;

    invoke-direct {v0, v1}, LX/0Y9O;-><init>(Ljava/util/List;)V

    return-object v0

    :cond_e
    invoke-static {v0}, LX/0sAa;->LIZIZ(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    goto/16 :goto_8
.end method
"#;

    let (patched, replacements) =
        patch_fotok_compose_support_menu(smali).expect("patch current support menu");

    assert_eq!(replacements, 1);
    assert!(patched.contains(concat!(
        ":goto_8\n",
        "    new-instance v0, Ljava/util/ArrayList;\n\n",
        "    invoke-direct {v0, v1}, ",
        "Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V\n\n",
        "    invoke-static {v0}, Ldev/fotok/bridge/FoTokSupportGroupHook;->",
        "appendOpenDebugRvmp(Ljava/util/List;)V\n\n",
        "    move-object v1, v0\n\n",
        "    new-instance v0, LX/0Y9O;"
    )));
    assert!(!patched.contains("->OPEN_DEBUG:"));

    let (repatched, second_replacements) =
        patch_fotok_compose_support_menu(&patched).expect("repatch current support menu");
    assert_eq!(second_replacements, 0);
    assert_eq!(repatched, patched);
}

#[test]
fn patch_fotok_compose_support_menu_intercepts_rvmp_open_debug_click() {
    let smali = r#".class public final synthetic LX/0lHO;
.super LX/1D2g;

.method public constructor <init>(Ljava/lang/Object;)V
    .registers 9

    const-string v5, "processEvent(Lcom/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/support/cells/OpenDebugCellEvent;)V"

    return-void
.end method

.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, LX/0MhD;

    instance-of v0, p1, LX/0lHP;

    if-eqz v0, :cond_10

    check-cast p1, LX/0lHP;

    sget-object v0, Lkotlin/Unit;->LIZ:Lkotlin/Unit;

    return-object v0

    :cond_10
    return-object p1
.end method
"#;

    let (patched, replacements) =
        patch_fotok_compose_support_menu(smali).expect("patch rvmp open debug click");

    assert_eq!(replacements, 1);
    assert!(patched.contains(
            "invoke-static {p1}, Ldev/fotok/bridge/FoTokSupportGroupHook;->openRvmpDebugEvent(LX/0lHP;)V"
        ));
}

#[test]
fn patch_fotok_compose_support_menu_rewrites_open_debug_title() {
    let smali = r#".class public final LX/0lHM;
.super Ljava/lang/Object;

.method public static final LIZ(LX/0lHN;LX/009W;)V
    .registers 12

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    return-void
.end method

.method public static final LIZIZ(ZZLcom/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/support/cells/OpenDebugCellVM;LX/009W;II)V
    .registers 6

    return-void
.end method
"#;

    let (patched, replacements) =
        patch_fotok_compose_support_menu(smali).expect("patch open debug title");

    assert_eq!(replacements, 2);
    assert!(patched.contains(
            "invoke-static {v5, v11}, Ldev/fotok/bridge/FoTokSupportGroupHook;->rewriteTitle(LX/0lHN;Ljava/lang/String;)Ljava/lang/String;"
        ));
}

#[test]
fn patch_fotok_compose_support_menu_rewrites_4593_open_debug_title() {
    let smali = r#".class public final LX/0lHM;
.super Ljava/lang/Object;

.method public static final LIZ(LX/0lHN;LX/08qJ;)V
    .registers 12

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    return-void
.end method
"#;

    let (patched, replacements) =
        patch_fotok_compose_support_menu(smali).expect("patch 45.9.3 title");

    assert_eq!(replacements, 2);
    assert!(patched.contains("const-string v11, \"FoTok\""));
    assert!(patched.contains("FoTokSupportGroupHook;->rewriteTitle("));
}

#[test]
fn patch_fotok_compose_support_menu_rewrites_4582_zero_title() {
    let smali = r#".class public final LX/0lHM;
.super Ljava/lang/Object;

.method public static final LIZ(LX/0lHN;ZZLX/009W;I)V
    .registers 13

    move-object v5, p0
    move-object v1, p3
    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    return-void
.end method
"#;

    let (patched, replacements) =
        patch_fotok_compose_support_menu(smali).expect("patch 45.8.2 zero title");

    assert_eq!(replacements, 3);
    assert!(patched.contains(
            "invoke-static {v5, v11}, Ldev/fotok/bridge/FoTokSupportGroupHook;->rewriteTitle4582(LX/0lHN;Ljava/lang/String;)Ljava/lang/String;"
        ));
}

#[test]
fn patch_fotok_compose_support_menu_highlights_4582_fotok_title() {
    let smali = r#".class public final LX/0lHM;
.super Ljava/lang/Object;

.method public static final LIZ(LX/0lHN;ZZLX/009W;I)V
    .registers 13

    move-object v5, p0
    move-object v1, p3
    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    :cond_77
    invoke-static {v0, v6}, LX/0l6D;->LJFF(LX/05yG;LX/009W;)LX/0krt;

    move-result-object v18

    return-void
.end method
"#;

    let (patched, replacements) =
        patch_fotok_compose_support_menu(smali).expect("patch 45.8.2 FoTok highlight");

    assert_eq!(replacements, 4);
    assert!(patched.contains(
            "invoke-static {v0, v11}, Ldev/fotok/bridge/FoTokSupportGroupHook;->highlightStyle4582(LX/05yG;Ljava/lang/String;)LX/05yG;"
        ));
    assert!(patched.contains("invoke-static {v0, v6}, LX/0l6D;->LJFF(LX/05yG;LX/009W;)LX/0krt;"));
}

#[test]
fn patch_fotok_compose_support_menu_marks_open_debug_state() {
    let smali = r#".class public final Lcom/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/support/cells/OpenDebugCellVM;
.super Ljava/lang/Object;

.method public final defaultState()LX/06mi;
    .registers 6

    invoke-direct {v4, v2, v3, v1}, LX/0lHN;-><init>(Ljava/lang/Integer;LX/0lHO;Lkotlin/jvm/internal/AwS626S0100000_20_I1;)V

    return-object v4
.end method
"#;

    let (patched, replacements) =
        patch_fotok_compose_support_menu(smali).expect("patch open debug state");

    assert_eq!(replacements, 1);
    assert!(patched.contains(
            "invoke-static {v4}, Ldev/fotok/bridge/FoTokSupportGroupHook;->patchOpenDebugState(LX/0lHN;)V"
        ));
}

#[test]
fn patch_fotok_compose_support_menu_marks_4582_open_debug_state() {
    let smali = r#".class public final Lcom/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/support/cells/OpenDebugCellVM;
.super Ljava/lang/Object;

.method public final defaultState()LX/00NO;
    .registers 6

    invoke-direct {v4, v2, v3, v1}, LX/0lHN;-><init>(Ljava/lang/Integer;LX/0lHO;Lkotlin/jvm/internal/AwS626S0100000_20_I1;)V

    .line 42
    return-object v4
.end method
"#;

    let (patched, replacements) =
        patch_fotok_compose_support_menu(smali).expect("patch 45.8.2 open debug state");

    assert_eq!(replacements, 1);
    assert!(patched.contains("invoke-virtual {v4, v0}, LX/0lHN;->setKey(Ljava/lang/String;)V"));
    assert!(patched.contains("iput-object v0, v4, LX/0lHN;->LLJJJJJIL:Ljava/lang/String;"));
    assert!(patched.contains("iput-object v0, v4, LX/0lHN;->LLJJJIL:Ljava/lang/String;"));
    assert!(patched.contains("iput-object v0, v4, LX/0lHN;->LLJJIJIIJIL:Ljava/lang/Integer;"));
}

#[test]
fn patch_fotok_compose_support_menu_intercepts_open_debug_click() {
    let smali = r#".class public Lkotlin/jvm/internal/AwS408S0200000_3;
.super LX/0NFI;

.method public static final invoke$59(Lkotlin/jvm/internal/AwS408S0200000_3;)Ljava/lang/Object;
    .registers 4

    iget-object v0, p0, Lkotlin/jvm/internal/AwS408S0200000_3;->l0:Ljava/lang/Object;

    check-cast v0, LX/0lHN;

    iget-object v2, v0, LX/0lHN;->LL:Lkotlin/jvm/functions/Function1;

    return-object v0
.end method
"#;

    let (patched, replacements) =
        patch_fotok_compose_support_menu(smali).expect("patch open debug click");

    assert_eq!(replacements, 1);
    assert!(patched.contains(
            "invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokSupportGroupHook;->openIfFoTok(LX/0lHN;Landroid/content/Context;)Z"
        ));
}

#[test]
fn patch_fotok_compose_support_menu_intercepts_4582_open_debug_click() {
    let smali = r#".class public final synthetic LX/0lHO;
.super LX/1CEQ;

.method public constructor <init>(Ljava/lang/Object;)V
    .registers 9

    const-string v5, "processEvent(Lcom/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/support/cells/OpenDebugCellEvent;)V"

    return-void
.end method

.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, LX/0lHS;

    iget-object v0, p0, LX/0u77;->receiver:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p1, LX/0lHP;

    if-eqz v0, :cond_10

    check-cast p1, LX/0lHP;

    sget-object v0, Lkotlin/Unit;->LIZ:Lkotlin/Unit;

    return-object v0

    :cond_10
    new-instance v0, LX/0AQB;

    invoke-direct {v0}, LX/0AQB;-><init>()V

    throw v0
.end method
"#;

    let (patched, replacements) =
        patch_fotok_compose_support_menu(smali).expect("patch 45.8.2 open debug click");

    assert_eq!(replacements, 2);
    assert!(patched.contains("iget-object v0, p1, LX/0lHP;->LIZ:Landroid/content/Context;"));
    assert!(patched.contains(
            "invoke-static {v0}, Ldev/fotok/bridge/FoTokSettingsLauncher;->open(Landroid/content/Context;)V"
        ));
}

#[test]
fn patch_fotok_compose_support_menu_intercepts_4593_open_debug_click() {
    let smali = r#".class public final synthetic LX/0lHO;
.super LX/1JSd;
# OpenDebugCellVM click sink

.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, LX/06xJ;

    iget-object v0, p0, LX/1JSe;->receiver:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p1, LX/05Ba;

    if-eqz v0, :cond_10

    check-cast p1, LX/05Ba;

    sget-object v0, Lkotlin/Unit;->LIZ:Lkotlin/Unit;

    return-object v0

    :cond_10
    new-instance v0, LX/07BP;

    invoke-direct {v0}, LX/07BP;-><init>()V

    throw v0
.end method
"#;

    let (patched, replacements) =
        patch_fotok_compose_support_menu(smali).expect("patch 45.9.3 open debug click");

    assert_eq!(replacements, 1);
    assert!(patched.contains("iget-object p1, p1, LX/05Ba;->LIZ:Landroid/content/Context;"));
    assert!(patched.contains(
            "invoke-static {p1}, Ldev/fotok/bridge/FoTokSettingsLauncher;->open(Landroid/content/Context;)V"
        ));
}

#[test]
fn patch_fotok_compose_support_menu_intercepts_current_open_debug_event() {
    let smali = r#".class public final synthetic LX/0GUf;
.super LX/1Dm7;

.method public constructor <init>(Ljava/lang/Object;)V
    .registers 9

    const-class v3, Lcom/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/support/cells/OpenDebugCellVM;

    const-string v4, "processEvent"

    const-string v5, "processEvent(Lcom/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/support/cells/OpenDebugCellEvent;)V"

    return-void
.end method

.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, LX/0Fv3;

    iget-object v0, p0, LX/1DmB;->receiver:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p1, LX/0Fv2;

    if-eqz v0, :cond_10

    check-cast p1, LX/0Fv2;

    sget-object v0, Lkotlin/Unit;->LIZ:Lkotlin/Unit;

    return-object v0

    :cond_10
    return-object p1
.end method
"#;

    let (patched, replacements) =
        patch_fotok_compose_support_menu(smali).expect("patch current open debug event");

    assert_eq!(replacements, 1);
    assert!(patched.contains("iget-object p1, p1, LX/0Fv2;->LIZ:Landroid/content/Context;"));
    assert!(patched.contains(
            "invoke-static {p1}, Ldev/fotok/bridge/FoTokSettingsLauncher;->open(Landroid/content/Context;)V"
        ));

    let (repatched, second_replacements) =
        patch_fotok_compose_support_menu(&patched).expect("repatch current open debug event");
    assert_eq!(second_replacements, 0);
    assert_eq!(repatched, patched);
}

#[test]
fn patch_fotok_compose_support_menu_intercepts_current_open_debug_action() {
    let smali = r#".class public final Lkotlin/jvm/internal/AwS641S0100000_6;
.super Ljava/lang/Object;

.method public static final invoke$153(Lkotlin/jvm/internal/AwS641S0100000_6;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iget-object p0, p0, Lkotlin/jvm/internal/AwS641S0100000_6;->l0:Ljava/lang/Object;

    check-cast p0, Lcom/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/support/cells/OpenDebugCellVM;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p0, Lkotlin/Unit;->LIZ:Lkotlin/Unit;

    return-object p0
.end method
"#;

    let (patched, replacements) =
        patch_fotok_compose_support_menu(smali).expect("patch current open debug action");

    assert_eq!(replacements, 1);
    assert!(patched.contains("check-cast p1, Landroid/content/Context;"));
    assert!(patched.contains(
            "invoke-static {p1}, Ldev/fotok/bridge/FoTokSettingsLauncher;->open(Landroid/content/Context;)V"
        ));

    let (repatched, second_replacements) =
        patch_fotok_compose_support_menu(&patched).expect("repatch current open debug action");
    assert_eq!(second_replacements, 0);
    assert_eq!(repatched, patched);
}

#[test]
fn patch_fotok_compose_support_menu_rewrites_current_state_title() {
    let smali = r#".class public final LX/0HQM;
.super Ljava/lang/Object;
.implements LX/004J;

.field public final LL:Lkotlin/jvm/functions/Function1;

.field public final LLIZ:Ljava/lang/String;

.field public final LLIZLLLIL:Lkotlin/jvm/functions/Function2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function2<",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.method public final LIZIZ()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, LX/0HQM;->LLIZ:Ljava/lang/String;

    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    const-string v0, "OpenDebugCellState(eventSink="

    const-string v0, ", titleValue="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, LX/0HQM;->LLIZ:Ljava/lang/String;

    const-string v0, ", action="

    return-object v0
.end method
"#;

    let (patched, replacements) =
        patch_fotok_compose_support_menu(smali).expect("patch current state title");

    assert_eq!(replacements, 1);
    assert!(patched.contains(concat!(
        ".method public final LIZIZ()Ljava/lang/String;\n",
        "    .registers 2\n\n",
        "    const-string v0, \"FoTok\"\n\n",
        "    return-object v0"
    )));

    let (repatched, second_replacements) =
        patch_fotok_compose_support_menu(&patched).expect("repatch current state title");
    assert_eq!(second_replacements, 0);
    assert_eq!(repatched, patched);
}

#[test]
fn patch_fotok_compose_support_menu_rewrites_current_compose_title() {
    let smali = r#".class public final LX/0t2t;
.super Ljava/lang/Object;

.method public static final LIZ(LX/0HQM;ZZLX/009W;I)V
    .registers 40

    move-object/from16 v5, p0

    move-result-object v1

    check-cast v1, Landroid/content/Context;

    iget-object v0, v5, LX/0HQM;->LLILZ:Ljava/lang/Integer;

    if-eqz v0, :cond_e5

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :goto_6c
    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    return-void
.end method

.method public static final LIZIZ(ZZLcom/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/support/cells/OpenDebugCellVM;LX/009W;II)V
    .registers 26

    return-void
.end method
"#;

    let (patched, replacements) =
        patch_fotok_compose_support_menu(smali).expect("patch current compose title");

    assert_eq!(replacements, 1);
    assert!(patched.contains(concat!(
        "invoke-virtual {v1, v0}, ",
        "Landroid/content/Context;->getString(I)Ljava/lang/String;\n\n",
        "    move-result-object v11\n\n",
        "    const-string v11, \"FoTok\""
    )));

    let (repatched, second_replacements) =
        patch_fotok_compose_support_menu(&patched).expect("repatch current compose title");
    assert_eq!(second_replacements, 0);
    assert_eq!(repatched, patched);
}

#[test]
fn patch_fotok_compose_support_menu_intercepts_4593_open_debug_click_with_line_directives() {
    let smali = r#".class public final synthetic LX/0lHO;
.super LX/1JSd;

.method public constructor <init>(Ljava/lang/Object;)V
    .registers 2

    const-class v0, Lcom/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/support/cells/OpenDebugCellVM;

    return-void
.end method

.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, LX/06xJ;

    iget-object v0, p0, LX/1JSe;->receiver:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 42
    instance-of v0, p1, LX/05Ba;

    .line 43
    if-eqz v0, :cond_10

    .line 44
    check-cast p1, LX/05Ba;

    .line 45
    sget-object v0, Lkotlin/Unit;->LIZ:Lkotlin/Unit;

    .line 46
    return-object v0

    :cond_10
    new-instance v0, LX/07BP;

    invoke-direct {v0}, LX/07BP;-><init>()V

    throw v0
.end method
"#;

    let (patched, replacements) = patch_fotok_compose_support_menu(smali)
        .expect("patch 45.9.3 open debug click with line directives");

    assert_eq!(replacements, 1);
    assert!(patched.contains(
            "invoke-static {p1}, Ldev/fotok/bridge/FoTokSettingsLauncher;->open(Landroid/content/Context;)V"
        ));
}

#[test]
fn fotok_support_group_hook_rewrites_open_debug_title_unconditionally() {
    assert!(FOTOK_SUPPORT_GROUP_HOOK_SMALI.contains(r#"const-string p1, "FoTok""#));
    assert!(!FOTOK_SUPPORT_GROUP_HOOK_SMALI.contains("rewriteTitle called"));
}

#[test]
fn fotok_support_group_hook_resolves_the_open_debug_enum_by_name() {
    assert!(FOTOK_SUPPORT_GROUP_HOOK_SMALI.contains(
        "Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;"
    ));
    assert!(FOTOK_SUPPORT_GROUP_HOOK_SMALI.contains(r#"const-string v2, "OPEN_DEBUG""#));
    assert!(!FOTOK_SUPPORT_GROUP_HOOK_SMALI.contains("LX/0pbL;"));
    assert!(!FOTOK_SUPPORT_GROUP_HOOK_SMALI.contains("LX/18z0;"));
}

#[test]
fn patch_fotok_version_footer_wraps_text_view_labels() {
    let smali = r#".class public final LX/FakeFooter;
.super Ljava/lang/Object;

.method public final LIZ(Landroid/widget/TextView;Ljava/lang/CharSequence;)V
    .registers 3

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
"#;

    let (patched, replacements) =
        patch_fotok_version_footer(smali).expect("patch footer text smali");

    assert_eq!(replacements, 1);
    assert!(patched.contains(
            "invoke-static {p1, p2}, Ldev/fotok/bridge/FoTokVersionText;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V"
        ));
    assert!(!patched.contains("    move-result-object p2"));
    assert!(!patched.contains(
        "    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V"
    ));
}

#[test]
fn patch_fotok_version_footer_is_idempotent() {
    let smali = r#".class public final LX/FakeFooter;
.super Ljava/lang/Object;

.method public final LIZ(Landroid/widget/TextView;Ljava/lang/CharSequence;)V
    .registers 3

    invoke-static {p1, p2}, Ldev/fotok/bridge/FoTokVersionText;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    return-void
.end method
"#;

    let (patched, replacements) =
        patch_fotok_version_footer(smali).expect("patch footer text smali");

    assert_eq!(replacements, 0);
    assert_eq!(patched, smali);
}

#[test]
fn patch_fotok_compose_version_footer_wraps_native_version_label() {
    let smali = r#".class public final LX/0l6D;
.super Ljava/lang/Object;

.method public static final LIZIZ(LX/0l6E;LX/009W;I)V
    .registers 32

    const v7, 0x7f117241

    invoke-static {}, LX/02pM;->LJFF()Ljava/lang/String;

    invoke-static {}, LX/02pM;->LJ()J

    :cond_442
    check-cast v4, Ljava/lang/String;

    invoke-virtual {v0, v1}, LX/01XG;->LJJJJJL(Z)V

    const v5, -0x6815fd56

    return-void
.end method
"#;

    let (patched, replacements) =
        patch_fotok_compose_version_footer(smali).expect("patch native Compose version footer");

    assert_eq!(replacements, 1);
    assert!(patched.contains(
        "invoke-static {v4}, Ldev/fotok/bridge/FoTokVersionText;->append(Ljava/lang/String;)Ljava/lang/String;"
    ));
    assert!(patched.contains("    move-result-object v4"));

    let (repatched, repeated_replacements) = patch_fotok_compose_version_footer(&patched)
        .expect("repatch native Compose version footer");
    assert_eq!(repeated_replacements, 0);
    assert_eq!(repatched, patched);
}

#[test]
fn patch_fotok_compose_version_footer_rejects_unrelated_class() {
    let smali = r#".class public final LX/Unrelated;
.super Ljava/lang/Object;

.method public static final LIZIZ(LX/0l6E;LX/009W;I)V
    .registers 32

    const v7, 0x7f117241

    invoke-static {}, LX/02pM;->LJFF()Ljava/lang/String;

    invoke-static {}, LX/02pM;->LJ()J

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v0, v1}, LX/01XG;->LJJJJJL(Z)V

    const v5, -0x6815fd56

    return-void
.end method
"#;

    let (patched, replacements) =
        patch_fotok_compose_version_footer(smali).expect("reject unrelated Compose class");

    assert_eq!(replacements, 0);
    assert_eq!(patched, smali);
}
