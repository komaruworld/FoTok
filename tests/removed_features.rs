mod support;

use std::fs;
use std::path::{Path, PathBuf};

fn repository_root() -> PathBuf {
    PathBuf::from(env!("CARGO_MANIFEST_DIR"))
}

fn read_rust_tree(root: &Path) -> String {
    let mut pending_directories = vec![root.to_path_buf()];
    let mut source = String::new();

    while let Some(directory) = pending_directories.pop() {
        let mut entries = fs::read_dir(&directory)
            .unwrap_or_else(|error| panic!("read {}: {error}", directory.display()))
            .collect::<Result<Vec<_>, _>>()
            .unwrap_or_else(|error| panic!("read entry in {}: {error}", directory.display()));
        entries.sort_by_key(|entry| entry.path());

        for entry in entries {
            let path = entry.path();
            if path.is_dir() {
                pending_directories.push(path);
            } else if path.extension().is_some_and(|extension| extension == "rs") {
                source.push_str(
                    &fs::read_to_string(&path)
                        .unwrap_or_else(|error| panic!("read {}: {error}", path.display())),
                );
            }
        }
    }
    source
}

#[test]
fn game_score_feature_is_absent() {
    let root = repository_root();
    let bridge_directory = root.join("android/smali/dev/fotok/bridge");
    let settings_ui = fs::read_to_string(bridge_directory.join("settings/FoTokSectionUi.smali"))
        .expect("read active settings UI");

    assert!(!settings_ui.contains("FoTokGameScore"));
    assert!(!settings_ui.contains("Social Game"));
    support::assert_templates_absent(
        &bridge_directory,
        &[
            "FoTokGameScore.smali",
            "FoTokGameScoreClick.smali",
            "FoTokGameScoreContinuation.smali",
            "FoTokGameScoreRunClick.smali",
            "FoTokGameScoreRunnable.smali",
        ],
    );

    let patcher = read_rust_tree(&root.join("src/bin/fotok/smali_patcher"));
    let verifier = fs::read_to_string(root.join("src/bin/fotok/packages/build_verifier.rs"))
        .expect("read verifier");
    assert!(!patcher.contains("FOTOK_GAME_SCORE"));
    assert!(!verifier.contains("game_score_bridge"));
}

#[test]
fn theme_feature_is_absent() {
    let root = repository_root();
    let bridge_directory = root.join("android/smali/dev/fotok/bridge");
    support::assert_templates_absent(
        &bridge_directory,
        &[
            "FoTokFinishClick.smali",
            "FoTokIconPackApplyRunnable.smali",
            "FoTokIconPackDeleteClick.smali",
            "FoTokSvgDrawable.smali",
            "FoTokTheme.smali",
            "FoTokThemeAsset.smali",
            "FoTokThemeDeleteClick.smali",
            "FoTokThemeImports.smali",
            "FoTokThemePickClick.smali",
            "FoTokThemeRuntime.smali",
        ],
    );

    let smart_ui = fs::read_to_string(bridge_directory.join("diagnostics/FoTokSmartUi.smali"))
        .expect("read Beta UI");
    let activity =
        fs::read_to_string(bridge_directory.join("settings/FoTokSettingsActivity.smali"))
            .expect("read settings activity");
    let accent = fs::read_to_string(bridge_directory.join("appearance/colors/FoTokAccent.smali"))
        .expect("read accent bridge");
    assert!(!smart_ui.contains("FoTokTheme"));
    assert!(!activity.contains("FoTokTheme"));
    assert!(!accent.contains("FoTokTheme"));

    for inspector_template in [
        "diagnostics/FoTokViewInspectorCallbacks.smali",
        "diagnostics/FoTokViewInspectorInstallRunnable.smali",
        "diagnostics/FoTokViewInspectorWindowCallback.smali",
    ] {
        let inspector = fs::read_to_string(bridge_directory.join(inspector_template))
            .expect("read inspector template");
        assert!(!inspector.contains("FoTokThemeRuntime"));
    }

    let patcher = read_rust_tree(&root.join("src/bin/fotok/smali_patcher"));
    assert!(!patcher.contains("FOTOK_THEME_SMALI"));
    assert!(patcher.contains("FOTOK_ICON_PACK_ASSET_SMALI"));
}
