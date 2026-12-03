use serde::{Deserialize, Serialize};

use super::{IconSpec, IconTint, SettingsText};

#[derive(Clone, Debug, Eq, PartialEq, Serialize, Deserialize)]
#[serde(rename_all = "snake_case")]
pub enum EntryPlacement {
    EndOfSettings,
}

#[derive(Clone, Debug, Eq, PartialEq, Serialize, Deserialize)]
pub struct TikTokSettingsEntry {
    pub id: String,
    pub title: SettingsText,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub subtitle: Option<SettingsText>,
    #[serde(default = "IconSpec::none", skip_serializing_if = "IconSpec::is_none")]
    pub icon: IconSpec,
    pub placement: EntryPlacement,
    pub anchors: Vec<String>,
    pub opens: String,
}

impl TikTokSettingsEntry {
    pub fn default_fotok() -> Self {
        Self {
            id: "fotok_entry".to_string(),
            title: SettingsText::literal("FoTok"),
            subtitle: Some(SettingsText::literal("Настройки FoTok")),
            icon: IconSpec::svg("fotok_logo", include_str!("../../assets/fotok_logo.svg"))
                .with_tint(IconTint::attr("a1l")),
            placement: EntryPlacement::EndOfSettings,
            anchors: vec![
                "setting_compose_fragment".to_string(),
                "//setting_scoped_compose_fragment".to_string(),
                "com.ss.android.ugc.aweme.setting.ui.rvmpcompose.SettingsComposeRvmpFragment"
                    .to_string(),
            ],
            opens: "dev.fotok.bridge.FoTokSettingsActivity".to_string(),
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn default_fotok_entry_targets_tiktok_settings_route() {
        let entry = TikTokSettingsEntry::default_fotok();
        let value = serde_json::to_value(&entry).expect("serialize TikTok settings entry");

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
}
