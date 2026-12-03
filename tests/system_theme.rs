use std::fs;
use std::path::PathBuf;

fn provider_template() -> String {
    let root = PathBuf::from(env!("CARGO_MANIFEST_DIR"));
    fs::read_to_string(root.join("android/smali/dev/fotok/bridge/startup/FoTokInitProvider.smali"))
        .expect("read init provider")
}

#[test]
fn first_run_sets_tiktok_theme_to_follow_the_device() {
    let provider = provider_template();

    assert!(provider.contains("fotok.stock_theme.system_initialized"));
    assert!(provider.contains(r#"const-string v1, "sp_dark_mode""#));
    assert!(provider.contains(r#"const-string v1, "dark_mode""#));
    assert!(provider.contains("const/4 v2, -0x1"));
    assert!(provider.contains(
        "SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;"
    ));

    let stock_theme_commit = provider
        .find("SharedPreferences$Editor;->commit()Z")
        .expect("stock theme commit");
    let sentinel_write = provider[stock_theme_commit..]
        .find("SharedPreferences$Editor;->putBoolean")
        .map(|offset| stock_theme_commit + offset)
        .expect("one-time sentinel write");
    assert!(stock_theme_commit < sentinel_write);
}

#[test]
fn native_load_failure_does_not_skip_theme_initialization() {
    let provider = provider_template();

    let load_catch = provider
        .find(".catchall {:try_load_start .. :try_load_end} :load_error")
        .expect("isolated native load catch");
    let initialize_label = provider.find(":initialize").expect("initialize label");
    let theme_initialization = provider
        .find("FoTokInitProvider;->initializeSystemTheme")
        .expect("theme initialization call");
    assert!(load_catch < initialize_label);
    assert!(initialize_label < theme_initialization);
}
