use super::*;

fn fixture(version: &str, name: &str) -> String {
    fs::read_to_string(
        std::path::Path::new(env!("CARGO_MANIFEST_DIR"))
            .join("tests/fixtures/bubbles")
            .join(version)
            .join(name),
    )
    .unwrap()
}

#[test]
fn all_bubbles_hooks_both_catalog_versions_and_preserves_original_methods() {
    for (version, category) in [("47.1.3", "LX/1HYR;"), ("48.0.4", "LX/0p1X;")] {
        let source = fixture(version, "Catalog.smali");
        let (patched, count) = patch_fotok_all_bubbles(&source).unwrap();
        assert_eq!(count, 4);
        assert!(patched.contains(&format!(
            "{category}-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILcom/ss/android/ugc/aweme/models/CategoryExtra;)V"
        )));
        assert!(patched.contains("FoTokBubbles;->resourceIds(Ljava/util/Map;)Ljava/util/List;"));
        assert!(patched.contains("invoke-virtual {v0, p1}, Ljava/lang/String;->equals"));
        assert!(patched.contains("->getLoadedBubbleStyle(Ljava/lang/String;)"));
        for line in source.lines().filter(|line| !line.trim().is_empty()) {
            assert!(patched.contains(line), "original code lost: {line}");
        }
        assert_eq!(
            patch_fotok_all_bubbles(&patched).unwrap(),
            (patched.clone(), 0)
        );
        let outcome = PatchPipeline::dynamic_feature().apply(&source).unwrap();
        assert_eq!(outcome.content, patched);
    }
}

#[test]
fn all_bubbles_removes_whee_visibility_and_selection_gates_conditionally() {
    for version in ["47.1.3", "48.0.4"] {
        let source = fixture(version, "Whee.smali");
        let (patched, count) = patch_fotok_all_bubbles(&source).unwrap();
        assert_eq!(count, 2);
        assert!(patched.contains("return-object p0\n    :fotok_bubbles_original"));
        assert!(patched.contains("const/4 v0, 0x0\n    return v0\n    :fotok_bubbles_original"));
        assert_eq!(patched.matches("FoTokBubbles;->isEnabled()Z").count(), 2);
        assert_eq!(
            patch_fotok_all_bubbles(&patched).unwrap(),
            (patched.as_ref().into(), 0)
        );
    }
}

#[test]
fn all_bubbles_rejects_changed_catalog_and_ignores_unrelated_classes() {
    let source = fixture("48.0.4", "Catalog.smali");
    assert!(patch_fotok_all_bubbles(&source.replace("getCategoryFromId", "newGetter")).is_err());
    assert!(patch_fotok_all_bubbles(&source.replace(".registers 3", ".registers 2")).is_err());
    let unrelated = source.replace("resources/ChatCustomizeResourceHelper;", "Other;");
    assert_eq!(
        patch_fotok_all_bubbles(&unrelated).unwrap(),
        (unrelated.as_str().into(), 0)
    );
}

#[test]
fn all_bubbles_bridge_and_menu_default_to_enabled() {
    let dir = tempfile::tempdir().unwrap();
    write_bridge_smali(dir.path()).unwrap();
    let bridge =
        fs::read_to_string(dir.path().join("dev/fotok/bridge/FoTokBubbles.smali")).unwrap();
    assert!(bridge.contains("const/4 v2, 0x1"));
    assert!(bridge.contains("fotok.messages.show_all_bubbles"));
    assert!(bridge.contains("fotok.enabled"));
    let ui = fs::read_to_string(dir.path().join("dev/fotok/bridge/FoTokSectionUi.smali")).unwrap();
    assert!(
        ui.contains("const-string v4, \"fotok.messages.show_all_bubbles\"\n\n    const/4 v5, 0x1")
    );
}
