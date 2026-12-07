use std::collections::{HashMap, HashSet};

use anyhow::{Result, bail};
use sha1::{Digest, Sha1};

use super::BRIDGE_SMALI_FILES;

pub(crate) const DEFAULT_OBFUSCATION_SEED: &str = "fotok-method-obfuscation-v1";

const FOTOK_CLASS_PREFIX: &str = "Ldev/fotok/bridge/";
const OBFUSCATED_NAME_BYTES: usize = 12;

const EXTERNAL_METHOD_SOURCES: &[&str] = &[
    include_str!("../../packages/build_verifier.rs"),
    include_str!("../../dex/dex_patcher.rs"),
    include_str!("../../../../../scripts/build.sh"),
    include_str!("../transforms/appearance.rs"),
    include_str!("../transforms/bubbles.rs"),
    include_str!("../transforms/camera.rs"),
    include_str!("../transforms/comment_images.rs"),
    include_str!("../transforms/comments.rs"),
    include_str!("../transforms/content_controls.rs"),
    include_str!("../transforms/downloads.rs"),
    include_str!("../transforms/external_links.rs"),
    include_str!("../transforms/feature_flags.rs"),
    include_str!("../transforms/feed.rs"),
    include_str!("../transforms/json_actions.rs"),
    include_str!("../transforms/messaging.rs"),
    include_str!("../transforms/network.rs"),
    include_str!("../transforms/offline_limits.rs"),
    include_str!("../transforms/playback.rs"),
    include_str!("../transforms/privacy.rs"),
    include_str!("../transforms/regex.rs"),
    include_str!("../transforms/resource_safety.rs"),
    include_str!("../transforms/rss.rs"),
    include_str!("../transforms/settings.rs"),
    include_str!("../transforms/share_links.rs"),
    include_str!("../transforms/startup.rs"),
    include_str!("../transforms/sticker_download.rs"),
    include_str!("../transforms/stickers.rs"),
    include_str!("../transforms/streak.rs"),
    include_str!("../transforms/support.rs"),
    include_str!("../transforms/uid.rs"),
];

#[derive(Debug, Clone, Eq, Hash, PartialEq)]
struct MethodKey {
    class_descriptor: String,
    name: String,
    descriptor: String,
}

#[derive(Debug)]
struct MethodDefinition {
    key: MethodKey,
    is_abstract: bool,
    is_native: bool,
    is_public_or_protected: bool,
    is_static: bool,
}

#[derive(Debug)]
pub(super) struct ObfuscationResult {
    pub(super) content: String,
    pub(super) replacements: usize,
}

pub(super) struct FotokFunctionObfuscator {
    class_supers: HashMap<String, String>,
    methods: HashSet<MethodKey>,
    renamed_methods: HashMap<MethodKey, String>,
}

impl FotokFunctionObfuscator {
    pub(super) fn new(seed: &str) -> Result<Self> {
        let seed = seed.trim();
        if seed.is_empty() {
            bail!("FoTok function obfuscation seed must not be empty");
        }
        if seed.len() > 1024 {
            bail!("FoTok function obfuscation seed must not exceed 1024 bytes");
        }

        let protected_names = protected_method_names();
        let reflected_names = reflected_method_names();
        let mut class_supers = HashMap::new();
        let mut definitions = Vec::new();

        for (_, content) in BRIDGE_SMALI_FILES {
            let Some(class_descriptor) = parse_class_descriptor(content) else {
                continue;
            };
            if let Some(super_descriptor) = parse_super_descriptor(content) {
                class_supers.insert(class_descriptor.clone(), super_descriptor);
            }
            definitions.extend(parse_method_definitions(content, &class_descriptor));
        }

        let methods = definitions
            .iter()
            .map(|definition| definition.key.clone())
            .collect::<HashSet<_>>();
        let mut occupied_ids = methods
            .iter()
            .map(|method| {
                (
                    method.class_descriptor.clone(),
                    method.name.clone(),
                    method.descriptor.clone(),
                )
            })
            .collect::<HashSet<_>>();
        let mut renamed_methods = HashMap::new();

        for definition in definitions {
            if !is_eligible(&definition, &protected_names, &reflected_names) {
                continue;
            }

            let mut attempt = 0;
            let obfuscated_name = loop {
                let candidate = obfuscated_method_name(seed, &definition.key, attempt);
                let method_id = (
                    definition.key.class_descriptor.clone(),
                    candidate.clone(),
                    definition.key.descriptor.clone(),
                );
                if occupied_ids.insert(method_id) {
                    break candidate;
                }
                attempt += 1;
            };
            renamed_methods.insert(definition.key, obfuscated_name);
        }

        Ok(Self {
            class_supers,
            methods,
            renamed_methods,
        })
    }

    pub(super) fn renamed_method_count(&self) -> usize {
        self.renamed_methods.len()
    }

    pub(super) fn apply(&self, content: &str) -> ObfuscationResult {
        let class_descriptor = parse_class_descriptor(content);
        let mut output = String::with_capacity(content.len());
        let mut replacements = 0;

        for line in content.split_inclusive('\n') {
            if line.trim_start().starts_with(".line ") {
                replacements += 1;
                continue;
            }

            let (line, reference_replacements) = self.replace_method_references(line);
            replacements += reference_replacements;
            let (line, declaration_replacements) = class_descriptor
                .as_deref()
                .map(|descriptor| self.replace_method_declaration(&line, descriptor))
                .unwrap_or((line, 0));
            replacements += declaration_replacements;
            output.push_str(&line);
        }

        ObfuscationResult {
            content: output,
            replacements,
        }
    }

    fn replace_method_declaration(&self, line: &str, class_descriptor: &str) -> (String, usize) {
        let Some(signature) = parse_method_signature(line) else {
            return (line.to_string(), 0);
        };
        let key = MethodKey {
            class_descriptor: class_descriptor.to_string(),
            name: signature.name.to_string(),
            descriptor: signature.descriptor.to_string(),
        };
        let Some(obfuscated_name) = self.renamed_methods.get(&key) else {
            return (line.to_string(), 0);
        };

        let mut output = String::with_capacity(line.len() + obfuscated_name.len());
        output.push_str(&line[..signature.name_start]);
        output.push_str(obfuscated_name);
        output.push_str(&line[signature.name_end..]);
        (output, 1)
    }

    fn replace_method_references(&self, line: &str) -> (String, usize) {
        let mut output = String::with_capacity(line.len());
        let mut remaining = line;
        let mut replacements = 0;

        while let Some(class_start) = remaining.find(FOTOK_CLASS_PREFIX) {
            output.push_str(&remaining[..class_start]);
            remaining = &remaining[class_start..];

            let Some(reference) = parse_method_reference(remaining) else {
                output.push_str(FOTOK_CLASS_PREFIX);
                remaining = &remaining[FOTOK_CLASS_PREFIX.len()..];
                continue;
            };
            let Some(obfuscated_name) = self.resolve_name(
                reference.class_descriptor,
                reference.name,
                reference.descriptor,
            ) else {
                output.push_str(&remaining[..reference.end]);
                remaining = &remaining[reference.end..];
                continue;
            };

            output.push_str(reference.class_descriptor);
            output.push_str("->");
            output.push_str(obfuscated_name);
            output.push_str(reference.descriptor);
            remaining = &remaining[reference.end..];
            replacements += 1;
        }

        output.push_str(remaining);
        (output, replacements)
    }

    fn resolve_name(&self, owner: &str, name: &str, descriptor: &str) -> Option<&str> {
        let mut current_owner = owner;
        loop {
            let key = MethodKey {
                class_descriptor: current_owner.to_string(),
                name: name.to_string(),
                descriptor: descriptor.to_string(),
            };
            if self.methods.contains(&key) {
                return self.renamed_methods.get(&key).map(String::as_str);
            }

            current_owner = self.class_supers.get(current_owner)?;
            if !current_owner.starts_with(FOTOK_CLASS_PREFIX) {
                return None;
            }
        }
    }
}

#[derive(Debug)]
struct MethodSignature<'a> {
    name: &'a str,
    descriptor: &'a str,
    name_start: usize,
    name_end: usize,
}

#[derive(Debug)]
struct MethodReference<'a> {
    class_descriptor: &'a str,
    name: &'a str,
    descriptor: &'a str,
    end: usize,
}

fn parse_class_descriptor(content: &str) -> Option<String> {
    parse_type_directive(content, ".class ")
}

fn parse_super_descriptor(content: &str) -> Option<String> {
    parse_type_directive(content, ".super ")
}

fn parse_type_directive(content: &str, directive: &str) -> Option<String> {
    content.lines().find_map(|line| {
        let declaration = line.strip_prefix(directive)?;
        declaration
            .split_ascii_whitespace()
            .last()
            .filter(|descriptor| descriptor.starts_with('L') && descriptor.ends_with(';'))
            .map(ToOwned::to_owned)
    })
}

fn parse_method_definitions(content: &str, class_descriptor: &str) -> Vec<MethodDefinition> {
    content
        .lines()
        .filter_map(|line| {
            let declaration = line.strip_prefix(".method ")?;
            let signature = parse_method_signature(line)?;
            let modifiers = declaration[..signature.name_start - ".method ".len()]
                .split_ascii_whitespace()
                .collect::<HashSet<_>>();
            Some(MethodDefinition {
                key: MethodKey {
                    class_descriptor: class_descriptor.to_string(),
                    name: signature.name.to_string(),
                    descriptor: signature.descriptor.to_string(),
                },
                is_abstract: modifiers.contains("abstract"),
                is_native: modifiers.contains("native"),
                is_public_or_protected: modifiers.contains("public")
                    || modifiers.contains("protected"),
                is_static: modifiers.contains("static"),
            })
        })
        .collect()
}

fn parse_method_signature(line: &str) -> Option<MethodSignature<'_>> {
    let declaration_start = line.find(".method ")?;
    if !line[..declaration_start].trim().is_empty() {
        return None;
    }

    let declaration = line.trim_end_matches(['\r', '\n']);
    let signature_start = declaration.rfind(char::is_whitespace)? + 1;
    let signature = &declaration[signature_start..];
    let descriptor_start = signature.find('(')?;
    let name = &signature[..descriptor_start];
    let descriptor = &signature[descriptor_start..];
    if name.is_empty() || parse_descriptor_end(descriptor)? != descriptor.len() {
        return None;
    }

    Some(MethodSignature {
        name,
        descriptor,
        name_start: signature_start,
        name_end: signature_start + name.len(),
    })
}

fn parse_method_reference(value: &str) -> Option<MethodReference<'_>> {
    let class_end = value.find(";->")? + 1;
    let class_descriptor = &value[..class_end];
    if !class_descriptor.starts_with(FOTOK_CLASS_PREFIX) {
        return None;
    }

    let name_start = class_end + 2;
    let descriptor_start = value[name_start..].find('(')? + name_start;
    let name = &value[name_start..descriptor_start];
    if name.is_empty() {
        return None;
    }
    let descriptor_end = parse_descriptor_end(&value[descriptor_start..])? + descriptor_start;

    Some(MethodReference {
        class_descriptor,
        name,
        descriptor: &value[descriptor_start..descriptor_end],
        end: descriptor_end,
    })
}

fn parse_descriptor_end(descriptor: &str) -> Option<usize> {
    let return_start = descriptor.find(')')? + 1;
    let return_length = parse_type_length(&descriptor[return_start..])?;
    Some(return_start + return_length)
}

fn parse_type_length(descriptor: &str) -> Option<usize> {
    let array_prefix = descriptor.bytes().take_while(|byte| *byte == b'[').count();
    let value = descriptor.as_bytes().get(array_prefix)?;
    let value_length = match value {
        b'L' => descriptor[array_prefix..].find(';')? + 1,
        b'B' | b'C' | b'D' | b'F' | b'I' | b'J' | b'S' | b'V' | b'Z' => 1,
        _ => return None,
    };
    Some(array_prefix + value_length)
}

fn is_eligible(
    definition: &MethodDefinition,
    protected_names: &HashSet<String>,
    reflected_names: &HashSet<String>,
) -> bool {
    let name = definition.key.name.as_str();
    if name.starts_with('<') || definition.is_abstract || definition.is_native {
        return false;
    }
    if definition.is_public_or_protected && !definition.is_static {
        return false;
    }
    !protected_names.contains(name) && !reflected_names.contains(name)
}

fn protected_method_names() -> HashSet<String> {
    EXTERNAL_METHOD_SOURCES
        .iter()
        .flat_map(|source| identifier_tokens(source))
        .collect()
}

fn reflected_method_names() -> HashSet<String> {
    BRIDGE_SMALI_FILES
        .iter()
        .flat_map(|(_, content)| content.lines())
        .filter_map(|line| line.trim().strip_prefix("const-string "))
        .filter_map(|line| line.split_once(',').map(|(_, value)| value.trim()))
        .filter_map(unquote_identifier)
        .map(ToOwned::to_owned)
        .collect()
}

fn unquote_identifier(value: &str) -> Option<&str> {
    let value = value.strip_prefix('"')?.strip_suffix('"')?;
    if value.is_empty()
        || !value
            .bytes()
            .all(|byte| byte.is_ascii_alphanumeric() || matches!(byte, b'_' | b'$'))
    {
        return None;
    }
    Some(value)
}

fn identifier_tokens(value: &str) -> Vec<String> {
    value
        .split(|character: char| {
            !character.is_ascii_alphanumeric() && !matches!(character, '_' | '$')
        })
        .filter(|token| {
            token
                .as_bytes()
                .first()
                .is_some_and(|byte| byte.is_ascii_alphabetic() || matches!(byte, b'_' | b'$'))
        })
        .map(ToOwned::to_owned)
        .collect()
}

fn obfuscated_method_name(seed: &str, method: &MethodKey, attempt: usize) -> String {
    let mut hasher = Sha1::new();
    hasher.update(b"fotok-method-v1\0");
    hasher.update(seed.as_bytes());
    hasher.update(b"\0");
    hasher.update(method.class_descriptor.as_bytes());
    hasher.update(b"\0");
    hasher.update(method.name.as_bytes());
    hasher.update(b"\0");
    hasher.update(method.descriptor.as_bytes());
    hasher.update(b"\0");
    hasher.update(attempt.to_le_bytes());
    let digest = hasher.finalize();

    let mut name = String::with_capacity(1 + OBFUSCATED_NAME_BYTES * 2);
    name.push('m');
    for byte in &digest[..OBFUSCATED_NAME_BYTES] {
        name.push_str(&format!("{byte:02x}"));
    }
    name
}

#[cfg(test)]
mod tests {
    use super::{DEFAULT_OBFUSCATION_SEED, FotokFunctionObfuscator};

    #[test]
    fn obfuscates_internal_methods_and_references_only() {
        let obfuscator = FotokFunctionObfuscator::new(DEFAULT_OBFUSCATION_SEED)
            .expect("create FoTok function obfuscator");
        let source = include_str!(concat!(
            env!("CARGO_MANIFEST_DIR"),
            "/android/smali/dev/fotok/bridge/downloads/FoTokMediaDownloader.smali"
        ));

        let result = obfuscator.apply(source);

        assert!(obfuscator.renamed_method_count() > 400);
        assert!(
            !result
                .content
                .contains(".method private static addBitRateVariant(")
        );
        assert!(
            !result
                .content
                .contains("Ldev/fotok/bridge/FoTokMediaDownloader;->addBitRateVariant(")
        );
        assert!(
            result
                .content
                .contains(".method public static downloadAudio(")
        );
        assert!(!result.content.contains("    .line "));

        let message_source = include_str!(concat!(
            env!("CARGO_MANIFEST_DIR"),
            "/android/smali/dev/fotok/bridge/messages/FoTokMessageJson.smali"
        ));
        let message_result = obfuscator.apply(message_source);
        assert!(
            message_result
                .content
                .contains(".method public static captureMediaInfo(")
        );

        let content_controls_source = include_str!(concat!(
            env!("CARGO_MANIFEST_DIR"),
            "/android/smali/dev/fotok/bridge/feed/FoTokContentControls.smali"
        ));
        let content_controls_result = obfuscator.apply(content_controls_source);
        assert!(
            content_controls_result
                .content
                .contains(".method public static hidePopularQueries()Z")
        );
        assert!(
            content_controls_result
                .content
                .contains(".method public static hideStickerSuggestions()Z")
        );

        let external_browser_source = include_str!(concat!(
            env!("CARGO_MANIFEST_DIR"),
            "/android/smali/dev/fotok/bridge/privacy/FoTokExternalBrowser.smali"
        ));
        let external_browser_result = obfuscator.apply(external_browser_source);
        for method in [
            "openSparkThirdContext",
            "openStoryLink",
            "openSparkActivity",
        ] {
            assert!(
                external_browser_result
                    .content
                    .contains(&format!(".method public static {method}(")),
                "external-link entry point was obfuscated: {method}"
            );
        }
    }

    #[test]
    fn uses_seeded_names_without_renaming_callbacks_or_native_methods() {
        let first = FotokFunctionObfuscator::new("first-seed").expect("create first obfuscator");
        let second = FotokFunctionObfuscator::new("second-seed").expect("create second obfuscator");
        let internal_method = r#".class public Ldev/fotok/bridge/FoTokLanguage;
.super Ljava/lang/Object;

.method private static detectTikTokLanguage(Landroid/content/Context;)Ljava/lang/String;
    .registers 1
    const/4 v0, 0x0
    return-object v0
.end method
"#;

        let first_output = first.apply(internal_method).content;
        let second_output = second.apply(internal_method).content;

        assert_ne!(first_output, second_output);

        let callback = r#".class public Ldev/fotok/bridge/FoTokUrlClick;
.super Ljava/lang/Object;

.method public onClick(Landroid/view/View;)V
    .registers 1
    return-void
.end method
"#;
        assert_eq!(first.apply(callback).content, callback);

        let native_method = r#".class public Ldev/fotok/bridge/FoTokNative;
.super Ljava/lang/Object;

.method public static native profileJson()Ljava/lang/String;
.end method
"#;
        assert_eq!(first.apply(native_method).content, native_method);
    }
}
