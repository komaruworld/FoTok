use fotok::ui::{TikTokSettingsEntry, default_fotok_settings_page};

#[test]
fn default_fotok_manifest_contains_settings_controls() {
    let page = default_fotok_settings_page();
    let manifest = page.manifest_json().expect("default settings manifest");
    let value: serde_json::Value =
        serde_json::from_str(&manifest).expect("deserialize default settings manifest");

    assert_eq!(value["id"], "fotok");
    assert_eq!(value["title"]["value"], "FoTok");
    assert_eq!(value["sections"][0]["title"]["value"], "Настройки FoTok");
    assert_eq!(value["sections"][0]["items"][0]["id"], "enabled");
    assert_eq!(value["sections"][0]["items"][0]["kind"], "toggle");
    assert_eq!(
        value["sections"][0]["items"][0]["toggle"]["persist_key"],
        "fotok.enabled"
    );
    assert_eq!(value["sections"][0]["items"][1]["id"], "hide_ads");
    assert_eq!(value["sections"][0]["items"][1]["kind"], "toggle");
    assert_eq!(
        value["sections"][0]["items"][1]["toggle"]["persist_key"],
        "fotok.ads"
    );
    assert_eq!(
        value["sections"][0]["items"][1]["toggle"]["default_enabled"],
        true
    );
    assert_eq!(value["sections"][0]["items"][2]["id"], "hide_ai_button");
    assert_eq!(value["sections"][0]["items"][2]["kind"], "toggle");
    assert_eq!(
        value["sections"][0]["items"][2]["toggle"]["persist_key"],
        "fotok.ai_button"
    );
    assert_eq!(value["sections"][0]["items"][3]["id"], "beta_features");
    assert_eq!(value["sections"][0]["items"][3]["kind"], "action");
    assert_eq!(
        value["sections"][0]["items"][3]["action"]["action_id"],
        "open_beta_features"
    );
    assert_eq!(value["sections"][0]["items"][4]["id"], "region");
    assert_eq!(value["sections"][0]["items"][4]["kind"], "input");
    assert_eq!(
        value["sections"][0]["items"][4]["input"]["persist_key"],
        "fotok.region"
    );
    assert_eq!(
        value["sections"][0]["items"][4]["input"]["default_value"],
        "UA"
    );
    assert_eq!(
        value["sections"][1]["items"][0]["action"]["action_id"],
        "open_logs"
    );
    assert_eq!(
        value["sections"][1]["items"][1]["action"]["action_id"],
        "about"
    );
}

#[test]
fn default_tiktok_entry_opens_fotok_activity() {
    let entry = TikTokSettingsEntry::default_fotok();
    let value = serde_json::to_value(&entry).expect("serialize TikTok entry");

    assert_eq!(value["id"], "fotok_entry");
    assert_eq!(value["title"]["value"], "FoTok");
    assert_eq!(value["subtitle"]["value"], "Настройки FoTok");
    assert_eq!(value["placement"], "end_of_settings");
    assert_eq!(value["opens"], "dev.fotok.bridge.FoTokSettingsActivity");
    assert_eq!(value["icon"]["kind"], "svg");
    assert_eq!(value["icon"]["svg"]["name"], "fotok_logo");
    assert!(
        value["icon"]["svg"]["data"]
            .as_str()
            .is_some_and(|svg| svg.contains(r#"viewBox="0 0 595 764""#))
    );
    assert_eq!(value["icon"]["tint"]["kind"], "attr");
    assert_eq!(value["icon"]["tint"]["value"], "a1l");
    assert!(
        entry
            .anchors
            .iter()
            .any(|anchor| anchor == "setting_compose_fragment")
    );
    assert!(
        entry
            .anchors
            .iter()
            .any(|anchor| anchor == "//setting_scoped_compose_fragment")
    );
    assert!(entry.anchors.iter().any(|anchor| anchor
        == "com.ss.android.ugc.aweme.setting.ui.rvmpcompose.SettingsComposeRvmpFragment"));
}
