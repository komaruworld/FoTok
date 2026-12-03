use std::fs;
use std::path::{Path, PathBuf};

fn project_root() -> PathBuf {
    PathBuf::from(env!("CARGO_MANIFEST_DIR"))
}

fn read(path: impl AsRef<Path>) -> String {
    fs::read_to_string(path).expect("read project file")
}

fn png_dimensions(path: impl AsRef<Path>) -> (u32, u32) {
    let bytes = fs::read(path).expect("read PNG asset");
    assert_eq!(&bytes[..8], b"\x89PNG\r\n\x1a\n");
    assert_eq!(&bytes[12..16], b"IHDR");
    (
        u32::from_be_bytes(bytes[16..20].try_into().expect("PNG width")),
        u32::from_be_bytes(bytes[20..24].try_into().expect("PNG height")),
    )
}

fn png_uses_alpha_channel(path: impl AsRef<Path>) -> bool {
    let bytes = fs::read(path).expect("read PNG asset");
    assert_eq!(&bytes[..8], b"\x89PNG\r\n\x1a\n");
    assert_eq!(&bytes[12..16], b"IHDR");
    matches!(bytes[25], 4 | 6)
}

#[test]
fn appearance_screen_embeds_all_launcher_icon_choices() {
    let bridge = project_root().join("android/smali/dev/fotok/bridge");
    let section_ui = read(bridge.join("settings/FoTokSectionUi.smali"));
    let settings_activity = read(bridge.join("settings/FoTokSettingsActivity.smali"));
    let app_icon_click = read(bridge.join("appearance/icons/FoTokAppIconClick.smali"));
    let app_icon_ui = read(bridge.join("appearance/icons/FoTokAppIconUi.smali"));

    assert!(section_ui.contains("FoTokAppIconUi;->iconCard"));
    assert!(!section_ui.contains("FoTokAppIconOpenClick"));
    assert!(settings_activity.contains(r#"const-string v1, "appearance""#));
    assert!(!settings_activity.contains(r#"const-string v1, "app_icon""#));
    assert!(!app_icon_ui.contains("appIconPage"));
    assert!(app_icon_click.contains("Landroid/app/Activity;->recreate()V"));
    assert!(!app_icon_click.contains("FoTokSmartUi;->smartPage"));
    assert_eq!(app_icon_ui.matches("FoTokAppIconUi;->choice").count(), 3);
    assert!(app_icon_ui.contains("const v5, 0x7f0e0002"));
    assert!(app_icon_ui.contains("const v5, 0x7f0e0003"));
    assert!(app_icon_ui.contains("const v5, 0x7f0e0004"));
    assert!(app_icon_ui.contains(r#"const-string v3, "FoTok""#));
    assert!(app_icon_ui.contains(r#"const-string v3, "GitLab""#));
    assert!(app_icon_click.contains("FoTokAppIcon;->apply(Landroid/content/Context;I)Z"));
}

#[test]
fn app_icon_picker_uses_minimal_horizontal_gallery() {
    let app_icon_ui = read(
        project_root().join("android/smali/dev/fotok/bridge/appearance/icons/FoTokAppIconUi.smali"),
    );

    assert!(app_icon_ui.contains("Landroid/widget/HorizontalScrollView;"));
    assert!(app_icon_ui.contains("Landroid/widget/FrameLayout;"));
    assert!(app_icon_ui.contains("setHorizontalScrollBarEnabled(Z)V"));
    assert!(app_icon_ui.contains("setFillViewport(Z)V"));
    assert!(app_icon_ui.contains("GradientDrawable;->setStroke(II)V"));
    assert!(app_icon_ui.contains("ImageView$ScaleType;->FIT_CENTER"));
    assert!(app_icon_ui.contains(":default_preview_scale"));
    assert!(!app_icon_ui.contains(r#"\u0412\u044b\u0431\u0440\u0430\u0442\u044c"#));
    assert!(!app_icon_ui.contains(r#"\u0412\u044b\u0431\u0440\u0430\u043d\u043e"#));
    assert!(!app_icon_ui.contains(r#"\u0412\u044b\u0431\u0435\u0440\u0438\u0442\u0435"#));
    assert!(!app_icon_ui.contains("FoTokAccent;"));
    assert!(!app_icon_ui.contains("getAccentColor"));
}

#[test]
fn launcher_switch_uses_three_exclusive_activity_aliases_without_killing_app() {
    let app_icon = read(
        project_root().join("android/smali/dev/fotok/bridge/appearance/icons/FoTokAppIcon.smali"),
    );

    assert!(app_icon.contains("com.ss.android.ugc.aweme.splash.SplashActivity"));
    assert!(app_icon.contains("dev.fotok.bridge.FoTokLauncher"));
    assert!(app_icon.contains("dev.fotok.bridge.FoTokGitLabLauncher"));
    assert_eq!(
        app_icon
            .matches("setComponentEnabledSetting(Landroid/content/ComponentName;II)V")
            .count(),
        9
    );
    assert!(app_icon.contains("const/4 v4, 0x1"));
    assert!(app_icon.contains("const/4 v5, 0x2"));
    assert!(app_icon.contains("const/4 v6, 0x1"));
    assert!(app_icon.contains("method public static current(Landroid/content/Context;)I"));

    let manifest_patcher = read(project_root().join("src/bin/fotok/packages/manifest_patcher.rs"));
    assert!(manifest_patcher.contains("dev.fotok.bridge.FoTokGitLabLauncher"));
    assert!(manifest_patcher.contains("GITLAB_LAUNCHER_ICON_ID: u32 = 0x7f0e_0003"));
}

#[test]
fn launcher_assets_include_legacy_and_adaptive_variants() {
    let assets = project_root().join("assets/app_icon");

    assert_eq!(png_dimensions(assets.join("gitlab-hdpi.png")), (84, 84));
    assert_eq!(png_dimensions(assets.join("gitlab-xhdpi.png")), (112, 112));
    assert_eq!(png_dimensions(assets.join("gitlab-xxhdpi.png")), (168, 168));
    assert!(png_uses_alpha_channel(assets.join("gitlab-hdpi.png")));
    assert!(png_uses_alpha_channel(assets.join("gitlab-xhdpi.png")));
    assert!(png_uses_alpha_channel(assets.join("gitlab-xxhdpi.png")));
    assert_eq!(png_dimensions(assets.join("fotok-hdpi.png")), (84, 84));
    assert_eq!(png_dimensions(assets.join("fotok-xhdpi.png")), (112, 112));
    assert_eq!(png_dimensions(assets.join("fotok-xxhdpi.png")), (168, 168));

    let source = read(assets.join("fotok-launcher.svg"));
    assert!(source.contains("M293.008 0C293.008"));
    assert!(source.contains("fill=\"black\""));
    assert!(source.contains("#00F2EE"));
    assert!(source.contains("#FE2952"));

    let gitlab_source = read(project_root().join("assets/fotok-gitlab.svg"));
    assert!(gitlab_source.contains("<rect width=\"512\" height=\"512\" rx=\"116\""));
    assert!(gitlab_source.contains("mask0_148_9"));
    assert!(gitlab_source.contains("#E24329"));
    assert!(gitlab_source.contains("#FC6D26"));
    assert!(gitlab_source.contains("#FCA326"));

    let adaptive = read(assets.join("fotok-adaptive.xml"));
    assert!(adaptive.contains("<adaptive-icon"));
    assert!(adaptive.contains("<foreground>"));
    assert!(adaptive.contains("<monochrome>"));
    assert!(adaptive.contains("android:color=\"#ff000000\""));

    let compiled_adaptive =
        fs::read(assets.join("fotok-adaptive.bin.xml")).expect("read compiled adaptive icon");
    assert!(compiled_adaptive.len() > 8);
    assert_eq!(
        u16::from_le_bytes([compiled_adaptive[0], compiled_adaptive[1]]),
        0x0003
    );

    let build_script = read(project_root().join("scripts/build.sh"));
    assert!(build_script.contains("patch-launcher-icon-apk"));
    assert!(build_script.contains("Adding FoTok adaptive launcher icon resources"));
}

#[test]
fn startup_reconciles_disabled_launcher_without_skipping_current_icon() {
    let bridge = project_root().join("android/smali/dev/fotok/bridge");
    let icon = read(bridge.join("appearance/icons/FoTokAppIcon.smali"));
    let provider = read(bridge.join("startup/FoTokInitProvider.smali"));
    let apply = icon
        .split(".method public static apply(")
        .nth(1)
        .unwrap()
        .split(".end method")
        .next()
        .unwrap();
    assert!(!apply.contains("->current("));
    assert!(provider.contains("FoTokAppIcon;->current(Landroid/content/Context;)I"));
    assert!(provider.contains("FoTokAppIcon;->apply(Landroid/content/Context;I)Z"));
}
