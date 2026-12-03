mod support;

use std::collections::BTreeMap;
use std::fs;
use std::path::PathBuf;

fn bridge_directory() -> PathBuf {
    PathBuf::from(env!("CARGO_MANIFEST_DIR")).join("android/smali/dev/fotok/bridge")
}

#[test]
fn interface_actions_have_unambiguous_names_and_distinct_artwork() {
    let catalog = include_str!("../assets/icons/interface-glyphs.tsv");
    let mut aliases = BTreeMap::new();
    for row in catalog.lines().filter(|line| !line.starts_with('#')) {
        let fields: Vec<_> = row.split('\t').collect();
        assert_eq!(fields.len(), 4, "{row}");
        for alias in fields[0].split_whitespace() {
            assert!(aliases.insert(alias, fields[1..].to_vec()).is_none());
        }
    }

    for (first, second) in [
        ("paperplane", "arrow_turn_up_left"),
        ("microphone", "microphone_slash"),
        ("bell", "bell_slash"),
        ("camera", "flip_camera"),
    ] {
        for (left, right) in aliases[first].iter().zip(&aliases[second]) {
            assert_ne!(left, right, "{first} and {second}");
        }
    }
}

#[test]
fn appearance_icon_page_offers_default_and_four_bundled_packs() {
    let bridge_directory = bridge_directory();
    let appearance_ui = fs::read_to_string(bridge_directory.join("settings/FoTokSectionUi.smali"))
        .expect("read appearance UI");
    let ab_flags_ui =
        fs::read_to_string(bridge_directory.join("experiments/FoTokBetaFlagsUi.smali"))
            .expect("read A/B flags UI");
    let activity =
        fs::read_to_string(bridge_directory.join("settings/FoTokSettingsActivity.smali"))
            .expect("read settings activity");
    let icon_ui =
        fs::read_to_string(bridge_directory.join("appearance/icons/FoTokIconPackUi.smali"))
            .expect("read icon-pack UI");

    assert!(appearance_ui.contains("FoTokIconPackOpenClick"));
    assert!(appearance_ui.contains("Material Symbols, Simple Icons"));
    assert!(!ab_flags_ui.contains("FoTokIconPackOpenClick"));
    assert!(activity.contains(r#"const-string v1, "icons""#));
    assert!(activity.contains("FoTokIconPackUi;->iconPage"));
    assert!(icon_ui.contains("Material Symbols"));
    assert!(icon_ui.contains("Simple Icons"));
    assert!(icon_ui.contains("Font Awesome"));
    assert!(icon_ui.contains("Solar Icons (480 Design)"));
    assert!(icon_ui.contains(r#"const-string v5, "solar""#));
    assert!(appearance_ui.contains("Solar Icons"));
    assert!(icon_ui.contains("CC BY 4.0"));
    assert!(icon_ui.contains(
        r#"\u041e\u0440\u0438\u0433\u0438\u043d\u0430\u043b\u044c\u043d\u044b\u0435 TikTok-\u0438\u043a\u043e\u043d\u043a\u0438"#
    ));
}

#[test]
fn bundled_packs_cover_every_supported_tiktok_icon_slot() {
    let icon_paths =
        fs::read_to_string(bridge_directory().join("appearance/icons/FoTokIconPaths.smali"))
            .expect("read bundled icon paths");
    let solar_paths =
        fs::read_to_string(bridge_directory().join("appearance/icons/FoTokSolarIconPaths.smali"))
            .expect("read Solar icon paths");
    let slots = [
        "bottom_home",
        "bottom_discover",
        "bottom_friends",
        "bottom_home_filled",
        "bottom_friends_filled",
        "bottom_discover_filled",
        "bottom_inbox_filled",
        "bottom_profile_filled",
        "bottom_create",
        "bottom_inbox",
        "bottom_profile",
        "top_live",
        "top_search",
        "profile_posts_grid",
        "profile_private_lock",
        "profile_reposts",
        "profile_favorites_bookmark",
        "profile_liked_heart",
        "profile_views",
        "video_like",
        "video_like_filled",
        "video_comment",
        "video_bookmark",
        "video_bookmark_filled",
        "video_share",
        "profile_menu",
        "common_close",
        "composer_location",
        "composer_upload",
        "composer_person_add",
        "creator_tools",
        "balance_wallet",
    ];

    for slot in slots {
        assert!(
            icon_paths
                .matches(&format!(r#"const-string v0, "{slot}""#))
                .count()
                >= 2,
            "Material and Font Awesome must define {slot}"
        );
        assert_eq!(
            solar_paths
                .matches(&format!(r#"const-string v0, "{slot}""#))
                .count(),
            1,
            "Solar must define {slot}"
        );
    }
}

#[test]
fn compose_settings_use_pack_icons_and_fotok_rows_stay_plain() {
    let bridge_directory = bridge_directory();
    let resolver = fs::read_to_string(bridge_directory.join("settings/FoTokSettingsIcon.smali"))
        .expect("read settings icon resolver");
    let drawable =
        fs::read_to_string(bridge_directory.join("settings/FoTokSettingsIconDrawable.smali"))
            .expect("read dynamic settings icon drawable");
    let ui =
        fs::read_to_string(bridge_directory.join("settings/FoTokUi.smali")).expect("read FoTok UI");
    let icon_paths =
        fs::read_to_string(bridge_directory.join("appearance/icons/FoTokIconPaths.smali"))
            .expect("read bundled icon paths");
    let solar_paths =
        fs::read_to_string(bridge_directory.join("appearance/icons/FoTokSolarIconPaths.smali"))
            .expect("read Solar icon paths");

    assert!(
        resolver
            .contains("resolve(Landroid/content/Context;ILandroid/graphics/drawable/Drawable;)")
    );
    assert!(resolver.contains("FoTokSettingsIconDrawable;-><init>"));
    assert!(resolver.contains("FoTokIconRoles;->forResource"));
    assert!(resolver.contains("Landroid/graphics/drawable/Animatable;"));
    assert!(resolver.contains("Landroid/graphics/drawable/StateListDrawable;"));
    assert!(!resolver.contains("String;->contains"));
    assert!(drawable.contains("FoTokIconPackAsset;->selectedPack"));
    assert!(drawable.contains("currentPack:Ljava/lang/String;"));
    assert!(drawable.contains(".super Landroid/graphics/drawable/DrawableWrapper;"));
    support::assert_templates_absent(&bridge_directory, &["FoTokMenuIcon.smali"]);
    assert!(!ui.contains("FoTokMenuIcon"));

    for slot in [
        "settings_language",
        "settings_accessibility",
        "settings_display",
        "settings_activity",
        "settings_ads",
        "settings_storage",
        "settings_download",
    ] {
        assert!(
            icon_paths
                .matches(&format!(r#"const-string v0, "{slot}""#))
                .count()
                >= 2,
            "Material Symbols and Font Awesome must define {slot}"
        );
        assert_eq!(
            solar_paths
                .matches(&format!(r#"const-string v0, "{slot}""#))
                .count(),
            1,
            "Solar must define {slot}"
        );
    }
}

#[test]
fn solar_pack_uses_attributed_24px_outline_paths() {
    let solar_paths =
        fs::read_to_string(bridge_directory().join("appearance/icons/FoTokSolarIconPaths.smali"))
            .expect("read Solar icon paths");

    assert!(solar_paths.contains("Solar Outline icons by 480 Design"));
    assert!(solar_paths.contains("CC BY 4.0"));
    assert!(solar_paths.contains("Iconify solar.json revision"));
    assert!(solar_paths.contains(r#"const-string p0, "36 24|"#));
    assert!(!solar_paths.contains("<path"));
    assert!(!solar_paths.contains("<mask"));
}

#[test]
fn dynamic_icon_assignments_do_not_depend_on_touch_scans() {
    let bridge_directory = bridge_directory();
    let callbacks =
        fs::read_to_string(bridge_directory.join("diagnostics/FoTokViewInspectorCallbacks.smali"))
            .expect("read lifecycle callbacks");
    let window_callback = fs::read_to_string(
        bridge_directory.join("diagnostics/FoTokViewInspectorWindowCallback.smali"),
    )
    .expect("read window callback");
    let asset =
        fs::read_to_string(bridge_directory.join("appearance/icons/FoTokIconPackAsset.smali"))
            .expect("read icon-pack asset runtime");

    assert_eq!(callbacks.matches("FoTokIconPackRuntime;->apply").count(), 1);
    assert!(!callbacks.contains("FoTokIconPackRuntime;->schedule"));
    assert!(!window_callback.contains("FoTokIconPackRuntime"));
    assert!(asset.contains(
        "setImageDrawable(Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;)V"
    ));
    assert!(asset.contains("setImageResource(Landroid/widget/ImageView;I)V"));
    assert!(asset.contains("prepareForImageAssignment"));
    assert!(asset.contains("ORIGINAL_DRAWABLES"));
    assert!(asset.contains("restoreOriginal"));
    assert!(asset.contains("video_share"));
    assert!(asset.contains("profile_liked_heart"));
    assert!(asset.contains("composer_person_add"));
}

#[test]
fn icon_runtime_uses_one_synchronous_resume_fallback() {
    let bridge_directory = bridge_directory();
    let runtime =
        fs::read_to_string(bridge_directory.join("appearance/icons/FoTokIconPackRuntime.smali"))
            .expect("read icon-pack runtime");
    let callbacks =
        fs::read_to_string(bridge_directory.join("diagnostics/FoTokViewInspectorCallbacks.smali"))
            .expect("read lifecycle callbacks");
    let delayed_inspector = fs::read_to_string(
        bridge_directory.join("diagnostics/FoTokViewInspectorInstallRunnable.smali"),
    )
    .expect("read delayed inspector runnable");
    let asset =
        fs::read_to_string(bridge_directory.join("appearance/icons/FoTokIconPackAsset.smali"))
            .expect("read icon-pack asset runtime");
    let drawable =
        fs::read_to_string(bridge_directory.join("appearance/icons/FoTokIconDrawable.smali"))
            .expect("read icon drawable");

    assert!(runtime.contains("FoTokIconPackAsset;->applyToTree"));
    assert!(!runtime.contains("PENDING_ACTIVITIES"));
    assert!(!runtime.contains("Handler;->post"));
    assert!(!runtime.contains("postDelayed"));
    assert!(!runtime.contains("schedule(Landroid/app/Activity;)V"));
    assert_eq!(callbacks.matches("FoTokIconPackRuntime;->apply").count(), 1);
    assert!(!delayed_inspector.contains("FoTokIconPackRuntime"));
    assert!(asset.contains("applyToTreeWithPack"));
    assert_eq!(
        asset
            .split(".method static applyToTree(")
            .nth(1)
            .expect("applyToTree method")
            .split(".end method")
            .next()
            .expect("applyToTree body")
            .matches("FoTokIconPackAsset;->selectedPack")
            .count(),
        1
    );
    assert!(drawable.contains("matches(Ljava/lang/String;Ljava/lang/String;)Z"));
    assert!(drawable.contains("Path$FillType;->EVEN_ODD"));
    assert!(drawable.contains(r#"const-string v0, "(\\.[0-9]+)\\.""#));

    let slot_for_view = asset
        .split(".method private static slotForView")
        .nth(1)
        .expect("slotForView method")
        .split(".end method")
        .next()
        .expect("slotForView method body");
    assert!(slot_for_view.contains("getParent()"));
    assert!(slot_for_view.contains(":view_loop"));
    assert!(asset.contains(r#"const-string v10, "profile photo""#));
    assert!(asset.contains(r#"const-string v11, "profile picture""#));
}

#[test]
fn video_actions_and_layered_profile_grid_keep_stock_icons() {
    let asset =
        fs::read_to_string(bridge_directory().join("appearance/icons/FoTokIconPackAsset.smali"))
            .expect("read icon-pack asset runtime");
    let stock_only_method = asset
        .split(".method private static isStockOnlySlot")
        .nth(1)
        .expect("stock-only slot method")
        .split(".end method")
        .next()
        .expect("stock-only slot method body");

    for slot in ["profile_liked_heart", "profile_posts_grid"] {
        assert!(stock_only_method.contains(&format!(r#"const-string v0, "{slot}""#)));
    }

    assert!(stock_only_method.contains(r#"const-string v0, "video_""#));
    assert!(stock_only_method.contains("String;->startsWith"));
    assert!(asset.contains("isStockOnlySlot(Ljava/lang/String;)Z"));
    assert!(asset.contains("restoreOriginal(Landroid/widget/ImageView;)V"));
    assert!(asset.contains("Lcom/bytedance/tux/drawable/TuxIconDrawable;"));
}

#[test]
fn icon_drawable_normalizes_real_path_bounds_and_uses_density_aware_size() {
    let drawable =
        fs::read_to_string(bridge_directory().join("appearance/icons/FoTokIconDrawable.smali"))
            .expect("read icon drawable");

    assert!(drawable.contains("FoTokIconRoles;->visibleBounds"));
    assert!(drawable.contains("RectF;->left:F"));
    assert!(drawable.contains("RectF;->top:F"));
    assert!(drawable.contains("DisplayMetrics;->density:F"));
    assert!(drawable.contains("FoTokIconRoles;->widthDp"));
    assert!(drawable.contains("FoTokIconRoles;->heightDp"));
    let draw = drawable.split(".method public draw(").nth(1).unwrap();
    assert!(draw.contains("->intrinsicWidth:I"));
    assert!(draw.contains("->intrinsicHeight:I"));
    assert!(!drawable.contains("viewBoxWidth:F"));
    assert!(!drawable.contains("viewBoxHeight:F"));
}

#[test]
fn simple_icons_uses_brand_art_only_for_the_tiktok_action() {
    let paths =
        fs::read_to_string(bridge_directory().join("appearance/icons/FoTokIconPaths.smali"))
            .expect("read bundled icon paths");
    let simple_method = paths
        .split(".method private static simple")
        .nth(1)
        .expect("simple icon method")
        .split(".end method")
        .next()
        .expect("simple icon method body");

    assert!(simple_method.contains(r#"const-string v0, "bottom_create""#));
    assert!(simple_method.contains("FoTokIconPaths;->material"));
    assert!(simple_method.contains(":simple_brand_icon"));
}

#[test]
fn tab_roles_use_glyph_names_and_preserve_the_native_create_button() {
    let asset =
        fs::read_to_string(bridge_directory().join("appearance/icons/FoTokIconPackAsset.smali"))
            .expect("read icon-pack asset runtime");
    let roles =
        fs::read_to_string(bridge_directory().join("appearance/icons/FoTokIconRoles.smali"))
            .expect("read resource roles");
    for role in ["tab_bottom_friends", "tab_discover", "tab_bottom_create"] {
        assert!(roles.contains(&format!(r#""{role}""#)));
    }
    assert!(asset.contains("FoTokIconRoles;->fits"));
    assert!(asset.contains(r#""bottom_friends""#));
    assert!(!asset.contains("slotForResource("));
    let stock_slots = asset
        .split_once(".method private static isStockOnlySlot")
        .unwrap()
        .1;
    assert!(
        stock_slots
            .split_once(".end method")
            .unwrap()
            .0
            .contains("\"bottom_create\"")
    );
    assert!(asset.contains("restoreOriginal(Landroid/widget/ImageView;)V"));
    assert!(!asset.contains(r#"const-string v0, "ii-""#));
}
