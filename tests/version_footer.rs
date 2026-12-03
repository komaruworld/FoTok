use std::fs;
use std::path::PathBuf;

fn bridge_template(name: &str) -> String {
    let path = PathBuf::from(env!("CARGO_MANIFEST_DIR"))
        .join("android/smali/dev/fotok/bridge")
        .join(name);
    fs::read_to_string(&path)
        .unwrap_or_else(|error| panic!("read bridge template {}: {error}", path.display()))
}

fn smali_method<'a>(content: &'a str, signature: &str) -> &'a str {
    let start = content
        .find(signature)
        .unwrap_or_else(|| panic!("find smali method {signature}"));
    let end = content[start..]
        .find(".end method")
        .map(|offset| start + offset)
        .unwrap_or_else(|| panic!("find end of smali method {signature}"));
    &content[start..end]
}

#[test]
fn footer_label_is_noninteractive() {
    let version_text = bridge_template("settings/FoTokVersionText.smali");
    let footer_method = smali_method(
        &version_text,
        ".method public static setFooterLabel(Landroid/widget/TextView;)V",
    );

    assert!(footer_method.contains("buildTikTokVersionLabel"));
    assert!(footer_method.contains("FoTokVersionText;->append(Ljava/lang/String;)"));
    assert!(!footer_method.contains("FoTokFooterClick"));
    assert!(!footer_method.contains("installButtons"));
    assert!(!footer_method.contains("setOnClickListener"));
}

#[test]
fn native_tiktok_version_receives_fotok_build_label() {
    let version_text = bridge_template("settings/FoTokVersionText.smali");
    let append_method = smali_method(
        &version_text,
        ".method public static appendIfTikTokVersion(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;",
    );

    assert!(append_method.contains(r#"const-string v1, "\nFoTok ""#));
    assert!(append_method.contains("if-nez v1, :done"));
    assert!(append_method.contains(r#"const-string v1, "v46.2.3(""#));
    assert!(append_method.contains("Ljava/lang/String;->startsWith(Ljava/lang/String;)Z"));
    assert!(append_method.contains(r#"const-string v1, "2024602030""#));
    assert!(append_method.contains("FoTokVersionText;->append(Ljava/lang/String;)"));
}

#[test]
fn native_footer_label_uses_current_fotok_marker() {
    let version_text = bridge_template("settings/FoTokVersionText.smali");
    let label_method = smali_method(
        &version_text,
        ".method public static setLabel(Landroid/widget/TextView;)V",
    );

    assert!(label_method.contains(r#"const-string v1, "\nFoTok ""#));
    assert!(!label_method.contains(r#"const-string v1, "FoTok (""#));
}

#[test]
fn settings_page_attaches_reachable_footer_label() {
    let ui = bridge_template("settings/FoTokSectionUi.smali");
    let settings_page = smali_method(
        &ui,
        ".method public static mainPage(Landroid/app/Activity;)Landroid/view/View;",
    );

    assert!(
        settings_page.contains("FoTokVersionText;->setFooterLabel(Landroid/widget/TextView;)V")
    );
}
