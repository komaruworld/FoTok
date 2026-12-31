mod catalog;
pub(super) mod class_names;
mod localization;
mod obfuscation;
mod privacy;
mod resources;
mod writer;

pub(super) use catalog::{BRIDGE_SMALI_FILES, OBSOLETE_BRIDGE_SMALI_FILES};
#[cfg(test)]
pub(super) use catalog::{
    FOTOK_RSS_INBOX_BRIDGE_SMALI, FOTOK_RSS_INBOX_UI_BRIDGE_SMALI, FOTOK_SUPPORT_GROUP_HOOK_SMALI,
};
pub(crate) use obfuscation::DEFAULT_OBFUSCATION_SEED;
pub(super) use writer::{TIKTOK_API_SMALI_FILE, copy_smali_overlay};
pub use writer::{write_bridge_smali, write_bridge_smali_with_seed};
