pub mod icon;
pub mod settings;
pub mod text;
pub mod tiktok;

pub use icon::{IconSpec, IconTint, ResourceKind, ResourceRef, SvgIcon};
pub use settings::{
    ActionItem, InputItem, InputKind, PersistKey, SettingsItem, SettingsPage, SettingsSection,
    SettingsValidationError, ToggleItem,
};
pub use text::SettingsText;
pub use tiktok::{EntryPlacement, TikTokSettingsEntry};

pub fn default_fotok_settings_page() -> SettingsPage {
    let settings_icon = IconSpec::resource_name(ResourceKind::Raw, "icon_2pt_settings_stroke")
        .with_tint(IconTint::attr("a1l"));

    SettingsPage::new("fotok", SettingsText::literal("FoTok"))
        .push_section(
            SettingsSection::new("main", SettingsText::literal("Настройки FoTok"))
                .push_item(
                    SettingsItem::toggle(
                        "enabled",
                        SettingsText::literal("Включить FoTok"),
                        ToggleItem::new("fotok.enabled", true),
                    )
                    .subtitle(SettingsText::literal("Включает основные функции FoTok"))
                    .icon(settings_icon.clone()),
                )
                .push_item(
                    SettingsItem::toggle(
                        "hide_ads",
                        SettingsText::literal("Отключить рекламу"),
                        ToggleItem::new("fotok.ads", true),
                    )
                    .subtitle(SettingsText::literal("Скрывать рекламные ролики из ленты"))
                    .icon(settings_icon.clone()),
                )
                .push_item(
                    SettingsItem::toggle(
                        "hide_ai_button",
                        SettingsText::literal("Скрыть AI-кнопку"),
                        ToggleItem::new("fotok.ai_button", false),
                    )
                    .subtitle(SettingsText::literal(
                        "Убирать кнопку чата AI с экрана ленты",
                    ))
                    .icon(settings_icon.clone()),
                )
                .push_item(
                    SettingsItem::action(
                        "beta_features",
                        SettingsText::literal("Beta"),
                        ActionItem::new("open_beta_features"),
                    )
                    .subtitle(SettingsText::literal("RSS, темы и отладка"))
                    .icon(settings_icon.clone()),
                )
                .push_item(
                    SettingsItem::input(
                        "region",
                        SettingsText::literal("Регион"),
                        InputItem::text("fotok.region", "UA"),
                    )
                    .subtitle(SettingsText::literal("Код региона для функций FoTok")),
                ),
        )
        .push_section(
            SettingsSection::new("support", SettingsText::literal("Поддержка"))
                .push_item(
                    SettingsItem::action(
                        "open_logs",
                        SettingsText::literal("Логи"),
                        ActionItem::new("open_logs"),
                    )
                    .subtitle(SettingsText::literal("Открыть журнал работы FoTok"))
                    .icon(settings_icon),
                )
                .push_item(SettingsItem::action(
                    "about",
                    SettingsText::literal("О FoTok"),
                    ActionItem::new("about"),
                )),
        )
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn default_fotok_settings_page_is_valid_manifest() {
        let page = default_fotok_settings_page();

        page.validate().expect("default FoTok page is valid");
        let manifest = page.manifest_json().expect("default FoTok manifest");
        let value: serde_json::Value =
            serde_json::from_str(&manifest).expect("deserialize default FoTok manifest");

        assert_eq!(value["id"], "fotok");
        assert_eq!(value["sections"][0]["id"], "main");
        assert_eq!(value["sections"][0]["title"]["value"], "Настройки FoTok");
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
        assert_eq!(value["sections"][0]["items"][2]["id"], "hide_ai_button");
        assert_eq!(value["sections"][0]["items"][2]["kind"], "toggle");
        assert_eq!(
            value["sections"][0]["items"][2]["toggle"]["persist_key"],
            "fotok.ai_button"
        );
        assert_eq!(
            value["sections"][0]["items"][0]["icon"]["tint"]["kind"],
            "attr"
        );
        assert_eq!(
            value["sections"][0]["items"][0]["icon"]["tint"]["value"],
            "a1l"
        );
        assert_eq!(value["sections"][0]["items"][3]["id"], "beta_features");
        assert_eq!(value["sections"][0]["items"][3]["kind"], "action");
        assert_eq!(
            value["sections"][0]["items"][3]["action"]["action_id"],
            "open_beta_features"
        );
        assert_eq!(value["sections"][0]["items"][4]["kind"], "input");
        assert_eq!(
            value["sections"][0]["items"][4]["input"]["persist_key"],
            "fotok.region"
        );
        assert_eq!(
            value["sections"][0]["items"][4]["input"]["default_value"],
            "UA"
        );
        assert_eq!(value["sections"][1]["id"], "support");
        assert_eq!(value["sections"][1]["items"][0]["kind"], "action");
        assert_eq!(
            value["sections"][1]["items"][0]["action"]["action_id"],
            "open_logs"
        );
        assert_eq!(
            value["sections"][1]["items"][1]["action"]["action_id"],
            "about"
        );
        assert_eq!(
            value["sections"][0]["items"][0]["icon"]["resource"]["name"],
            "icon_2pt_settings_stroke"
        );
    }
}
