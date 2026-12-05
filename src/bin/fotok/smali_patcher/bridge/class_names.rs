use std::borrow::Cow;
use std::collections::{BTreeMap, HashMap};
use std::sync::LazyLock;

use aho_corasick::AhoCorasick;
use regex::Regex;

// Keep strings and comments intact, including text that happens to contain a descriptor.
static TOKENS: LazyLock<Regex> = LazyLock::new(|| {
    Regex::new(r##""(?:\\.|[^"\\\n])*"|'(?:\\.|[^'\\\n])*'|#[^\n]*|L[\w$/-]+;"##)
        .expect("valid Smali token pattern")
});

pub(in crate::smali_patcher) struct ClassNames {
    replacements: HashMap<String, String>,
    candidates: AhoCorasick,
}

impl ClassNames {
    pub(in crate::smali_patcher) fn new(classes: &BTreeMap<String, String>) -> Self {
        let mut replacements = HashMap::new();
        for (old, new) in classes.iter().filter(|(old, new)| old != new) {
            replacements.insert(old.clone(), new.clone());
            let binary_name =
                |descriptor: &str| descriptor[1..descriptor.len() - 1].replace('/', ".");
            replacements.insert(
                format!("\"{}\"", binary_name(old)),
                format!("\"{}\"", binary_name(new)),
            );
            replacements.insert(format!("\"{old}\""), format!("\"{new}\""));
        }
        let candidates = AhoCorasick::new(replacements.keys()).expect("valid class names");
        Self {
            replacements,
            candidates,
        }
    }

    pub(in crate::smali_patcher) fn render<'a>(&self, source: &'a str) -> Cow<'a, str> {
        if !self.candidates.is_match(source) {
            return Cow::Borrowed(source);
        }
        let mut output = String::new();
        let mut cursor = 0;
        for token in TOKENS.find_iter(source) {
            if let Some(target) = self.replacements.get(token.as_str()) {
                output.push_str(&source[cursor..token.start()]);
                output.push_str(target);
                cursor = token.end();
            }
        }
        if cursor == 0 {
            return Cow::Borrowed(source);
        }
        output.push_str(&source[cursor..]);
        Cow::Owned(output)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn remaps_signatures_and_reflection_once_and_preserves_user_text() {
        let names = ClassNames::new(&BTreeMap::from([
            ("LX/One;".into(), "LX/Two;".into()),
            ("LX/Two;".into(), "LX/One;".into()),
        ]));
        assert_eq!(
            names.render(
                "LX/One;->read([LX/Two;LX/One;)LX/One; # LX/One;\n\"X.Two\" \"look up LX/One;\""
            ),
            "LX/Two;->read([LX/One;LX/Two;)LX/Two; # LX/One;\n\"X.One\" \"look up LX/One;\""
        );
    }

    #[test]
    fn bundled_profile_covers_external_types_in_bridge_templates() {
        let bundled: serde_json::Value =
            serde_json::from_str(include_str!("../../../../../compat/47.1.3.json")).unwrap();
        let classes = bundled["classes"].as_object().unwrap();
        let runtime = [
            "Ldev/fotok/",
            "Landroid/",
            "Ljava/",
            "Ljavax/",
            "Ldalvik/",
            "Lorg/json/",
            "Lorg/xmlpull/",
        ];
        for &(name, source) in super::super::catalog::BRIDGE_SMALI_FILES {
            for token in TOKENS.find_iter(source).map(|token| token.as_str()) {
                if token.starts_with('L') && !runtime.iter().any(|prefix| token.starts_with(prefix))
                {
                    assert!(
                        classes.contains_key(token)
                            || classes.values().any(|value| value.as_str() == Some(token)),
                        "{name}: add {token} to the bundled class profile"
                    );
                }
            }
        }
    }
}
