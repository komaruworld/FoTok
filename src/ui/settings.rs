use std::collections::HashSet;
use std::error::Error;
use std::fmt;

use serde::{Deserialize, Serialize};

use super::{IconSpec, SettingsText};

#[derive(Clone, Debug, Eq, PartialEq, Hash, Serialize, Deserialize)]
pub struct PersistKey(pub String);

impl From<&str> for PersistKey {
    fn from(value: &str) -> Self {
        Self(value.to_string())
    }
}

impl PersistKey {
    pub fn new(value: impl Into<String>) -> Self {
        Self(value.into())
    }
}

#[derive(Clone, Debug, Eq, PartialEq, Serialize, Deserialize)]
pub struct SettingsPage {
    pub id: String,
    pub title: SettingsText,
    pub sections: Vec<SettingsSection>,
}

impl SettingsPage {
    pub fn new(id: impl Into<String>, title: SettingsText) -> Self {
        Self {
            id: id.into(),
            title,
            sections: Vec::new(),
        }
    }

    pub fn push_section(mut self, section: SettingsSection) -> Self {
        self.sections.push(section);
        self
    }

    pub fn validate(&self) -> Result<(), SettingsValidationError> {
        if self.id.trim().is_empty() {
            return Err(SettingsValidationError::EmptyPageId);
        }
        if self.title.is_empty() {
            return Err(SettingsValidationError::EmptyPageTitle {
                page_id: self.id.clone(),
            });
        }
        if self.sections.is_empty() {
            return Err(SettingsValidationError::EmptyPageSections {
                page_id: self.id.clone(),
            });
        }

        let mut section_ids = HashSet::new();
        let mut item_ids = HashSet::new();

        for section in &self.sections {
            section.validate()?;

            if !section_ids.insert(section.id.as_str()) {
                return Err(SettingsValidationError::DuplicateSectionId {
                    id: section.id.clone(),
                });
            }

            for item in &section.items {
                item.validate()?;

                if !item_ids.insert(item.id()) {
                    return Err(SettingsValidationError::DuplicateItemId {
                        id: item.id().to_string(),
                    });
                }
            }
        }

        Ok(())
    }

    pub fn manifest_json(&self) -> serde_json::Result<String> {
        self.validate()
            .map_err(|err| serde_json::Error::io(std::io::Error::other(err)))?;
        serde_json::to_string_pretty(self)
    }
}

#[derive(Clone, Debug, Eq, PartialEq, Serialize, Deserialize)]
pub struct SettingsSection {
    pub id: String,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub title: Option<SettingsText>,
    pub items: Vec<SettingsItem>,
}

impl SettingsSection {
    pub fn new(id: impl Into<String>, title: impl Into<Option<SettingsText>>) -> Self {
        Self {
            id: id.into(),
            title: title.into(),
            items: Vec::new(),
        }
    }

    pub fn push_item(mut self, item: SettingsItem) -> Self {
        self.items.push(item);
        self
    }

    fn validate(&self) -> Result<(), SettingsValidationError> {
        if self.id.trim().is_empty() {
            return Err(SettingsValidationError::EmptySectionId);
        }
        if self.title.as_ref().is_some_and(SettingsText::is_empty) {
            return Err(SettingsValidationError::EmptySectionTitle {
                section_id: self.id.clone(),
            });
        }
        if self.items.is_empty() {
            return Err(SettingsValidationError::EmptySectionItems {
                section_id: self.id.clone(),
            });
        }

        Ok(())
    }
}

#[derive(Clone, Debug, Eq, PartialEq, Serialize, Deserialize)]
#[serde(tag = "kind", rename_all = "snake_case")]
pub enum SettingsItem {
    Toggle {
        id: String,
        title: SettingsText,
        #[serde(skip_serializing_if = "Option::is_none")]
        subtitle: Option<SettingsText>,
        #[serde(default = "IconSpec::none", skip_serializing_if = "IconSpec::is_none")]
        icon: IconSpec,
        toggle: ToggleItem,
    },
    Input {
        id: String,
        title: SettingsText,
        #[serde(skip_serializing_if = "Option::is_none")]
        subtitle: Option<SettingsText>,
        #[serde(default = "IconSpec::none", skip_serializing_if = "IconSpec::is_none")]
        icon: IconSpec,
        input: InputItem,
    },
    Action {
        id: String,
        title: SettingsText,
        #[serde(skip_serializing_if = "Option::is_none")]
        subtitle: Option<SettingsText>,
        #[serde(default = "IconSpec::none", skip_serializing_if = "IconSpec::is_none")]
        icon: IconSpec,
        action: ActionItem,
    },
}

impl SettingsItem {
    pub fn toggle(id: impl Into<String>, title: SettingsText, toggle: ToggleItem) -> Self {
        Self::Toggle {
            id: id.into(),
            title,
            subtitle: None,
            icon: IconSpec::none(),
            toggle,
        }
    }

    pub fn input(id: impl Into<String>, title: SettingsText, input: InputItem) -> Self {
        Self::Input {
            id: id.into(),
            title,
            subtitle: None,
            icon: IconSpec::none(),
            input,
        }
    }

    pub fn action(id: impl Into<String>, title: SettingsText, action: ActionItem) -> Self {
        Self::Action {
            id: id.into(),
            title,
            subtitle: None,
            icon: IconSpec::none(),
            action,
        }
    }

    pub fn id(&self) -> &str {
        match self {
            Self::Toggle { id, .. } | Self::Input { id, .. } | Self::Action { id, .. } => id,
        }
    }

    pub fn subtitle(mut self, subtitle: SettingsText) -> Self {
        match &mut self {
            Self::Toggle { subtitle: slot, .. }
            | Self::Input { subtitle: slot, .. }
            | Self::Action { subtitle: slot, .. } => *slot = Some(subtitle),
        }
        self
    }

    pub fn icon(mut self, icon: IconSpec) -> Self {
        match &mut self {
            Self::Toggle { icon: slot, .. }
            | Self::Input { icon: slot, .. }
            | Self::Action { icon: slot, .. } => *slot = icon,
        }
        self
    }

    fn validate(&self) -> Result<(), SettingsValidationError> {
        let (id, title) = match self {
            Self::Toggle { id, title, .. }
            | Self::Input { id, title, .. }
            | Self::Action { id, title, .. } => (id, title),
        };

        if id.trim().is_empty() {
            return Err(SettingsValidationError::EmptyItemId);
        }
        if title.is_empty() {
            return Err(SettingsValidationError::EmptyItemTitle { id: id.clone() });
        }

        match self {
            Self::Toggle { toggle, .. } => toggle.validate(id)?,
            Self::Input { input, .. } => input.validate(id)?,
            Self::Action { action, .. } => action.validate(id)?,
        }

        Ok(())
    }
}

#[derive(Clone, Debug, Eq, PartialEq, Serialize, Deserialize)]
pub struct ToggleItem {
    pub persist_key: PersistKey,
    pub default_enabled: bool,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub action: Option<String>,
}

impl ToggleItem {
    pub fn new(persist_key: impl Into<String>, default_enabled: bool) -> Self {
        Self {
            persist_key: PersistKey::new(persist_key),
            default_enabled,
            action: None,
        }
    }

    fn validate(&self, item_id: &str) -> Result<(), SettingsValidationError> {
        validate_persist_key(&self.persist_key, item_id)?;
        if self
            .action
            .as_ref()
            .is_some_and(|action| action.trim().is_empty())
        {
            return Err(SettingsValidationError::EmptyToggleAction {
                id: item_id.to_string(),
            });
        }

        Ok(())
    }
}

#[derive(Clone, Debug, Eq, PartialEq, Serialize, Deserialize)]
#[serde(rename_all = "snake_case")]
pub enum InputKind {
    Text,
    Number,
}

#[derive(Clone, Debug, Eq, PartialEq, Serialize, Deserialize)]
pub struct InputItem {
    pub persist_key: PersistKey,
    pub default_value: String,
    pub input_kind: InputKind,
}

impl InputItem {
    pub fn text(persist_key: impl Into<String>, default_value: impl Into<String>) -> Self {
        Self {
            persist_key: PersistKey::new(persist_key),
            default_value: default_value.into(),
            input_kind: InputKind::Text,
        }
    }

    pub fn number(persist_key: impl Into<String>, default_value: impl Into<String>) -> Self {
        Self {
            persist_key: PersistKey::new(persist_key),
            default_value: default_value.into(),
            input_kind: InputKind::Number,
        }
    }

    fn validate(&self, item_id: &str) -> Result<(), SettingsValidationError> {
        validate_persist_key(&self.persist_key, item_id)?;
        if self.input_kind == InputKind::Number {
            match self.default_value.parse::<f64>() {
                Ok(value) if value.is_finite() => {}
                _ => {
                    return Err(SettingsValidationError::InvalidNumberDefault {
                        id: item_id.to_string(),
                        value: self.default_value.clone(),
                    });
                }
            }
        }

        Ok(())
    }
}

#[derive(Clone, Debug, Eq, PartialEq, Serialize, Deserialize)]
pub struct ActionItem {
    pub action_id: String,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub route: Option<String>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub native_hook: Option<String>,
}

impl ActionItem {
    pub fn new(action_id: impl Into<String>) -> Self {
        Self {
            action_id: action_id.into(),
            route: None,
            native_hook: None,
        }
    }

    fn validate(&self, item_id: &str) -> Result<(), SettingsValidationError> {
        if self.action_id.trim().is_empty() {
            return Err(SettingsValidationError::EmptyActionId {
                id: item_id.to_string(),
            });
        }
        if self
            .route
            .as_ref()
            .is_some_and(|route| route.trim().is_empty())
        {
            return Err(SettingsValidationError::EmptyActionRoute {
                id: item_id.to_string(),
            });
        }
        if self
            .native_hook
            .as_ref()
            .is_some_and(|native_hook| native_hook.trim().is_empty())
        {
            return Err(SettingsValidationError::EmptyActionNativeHook {
                id: item_id.to_string(),
            });
        }

        Ok(())
    }
}

fn validate_persist_key(
    persist_key: &PersistKey,
    item_id: &str,
) -> Result<(), SettingsValidationError> {
    if persist_key.0.trim().is_empty() {
        return Err(SettingsValidationError::EmptyPersistKey {
            id: item_id.to_string(),
        });
    }

    Ok(())
}

#[derive(Clone, Debug, Eq, PartialEq)]
pub enum SettingsValidationError {
    EmptyPageId,
    EmptyPageTitle { page_id: String },
    EmptyPageSections { page_id: String },
    EmptySectionId,
    EmptySectionTitle { section_id: String },
    EmptySectionItems { section_id: String },
    EmptyItemId,
    EmptyItemTitle { id: String },
    EmptyPersistKey { id: String },
    EmptyToggleAction { id: String },
    InvalidNumberDefault { id: String, value: String },
    EmptyActionId { id: String },
    EmptyActionRoute { id: String },
    EmptyActionNativeHook { id: String },
    DuplicateSectionId { id: String },
    DuplicateItemId { id: String },
}

impl fmt::Display for SettingsValidationError {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        match self {
            Self::EmptyPageId => write!(f, "settings page id must not be empty"),
            Self::EmptyPageTitle { page_id } => {
                write!(f, "settings page {page_id} title must not be empty")
            }
            Self::EmptyPageSections { page_id } => {
                write!(
                    f,
                    "settings page {page_id} must contain at least one section"
                )
            }
            Self::EmptySectionId => write!(f, "settings section id must not be empty"),
            Self::EmptySectionTitle { section_id } => {
                write!(f, "settings section {section_id} title must not be empty")
            }
            Self::EmptySectionItems { section_id } => {
                write!(
                    f,
                    "settings section {section_id} must contain at least one item"
                )
            }
            Self::EmptyItemId => write!(f, "settings item id must not be empty"),
            Self::EmptyItemTitle { id } => {
                write!(f, "settings item {id} title must not be empty")
            }
            Self::EmptyPersistKey { id } => {
                write!(f, "settings item {id} persist key must not be empty")
            }
            Self::EmptyToggleAction { id } => {
                write!(f, "settings toggle item {id} action must not be empty")
            }
            Self::InvalidNumberDefault { id, value } => {
                write!(
                    f,
                    "settings input item {id} number default must be numeric, got {value:?}"
                )
            }
            Self::EmptyActionId { id } => {
                write!(f, "settings action item {id} action id must not be empty")
            }
            Self::EmptyActionRoute { id } => {
                write!(f, "settings action item {id} route must not be empty")
            }
            Self::EmptyActionNativeHook { id } => {
                write!(f, "settings action item {id} native hook must not be empty")
            }
            Self::DuplicateSectionId { id } => write!(f, "duplicate settings section id: {id}"),
            Self::DuplicateItemId { id } => write!(f, "duplicate settings item id: {id}"),
        }
    }
}

impl Error for SettingsValidationError {}

#[cfg(test)]
mod tests {
    use serde_json::Value;

    use super::*;
    use crate::ui::{IconTint, ResourceKind};

    #[test]
    fn valid_page_serializes_with_toggle_input_and_action_item_kinds() {
        let page = SettingsPage::new("fotok", SettingsText::literal("FoTok")).push_section(
            SettingsSection::new("general", SettingsText::literal("General"))
                .push_item(
                    SettingsItem::toggle(
                        "hide_ads",
                        SettingsText::literal("Hide ads"),
                        ToggleItem::new("fotok.hide_ads", true),
                    )
                    .subtitle(SettingsText::literal("Remove promoted rows"))
                    .icon(
                        IconSpec::resource_name(ResourceKind::Raw, "icon_2pt_settings_stroke")
                            .with_tint(IconTint::attr("a1l")),
                    ),
                )
                .push_item(SettingsItem::input(
                    "custom_region",
                    SettingsText::literal("Region"),
                    InputItem::text("fotok.custom_region", "US"),
                ))
                .push_item(SettingsItem::action(
                    "open_logs",
                    SettingsText::literal("Open logs"),
                    ActionItem::new("open_logs"),
                )),
        );

        page.validate().expect("valid settings page");

        let value = serde_json::to_value(&page).expect("serialize settings page");
        assert_eq!(value["id"], Value::String("fotok".to_string()));
        assert_eq!(
            value["sections"][0]["items"][0]["kind"],
            Value::String("toggle".to_string())
        );
        assert_eq!(
            value["sections"][0]["items"][1]["kind"],
            Value::String("input".to_string())
        );
        assert_eq!(
            value["sections"][0]["items"][2]["kind"],
            Value::String("action".to_string())
        );
        assert_eq!(
            value["sections"][0]["items"][0]["subtitle"]["value"],
            Value::String("Remove promoted rows".to_string())
        );
        assert_eq!(
            value["sections"][0]["items"][0]["icon"]["resource"]["name"],
            Value::String("icon_2pt_settings_stroke".to_string())
        );
        assert!(value["sections"][0]["items"][1].get("subtitle").is_none());
        assert!(value["sections"][0]["items"][1].get("icon").is_none());
        assert!(
            value["sections"][0]["items"][1]["input"]
                .get("route")
                .is_none()
        );
        assert!(
            value["sections"][0]["items"][2]["action"]
                .get("native_hook")
                .is_none()
        );

        let manifest = page.manifest_json().expect("settings manifest");
        let round_trip: SettingsPage =
            serde_json::from_str(&manifest).expect("deserialize settings manifest");
        assert_eq!(round_trip, page);
    }

    #[test]
    fn validation_catches_duplicate_item_ids() {
        let page = SettingsPage::new("fotok", SettingsText::literal("FoTok"))
            .push_section(
                SettingsSection::new("general", None).push_item(SettingsItem::action(
                    "duplicate",
                    SettingsText::literal("A"),
                    ActionItem::new("a"),
                )),
            )
            .push_section(
                SettingsSection::new("advanced", None).push_item(SettingsItem::action(
                    "duplicate",
                    SettingsText::literal("B"),
                    ActionItem::new("b"),
                )),
            );

        assert_eq!(
            page.validate(),
            Err(SettingsValidationError::DuplicateItemId {
                id: "duplicate".to_string()
            })
        );
    }

    #[test]
    fn validation_catches_empty_title_and_id() {
        let empty_page_id = SettingsPage::new("", SettingsText::literal("FoTok"));
        assert_eq!(
            empty_page_id.validate(),
            Err(SettingsValidationError::EmptyPageId)
        );

        let empty_page_title = SettingsPage::new("fotok", SettingsText::literal(" "));
        assert_eq!(
            empty_page_title.validate(),
            Err(SettingsValidationError::EmptyPageTitle {
                page_id: "fotok".to_string()
            })
        );

        let empty_page_sections = SettingsPage::new("fotok", SettingsText::literal("FoTok"));
        assert_eq!(
            empty_page_sections.validate(),
            Err(SettingsValidationError::EmptyPageSections {
                page_id: "fotok".to_string()
            })
        );

        let empty_section_items = SettingsPage::new("fotok", SettingsText::literal("FoTok"))
            .push_section(SettingsSection::new("general", None));
        assert_eq!(
            empty_section_items.validate(),
            Err(SettingsValidationError::EmptySectionItems {
                section_id: "general".to_string()
            })
        );

        let empty_item_id = SettingsPage::new("fotok", SettingsText::literal("FoTok"))
            .push_section(
                SettingsSection::new("general", None).push_item(SettingsItem::action(
                    " ",
                    SettingsText::literal("Open logs"),
                    ActionItem::new("open_logs"),
                )),
            );
        assert_eq!(
            empty_item_id.validate(),
            Err(SettingsValidationError::EmptyItemId)
        );

        let empty_item_title = SettingsPage::new("fotok", SettingsText::literal("FoTok"))
            .push_section(
                SettingsSection::new("general", None).push_item(SettingsItem::action(
                    "open_logs",
                    SettingsText::literal(" "),
                    ActionItem::new("open_logs"),
                )),
            );
        assert_eq!(
            empty_item_title.validate(),
            Err(SettingsValidationError::EmptyItemTitle {
                id: "open_logs".to_string()
            })
        );
    }

    #[test]
    fn validation_catches_invalid_item_payloads() {
        let empty_toggle_key = SettingsPage::new("fotok", SettingsText::literal("FoTok"))
            .push_section(
                SettingsSection::new("general", None).push_item(SettingsItem::toggle(
                    "enabled",
                    SettingsText::literal("Enabled"),
                    ToggleItem::new(" ", false),
                )),
            );
        assert_eq!(
            empty_toggle_key.validate(),
            Err(SettingsValidationError::EmptyPersistKey {
                id: "enabled".to_string()
            })
        );

        let invalid_number = SettingsPage::new("fotok", SettingsText::literal("FoTok"))
            .push_section(
                SettingsSection::new("general", None).push_item(SettingsItem::input(
                    "delay",
                    SettingsText::literal("Delay"),
                    InputItem::number("fotok.delay", "abc"),
                )),
            );
        assert_eq!(
            invalid_number.validate(),
            Err(SettingsValidationError::InvalidNumberDefault {
                id: "delay".to_string(),
                value: "abc".to_string()
            })
        );

        for invalid_default in ["NaN", "inf", "-inf", "1e309"] {
            let invalid_number = SettingsPage::new("fotok", SettingsText::literal("FoTok"))
                .push_section(SettingsSection::new("general", None).push_item(
                    SettingsItem::input(
                        "delay",
                        SettingsText::literal("Delay"),
                        InputItem::number("fotok.delay", invalid_default),
                    ),
                ));
            assert_eq!(
                invalid_number.validate(),
                Err(SettingsValidationError::InvalidNumberDefault {
                    id: "delay".to_string(),
                    value: invalid_default.to_string()
                })
            );
        }

        let empty_input_key = SettingsPage::new("fotok", SettingsText::literal("FoTok"))
            .push_section(
                SettingsSection::new("general", None).push_item(SettingsItem::input(
                    "region",
                    SettingsText::literal("Region"),
                    InputItem::text(" ", "US"),
                )),
            );
        assert_eq!(
            empty_input_key.validate(),
            Err(SettingsValidationError::EmptyPersistKey {
                id: "region".to_string()
            })
        );

        let mut toggle = ToggleItem::new("fotok.enabled", false);
        toggle.action = Some(" ".to_string());
        let empty_toggle_action = SettingsPage::new("fotok", SettingsText::literal("FoTok"))
            .push_section(
                SettingsSection::new("general", None).push_item(SettingsItem::toggle(
                    "enabled",
                    SettingsText::literal("Enabled"),
                    toggle,
                )),
            );
        assert_eq!(
            empty_toggle_action.validate(),
            Err(SettingsValidationError::EmptyToggleAction {
                id: "enabled".to_string()
            })
        );

        let empty_action_id = SettingsPage::new("fotok", SettingsText::literal("FoTok"))
            .push_section(
                SettingsSection::new("general", None).push_item(SettingsItem::action(
                    "open_logs",
                    SettingsText::literal("Open logs"),
                    ActionItem::new(" "),
                )),
            );
        assert_eq!(
            empty_action_id.validate(),
            Err(SettingsValidationError::EmptyActionId {
                id: "open_logs".to_string()
            })
        );

        let mut action = ActionItem::new("open_logs");
        action.route = Some(" ".to_string());
        let empty_action_route = SettingsPage::new("fotok", SettingsText::literal("FoTok"))
            .push_section(
                SettingsSection::new("general", None).push_item(SettingsItem::action(
                    "open_logs",
                    SettingsText::literal("Open logs"),
                    action,
                )),
            );
        assert_eq!(
            empty_action_route.validate(),
            Err(SettingsValidationError::EmptyActionRoute {
                id: "open_logs".to_string()
            })
        );

        let mut action = ActionItem::new("open_logs");
        action.native_hook = Some(" ".to_string());
        let empty_action_native_hook = SettingsPage::new("fotok", SettingsText::literal("FoTok"))
            .push_section(
                SettingsSection::new("general", None).push_item(SettingsItem::action(
                    "open_logs",
                    SettingsText::literal("Open logs"),
                    action,
                )),
            );
        assert_eq!(
            empty_action_native_hook.validate(),
            Err(SettingsValidationError::EmptyActionNativeHook {
                id: "open_logs".to_string()
            })
        );
    }
}
