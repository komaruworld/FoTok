use std::fs;
use std::path::Path;

fn init_provider_template() -> String {
    let root = Path::new(env!("CARGO_MANIFEST_DIR"));
    fs::read_to_string(root.join("android/smali/dev/fotok/bridge/startup/FoTokInitProvider.smali"))
        .expect("read FoTok init provider")
}

#[test]
fn voice_comments_are_enabled_only_when_preference_is_missing() {
    let template = init_provider_template();
    let method_start = template
        .find(".method private static initializeDefaultPreferences")
        .expect("default preferences method");
    let method_end = template[method_start..]
        .find(".end method")
        .map(|offset| method_start + offset)
        .expect("default preferences method end");
    let method = &template[method_start..method_end];

    let key = method
        .find("fotok.quick.voice_comments")
        .expect("voice comments preference");
    let contains = method[key..]
        .find("SharedPreferences;->contains")
        .map(|offset| key + offset)
        .expect("existing preference guard");
    let existing_value_exit = method[contains..]
        .find("if-nez v2, :done")
        .map(|offset| contains + offset)
        .expect("preserve existing preference");
    let enabled_value = method[existing_value_exit..]
        .find("const/4 v2, 0x1")
        .map(|offset| existing_value_exit + offset)
        .expect("enabled default value");
    let write = method[enabled_value..]
        .find("SharedPreferences$Editor;->putBoolean")
        .map(|offset| enabled_value + offset)
        .expect("default preference write");

    assert!(key < contains);
    assert!(contains < existing_value_exit);
    assert!(existing_value_exit < enabled_value);
    assert!(enabled_value < write);
    assert!(
        template.contains(
            "FoTokInitProvider;->initializeDefaultPreferences(Landroid/content/Context;)V"
        )
    );
}
