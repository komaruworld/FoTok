mod bridge;
mod engine;
mod transforms;
mod workspace;

pub(crate) use bridge::DEFAULT_OBFUSCATION_SEED;
#[cfg(test)]
use bridge::write_bridge_smali;
pub use bridge::write_bridge_smali_with_seed;
pub use engine::{PatchOptions, patch_dir_with_options, patch_dir_with_options_and_obfuscation};

#[cfg(test)]
use bridge::{
    FOTOK_RSS_INBOX_BRIDGE_SMALI, FOTOK_RSS_INBOX_UI_BRIDGE_SMALI, FOTOK_SUPPORT_GROUP_HOOK_SMALI,
    copy_smali_overlay,
};
#[cfg(test)]
use transforms::*;

#[cfg(test)]
mod tests;
