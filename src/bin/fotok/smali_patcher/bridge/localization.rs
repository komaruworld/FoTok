use std::collections::HashSet;
use std::fmt::{self, Write};

use anyhow::{Context, Result, ensure};
use serde::de::{self, MapAccess, Visitor};
use serde::{Deserialize, Deserializer};

const CATALOG_JSON: &str =
    include_str!(concat!(env!("CARGO_MANIFEST_DIR"), "/locales/catalog.json"));
const ENGLISH_JSON: &str = include_str!(concat!(env!("CARGO_MANIFEST_DIR"), "/locales/en.json"));
const LANGUAGE_TABLES_MARKER: &str = "    # __FOTOK_LANGUAGE_TABLES__";
const LOCALIZATION_SCHEMA_VERSION: u32 = 2;
const MAX_TABLE_ROWS: usize = i16::MAX as usize;
const PRE_REFORM_RUSSIAN_JSON: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/locales/ru-petr1708.json"
));
const RUSSIAN_JSON: &str = include_str!(concat!(env!("CARGO_MANIFEST_DIR"), "/locales/ru.json"));
const SIMPLIFIED_CHINESE_JSON: &str =
    include_str!(concat!(env!("CARGO_MANIFEST_DIR"), "/locales/zh-Hans.json"));
const UKRAINIAN_JSON: &str = include_str!(concat!(env!("CARGO_MANIFEST_DIR"), "/locales/uk.json"));

#[derive(Debug)]
struct LocalizationCatalog {
    index: LocalizationIndex,
    english: LocaleCatalog,
    pre_reform_russian: LocaleCatalog,
    russian: LocaleCatalog,
    simplified_chinese: LocaleCatalog,
    ukrainian: LocaleCatalog,
}

#[derive(Debug, Deserialize)]
#[serde(deny_unknown_fields)]
struct LocalizationIndex {
    schema_version: u32,
    russian_source: Vec<String>,
    english_source: Vec<String>,
}

#[derive(Debug, Deserialize)]
#[serde(deny_unknown_fields)]
struct LocaleCatalog {
    schema_version: u32,
    locale: String,
    translations: TranslationMap,
}

#[derive(Debug)]
struct TranslationMap {
    entries: Vec<Translation>,
}

#[derive(Debug)]
struct Translation {
    id: String,
    text: String,
}

pub(super) fn render_language_smali(template: &str) -> Result<String> {
    let marker_count = template.matches(LANGUAGE_TABLES_MARKER).count();
    ensure!(
        marker_count == 1,
        "FoTokLanguage.smali must contain exactly one localization marker, found {marker_count}"
    );

    let catalog = parse_catalog()?;
    catalog.validate()?;
    let tables = catalog.render_tables();
    Ok(template.replacen(LANGUAGE_TABLES_MARKER, &tables, 1))
}

fn parse_catalog() -> Result<LocalizationCatalog> {
    Ok(LocalizationCatalog {
        index: serde_json::from_str(CATALOG_JSON).context("parse locales/catalog.json")?,
        english: parse_locale_catalog("locales/en.json", ENGLISH_JSON)?,
        pre_reform_russian: parse_locale_catalog(
            "locales/ru-petr1708.json",
            PRE_REFORM_RUSSIAN_JSON,
        )?,
        russian: parse_locale_catalog("locales/ru.json", RUSSIAN_JSON)?,
        simplified_chinese: parse_locale_catalog("locales/zh-Hans.json", SIMPLIFIED_CHINESE_JSON)?,
        ukrainian: parse_locale_catalog("locales/uk.json", UKRAINIAN_JSON)?,
    })
}

fn parse_locale_catalog(path: &str, source: &str) -> Result<LocaleCatalog> {
    serde_json::from_str(source).with_context(|| format!("parse {path}"))
}

impl LocalizationCatalog {
    fn validate(&self) -> Result<()> {
        self.index.validate()?;
        for (path, expected_locale, catalog) in self.locale_catalogs() {
            catalog.validate(path, expected_locale)?;
            validate_matching_ids(&self.index, path, &catalog.translations)?;
        }
        Ok(())
    }

    fn locale_catalogs(&self) -> [(&'static str, &'static str, &LocaleCatalog); 5] {
        [
            ("locales/ru.json", "ru", &self.russian),
            (
                "locales/ru-petr1708.json",
                "ru-petr1708",
                &self.pre_reform_russian,
            ),
            ("locales/en.json", "en", &self.english),
            ("locales/uk.json", "uk", &self.ukrainian),
            ("locales/zh-Hans.json", "zh-Hans", &self.simplified_chinese),
        ]
    }

    fn render_tables(&self) -> String {
        let mut output = String::new();
        render_table(
            &mut output,
            "ENGLISH_TEXT",
            self.index.russian_source.iter().map(|translation_id| {
                [
                    self.russian
                        .translations
                        .get(translation_id)
                        .expect("validated Russian translation"),
                    self.english
                        .translations
                        .get(translation_id)
                        .expect("validated English translation"),
                    self.ukrainian
                        .translations
                        .get(translation_id)
                        .expect("validated Ukrainian translation"),
                    self.simplified_chinese
                        .translations
                        .get(translation_id)
                        .expect("validated Simplified Chinese translation"),
                    self.pre_reform_russian
                        .translations
                        .get(translation_id)
                        .expect("validated pre-reform Russian translation"),
                ]
            }),
        );
        output.push('\n');
        render_table(
            &mut output,
            "RUSSIAN_TEXT",
            self.index.english_source.iter().map(|translation_id| {
                [
                    self.english
                        .translations
                        .get(translation_id)
                        .expect("validated English translation"),
                    self.russian
                        .translations
                        .get(translation_id)
                        .expect("validated Russian translation"),
                    self.ukrainian
                        .translations
                        .get(translation_id)
                        .expect("validated Ukrainian translation"),
                    self.simplified_chinese
                        .translations
                        .get(translation_id)
                        .expect("validated Simplified Chinese translation"),
                    self.pre_reform_russian
                        .translations
                        .get(translation_id)
                        .expect("validated pre-reform Russian translation"),
                ]
            }),
        );
        output
    }
}

impl LocalizationIndex {
    fn validate(&self) -> Result<()> {
        ensure!(
            self.schema_version == LOCALIZATION_SCHEMA_VERSION,
            "unsupported locales/catalog.json schema version {}; expected {LOCALIZATION_SCHEMA_VERSION}",
            self.schema_version
        );
        validate_translation_ids("russian_source", &self.russian_source)?;
        validate_translation_ids("english_source", &self.english_source)?;
        Ok(())
    }

    fn unique_id_count(&self) -> usize {
        self.russian_source
            .iter()
            .chain(&self.english_source)
            .collect::<HashSet<_>>()
            .len()
    }

    fn translation_ids(&self) -> impl Iterator<Item = &str> {
        self.russian_source
            .iter()
            .chain(&self.english_source)
            .map(String::as_str)
    }
}

impl LocaleCatalog {
    fn validate(&self, path: &str, expected_locale: &str) -> Result<()> {
        ensure!(
            self.schema_version == LOCALIZATION_SCHEMA_VERSION,
            "unsupported {path} schema version {}; expected {LOCALIZATION_SCHEMA_VERSION}",
            self.schema_version
        );
        ensure!(
            self.locale == expected_locale,
            "{path} declares locale {:?}; expected {expected_locale:?}",
            self.locale
        );
        for translation in self.translations.iter() {
            ensure!(
                is_valid_translation_id(&translation.id),
                "{path} contains invalid translation ID {:?}",
                translation.id
            );
            ensure!(
                !translation.text.trim().is_empty(),
                "{path} contains an empty translation for {:?}",
                translation.id
            );
        }
        Ok(())
    }
}

impl TranslationMap {
    fn iter(&self) -> impl ExactSizeIterator<Item = &Translation> {
        self.entries.iter()
    }

    fn len(&self) -> usize {
        self.entries.len()
    }

    fn get(&self, translation_id: &str) -> Option<&str> {
        self.entries
            .iter()
            .find(|translation| translation.id == translation_id)
            .map(|translation| translation.text.as_str())
    }
}

impl<'de> Deserialize<'de> for TranslationMap {
    fn deserialize<D>(deserializer: D) -> std::result::Result<Self, D::Error>
    where
        D: Deserializer<'de>,
    {
        deserializer.deserialize_map(TranslationMapVisitor)
    }
}

struct TranslationMapVisitor;

impl<'de> Visitor<'de> for TranslationMapVisitor {
    type Value = TranslationMap;

    fn expecting(&self, formatter: &mut fmt::Formatter<'_>) -> fmt::Result {
        formatter.write_str("an object mapping translation IDs to localized text")
    }

    fn visit_map<M>(self, mut map: M) -> std::result::Result<Self::Value, M::Error>
    where
        M: MapAccess<'de>,
    {
        let mut entries = Vec::with_capacity(map.size_hint().unwrap_or(0));
        let mut translation_ids = HashSet::with_capacity(entries.capacity());
        while let Some((id, text)) = map.next_entry::<String, String>()? {
            if !translation_ids.insert(id.clone()) {
                return Err(de::Error::custom(format_args!(
                    "duplicate translation ID {id:?}"
                )));
            }
            entries.push(Translation { id, text });
        }
        Ok(TranslationMap { entries })
    }
}

fn validate_translation_ids(table_name: &str, translation_ids: &[String]) -> Result<()> {
    ensure!(
        !translation_ids.is_empty(),
        "locales/catalog.json:{table_name} is empty"
    );
    ensure!(
        translation_ids.len() <= MAX_TABLE_ROWS,
        "locales/catalog.json:{table_name} has {} rows; maximum is {MAX_TABLE_ROWS}",
        translation_ids.len()
    );

    let mut unique_ids = HashSet::with_capacity(translation_ids.len());
    for translation_id in translation_ids {
        ensure!(
            is_valid_translation_id(translation_id),
            "locales/catalog.json:{table_name} contains invalid translation ID {translation_id:?}"
        );
        ensure!(
            unique_ids.insert(translation_id),
            "locales/catalog.json:{table_name} contains duplicate translation ID {translation_id:?}"
        );
    }
    Ok(())
}

fn validate_matching_ids(
    index: &LocalizationIndex,
    path: &str,
    translations: &TranslationMap,
) -> Result<()> {
    ensure!(
        translations.len() == index.unique_id_count(),
        "{path} has {} translations; locales/catalog.json declares {} unique IDs",
        translations.len(),
        index.unique_id_count()
    );
    for translation_id in index.translation_ids() {
        ensure!(
            translations.get(translation_id).is_some(),
            "{path} is missing translation ID {translation_id:?}"
        );
    }
    Ok(())
}

fn is_valid_translation_id(translation_id: &str) -> bool {
    let segments = translation_id.split('.').collect::<Vec<_>>();
    segments.len() >= 2
        && segments.iter().all(|segment| {
            segment
                .chars()
                .next()
                .is_some_and(|character| character.is_ascii_lowercase())
                && segment.chars().all(|character| {
                    character.is_ascii_lowercase() || character.is_ascii_digit() || character == '_'
                })
        })
}

fn render_table<'a>(
    output: &mut String,
    field_name: &str,
    rows: impl ExactSizeIterator<Item = [&'a str; 5]>,
) {
    writeln!(output, "    const/16 v0, {:#x}\n", rows.len())
        .expect("write localization table size");
    output.push_str("    new-array v0, v0, [[Ljava/lang/String;\n\n");

    for (row_index, values) in rows.enumerate() {
        for (value_index, value) in values.into_iter().enumerate() {
            writeln!(
                output,
                "    const-string v{}, \"{}\"\n",
                value_index + 1,
                smali_string_escape(value)
            )
            .expect("write localized string");
        }
        output.push_str("    filled-new-array {v1, v2, v3, v4, v5}, [Ljava/lang/String;\n\n");
        output.push_str("    move-result-object v1\n\n");
        writeln!(output, "    const/16 v6, {row_index:#x}\n")
            .expect("write localization row index");
        output.push_str("    aput-object v1, v0, v6\n\n");
    }

    writeln!(
        output,
        "    sput-object v0, Ldev/fotok/bridge/FoTokLanguage;->{field_name}:[[Ljava/lang/String;"
    )
    .expect("write localization table field");
}

fn smali_string_escape(value: &str) -> String {
    let mut escaped = String::with_capacity(value.len());
    for character in value.chars() {
        match character {
            '\\' => escaped.push_str("\\\\"),
            '"' => escaped.push_str("\\\""),
            '\n' => escaped.push_str("\\n"),
            '\r' => escaped.push_str("\\r"),
            '\t' => escaped.push_str("\\t"),
            character if character.is_ascii() && !character.is_control() => {
                escaped.push(character);
            }
            character => {
                let mut buffer = [0; 2];
                for code_unit in character.encode_utf16(&mut buffer) {
                    write!(escaped, "\\u{code_unit:04x}").expect("write Unicode escape");
                }
            }
        }
    }
    escaped
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn bundled_catalog_is_valid() {
        let catalog = parse_catalog().expect("parse bundled localization catalogs");

        catalog.validate().expect("validate localization catalogs");

        assert_eq!(catalog.index.russian_source.len(), 283);
        assert_eq!(catalog.index.english_source.len(), 19);
        assert_eq!(catalog.index.unique_id_count(), 300);
        assert_eq!(
            catalog.russian.translations.get("news.fotok"),
            Some("Новости FoTok")
        );
        assert_eq!(
            catalog.english.translations.get("news.fotok"),
            Some("FoTok news")
        );
        assert_eq!(
            catalog.pre_reform_russian.translations.get("news.fotok"),
            Some("Вѣсти FoTok")
        );
    }

    #[test]
    fn duplicate_translation_ids_are_rejected() {
        let source = r#"{
            "schema_version": 2,
            "locale": "en",
            "translations": {"common.same": "first", "common.same": "second"}
        }"#;

        let error = serde_json::from_str::<LocaleCatalog>(source)
            .expect_err("reject duplicate translation ID");

        assert!(error.to_string().contains("duplicate translation ID"));
    }

    #[test]
    fn translation_ids_use_dotted_lowercase_names() {
        assert!(is_valid_translation_id("news.fotok"));
        assert!(is_valid_translation_id("playback.hold_2x.title"));
        assert!(!is_valid_translation_id("news"));
        assert!(!is_valid_translation_id("News.FoTok"));
        assert!(!is_valid_translation_id("news..fotok"));
    }

    #[test]
    fn renderer_injects_both_translation_tables() {
        let template = concat!(
            ".method static constructor <clinit>()V\n",
            "    .registers 6\n\n",
            "    # __FOTOK_LANGUAGE_TABLES__\n\n",
            "    return-void\n",
            ".end method\n"
        );

        let rendered = render_language_smali(template).expect("render localized smali");

        assert!(!rendered.contains("__FOTOK_LANGUAGE_TABLES__"));
        let index = parse_catalog().unwrap().index;
        assert_eq!(
            rendered.matches("filled-new-array").count(),
            index.russian_source.len() + index.english_source.len()
        );
        assert!(rendered.contains(&format!("const/16 v0, 0x{:x}", index.russian_source.len())));
        assert!(rendered.contains(&format!("const/16 v0, 0x{:x}", index.english_source.len())));
        assert!(rendered.contains("filled-new-array {v1, v2, v3, v4, v5}, [Ljava/lang/String;"));
        assert!(rendered.contains("->ENGLISH_TEXT:[[Ljava/lang/String;"));
        assert!(rendered.contains("->RUSSIAN_TEXT:[[Ljava/lang/String;"));
    }

    #[test]
    fn smali_strings_escape_syntax_and_utf16() {
        assert_eq!(smali_string_escape("\"\\\n"), r#"\"\\\n"#);
        assert_eq!(smali_string_escape("2× 😀"), r#"2\u00d7 \ud83d\ude00"#);
    }
}
