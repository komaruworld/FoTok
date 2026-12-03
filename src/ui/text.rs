use std::collections::BTreeMap;

use serde::{Deserialize, Serialize};

#[derive(Debug, Clone, Serialize, Deserialize, Eq, PartialEq)]
#[serde(tag = "kind", rename_all = "snake_case")]
pub enum SettingsText {
    Literal {
        value: String,
    },
    Localized {
        fallback_locale: String,
        values: BTreeMap<String, String>,
    },
}

impl SettingsText {
    pub fn literal(value: impl Into<String>) -> Self {
        Self::Literal {
            value: value.into(),
        }
    }

    pub fn localized<I, K, V>(fallback_locale: impl Into<String>, values: I) -> Self
    where
        I: IntoIterator<Item = (K, V)>,
        K: Into<String>,
        V: Into<String>,
    {
        let fallback_locale = fallback_locale.into();
        let mut values: BTreeMap<String, String> = values
            .into_iter()
            .map(|(locale, value)| (locale.into(), value.into()))
            .collect();
        values.entry(fallback_locale.clone()).or_default();

        Self::Localized {
            fallback_locale,
            values,
        }
    }

    pub fn resolve(&self, locale: &str) -> &str {
        match self {
            Self::Literal { value } => value,
            Self::Localized {
                fallback_locale,
                values,
            } => values
                .get(locale)
                .or_else(|| values.get(fallback_locale))
                .map(String::as_str)
                .unwrap_or_default(),
        }
    }

    pub fn is_empty(&self) -> bool {
        match self {
            Self::Literal { value } => value.trim().is_empty(),
            Self::Localized {
                fallback_locale,
                values,
            } => values
                .get(fallback_locale)
                .map(|value| value.trim().is_empty())
                .unwrap_or(true),
        }
    }
}

#[cfg(test)]
mod tests {
    use super::SettingsText;

    #[test]
    fn literal_serializes_as_compact_tagged_json() {
        let text = SettingsText::literal("FoTok");

        let json = serde_json::to_string(&text).expect("serialize settings text");

        assert_eq!(json, r#"{"kind":"literal","value":"FoTok"}"#);
    }

    #[test]
    fn localized_resolves_direct_locale_and_fallback() {
        let text =
            SettingsText::localized("ru", [("ru", "Настройки FoTok"), ("en", "FoTok settings")]);

        assert_eq!(text.resolve("ru"), "Настройки FoTok");
        assert_eq!(text.resolve("de"), "Настройки FoTok");
    }

    #[test]
    fn localized_inserts_missing_empty_fallback() {
        let text = SettingsText::localized("ru", [("en", "Mod settings")]);

        assert_eq!(text.resolve("de"), "");
        assert!(text.is_empty());
    }

    #[test]
    fn is_empty_trims_literal_and_localized_fallback() {
        let literal = SettingsText::literal("  ");
        let localized = SettingsText::localized("ru", [("ru", "  "), ("en", "Mod settings")]);

        assert!(literal.is_empty());
        assert!(localized.is_empty());
    }
}
