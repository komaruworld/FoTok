use super::*;
use std::fs;

fn patch_dir(dir: &std::path::Path) -> anyhow::Result<()> {
    patch_dir_with_options(dir, PatchOptions::default())
}

mod appearance;
mod bridge_catalog;
mod bridge_ui;
mod bubbles;
mod camera;
mod content_controls;
mod external_links;
mod google_auth;
mod infrastructure;
mod json_actions;
mod media_and_feed;
mod messaging;
mod network;
mod notifications;
mod playback;
mod privacy;
mod privacy_v48;
mod resource_safety;
mod rss;
mod section_navigation;
mod settings_and_comments;
mod streak;
mod support;
