use std::collections::{BTreeMap, HashSet};
use std::path::{Path, PathBuf};
use std::sync::OnceLock;

use anyhow::{Context, Result, ensure};
use serde::Deserialize;

static PROFILE: OnceLock<Profile> = OnceLock::new();
const DEFAULT_PROFILE: &str = include_str!("../../../compat/47.1.3.json");

pub(crate) const STICKER_SHEET_47: (&str, &str) = ("LX/1DNw;", "LX/1DNv;");
pub(crate) const STICKER_SHEET_48: (&str, &str) = ("LX/17Ot;", "LX/17Oy;");
pub(crate) const STICKER_SHEET_4842: (&str, &str) = ("LX/18Kc;", "LX/18Kg;");

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct Profile {
    tiktok_version: String,
    bridge_adapter: Option<String>,
    #[serde(default)]
    hooks: BTreeMap<String, String>,
    classes: Classes,
}

#[derive(Deserialize)]
pub(crate) struct Classes {
    pub feed_panel: String,
    pub player: String,
    pub first_frame_event: String,
    pub like_drawable: String,
    pub comment_like: String,
    pub compact_comment_like: String,
    pub photo_comment_like: String,
    pub photo_comment_like_v2: Option<String>,
    #[serde(flatten)]
    pub template_classes: BTreeMap<String, String>,
}

#[cfg(test)]
pub(crate) fn read(path: &Path) -> Result<Classes> {
    read_profile(path).map(|profile| profile.classes)
}

pub(crate) fn migration_classes(path: &Path) -> Result<Classes> {
    let profile = read_profile(path)?;
    let mut classes = profile.classes;
    let hooks = if profile.hooks.is_empty() && profile.tiktok_version == "48.0.4" {
        bundled_hooks().clone()
    } else {
        profile.hooks
    };
    for (role, target) in hooks {
        if let Some(previous) = classes
            .template_classes
            .insert(role.clone(), target.clone())
        {
            ensure!(previous == target, "hook and template disagree for {role}");
        }
    }
    Ok(classes)
}

fn read_profile(path: &Path) -> Result<Profile> {
    let json = std::fs::read_to_string(path)
        .with_context(|| format!("read class profile {}", path.display()))?;
    parse(&json).with_context(|| format!("load class profile {}", path.display()))
}

pub(crate) fn load(path: &Path) -> Result<()> {
    let profile = read_profile(path)?;
    ensure!(PROFILE.set(profile).is_ok(), "class profile already loaded");
    Ok(())
}

pub(crate) fn classes() -> &'static Classes {
    &profile().classes
}

pub(crate) fn tiktok_version() -> &'static str {
    &profile().tiktok_version
}

pub(crate) fn hook_classes() -> &'static BTreeMap<String, String> {
    if tiktok_version() == "48.4.2" {
        return &profile().hooks;
    }
    static EMPTY: OnceLock<BTreeMap<String, String>> = OnceLock::new();
    if tiktok_version() == "48.0.4" {
        bundled_hooks()
    } else {
        EMPTY.get_or_init(BTreeMap::new)
    }
}

fn bundled_hooks() -> &'static BTreeMap<String, String> {
    static HOOKS: OnceLock<BTreeMap<String, String>> = OnceLock::new();
    HOOKS.get_or_init(|| {
        serde_json::from_str(include_str!("../../../compat/48.0.4/hooks.json")).unwrap()
    })
}

pub(crate) fn bridge_adapter_dir(project_root: &Path) -> PathBuf {
    let adapter = profile()
        .bridge_adapter
        .as_deref()
        .or_else(|| default_profile().bridge_adapter.as_deref())
        .expect("bundled profile must select a bridge adapter");
    project_root.join("compat").join(adapter)
}

fn profile() -> &'static Profile {
    PROFILE.get().unwrap_or_else(|| default_profile())
}

fn default_profile() -> &'static Profile {
    static BUNDLED: OnceLock<Profile> = OnceLock::new();
    BUNDLED.get_or_init(|| parse(DEFAULT_PROFILE).expect("invalid bundled TikTok profile"))
}

fn parse(json: &str) -> Result<Profile> {
    let profile: Profile = serde_json::from_str(json)?;
    ensure!(
        !profile.tiktok_version.trim().is_empty(),
        "missing TikTok version"
    );
    if let Some(adapter) = &profile.bridge_adapter {
        ensure!(
            adapter
                .split('.')
                .all(|part| { !part.is_empty() && part.bytes().all(|byte| byte.is_ascii_digit()) }),
            "invalid bridge adapter version {adapter:?}"
        );
    }
    let classes = &profile.classes;
    let mut hooks = HashSet::new();
    for (role, target) in &profile.hooks {
        ensure!(hooks.insert(target), "multiple hooks use {target}");
        if let Some(class) = classes.template_classes.get(role) {
            ensure!(class == target, "hook and template disagree for {role}");
        }
    }
    ensure!(
        profile.tiktok_version == "48.4.2" || classes.photo_comment_like_v2.is_some(),
        "missing photo_comment_like_v2"
    );
    let mut seen = HashSet::new();
    for descriptor in classes
        .template_classes
        .keys()
        .chain(profile.hooks.keys())
        .chain(profile.hooks.values())
        .map(String::as_str)
        .chain(classes.descriptors())
    {
        let valid = descriptor
            .strip_prefix('L')
            .and_then(|s| s.strip_suffix(';'))
            .is_some_and(|s| {
                s.split('/').all(|part| {
                    !part.is_empty()
                        && part
                            .chars()
                            .all(|c| c.is_alphanumeric() || matches!(c, '_' | '$' | '-'))
                })
            });
        ensure!(valid, "invalid class descriptor {descriptor:?}");
    }
    for descriptor in classes.named_roles() {
        ensure!(seen.insert(descriptor), "multiple roles use {descriptor}");
    }
    Ok(profile)
}

impl Classes {
    pub(crate) fn resolve<'a>(&'a self, descriptor: &'a str) -> &'a str {
        self.template_classes
            .get(descriptor)
            .map_or(descriptor, String::as_str)
    }

    pub(crate) fn descriptors(&self) -> impl Iterator<Item = &str> {
        self.named_roles()
            .chain(self.template_classes.values().map(String::as_str))
    }

    fn named_roles(&self) -> impl Iterator<Item = &str> {
        [
            &self.feed_panel,
            &self.player,
            &self.first_frame_event,
            &self.like_drawable,
            &self.comment_like,
            &self.compact_comment_like,
            &self.photo_comment_like,
        ]
        .into_iter()
        .map(String::as_str)
        .chain(self.photo_comment_like_v2.as_deref())
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn migration_includes_hooks_without_duplicating_template_roles() {
        for (version, count) in [("48.0.4", 274), ("48.4.2", 273)] {
            let path = Path::new(env!("CARGO_MANIFEST_DIR")).join(format!("compat/{version}.json"));
            let classes = migration_classes(&path).unwrap();
            assert_eq!(classes.descriptors().collect::<HashSet<_>>().len(), count);
            assert!(
                bundled_hooks()
                    .keys()
                    .all(|role| classes.template_classes.contains_key(role))
            );
        }
    }

    #[test]
    fn invalid_hook_profiles_fail_before_matching() {
        let profile: serde_json::Value = serde_json::from_str(DEFAULT_PROFILE).unwrap();
        for hooks in [
            serde_json::json!({"LX/A;": "invalid"}),
            serde_json::json!({"LX/A;": "LX/B;", "LX/C;": "LX/B;"}),
            serde_json::json!({"LX/05yG;": "LX/Other;"}),
        ] {
            let mut input = profile.clone();
            input["hooks"] = hooks;
            assert!(parse(&input.to_string()).is_err());
        }
    }

    #[test]
    fn hooks_4842_cover_previous_roles_without_aliases() {
        let current = parse(include_str!("../../../compat/48.4.2.json")).unwrap();
        let previous: BTreeMap<String, String> =
            serde_json::from_str(include_str!("../../../compat/48.0.4/hooks.json")).unwrap();
        assert!(current.hooks.keys().eq(previous.keys()));
        let targets: HashSet<_> = current.hooks.values().collect();
        assert_eq!(targets.len(), current.hooks.len());
        for (role, target) in current.hooks {
            if let Some(class) = current.classes.template_classes.get(&role) {
                assert_eq!(&target, class);
            }
        }
    }

    #[test]
    fn only_4842_can_omit_the_second_photo_comment_host() {
        let mut profile: serde_json::Value = serde_json::from_str(DEFAULT_PROFILE).unwrap();
        profile["classes"]
            .as_object_mut()
            .unwrap()
            .remove("photo_comment_like_v2");
        for version in ["47.1.3", "48.0.4", "48.4.2"] {
            profile["tiktok_version"] = version.into();
            assert_eq!(parse(&profile.to_string()).is_ok(), version == "48.4.2");
        }
    }
}
