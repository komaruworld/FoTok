use std::fs;
use std::path::Path;

fn bridge_template(file_name: &str) -> String {
    let root = Path::new(env!("CARGO_MANIFEST_DIR"));
    fs::read_to_string(root.join("android/smali/dev/fotok/bridge").join(file_name))
        .unwrap_or_else(|error| panic!("read {file_name}: {error}"))
}

fn smali_method<'a>(template: &'a str, signature: &str) -> &'a str {
    let start = template.find(signature).expect("method signature");
    let end = template[start..]
        .find(".end method")
        .map(|offset| start + offset)
        .expect("method end");
    &template[start..end]
}

#[test]
fn disabled_view_inspector_does_not_wrap_windows_or_scan_touches() {
    let inspector = bridge_template("diagnostics/FoTokViewInspector.smali");
    let callbacks = bridge_template("diagnostics/FoTokViewInspectorCallbacks.smali");
    let window_callback = bridge_template("diagnostics/FoTokViewInspectorWindowCallback.smali");

    let install = smali_method(
        &inspector,
        ".method public static install(Landroid/app/Activity;)V",
    );
    let enabled_check = install
        .find("FoTokViewInspector;->isEnabled")
        .expect("enabled guard");
    let window_access = install
        .find("Landroid/app/Activity;->getWindow")
        .expect("window access");
    assert!(enabled_check < window_access);
    assert!(install.contains("wrappedWindows:Ljava/util/WeakHashMap;"));

    let touch_copy = smali_method(
        &inspector,
        ".method public static copyFromTouch(Landroid/app/Activity;Landroid/view/View;FF)V",
    );
    let enabled_check = touch_copy
        .find("FoTokViewInspector;->isEnabled")
        .expect("touch enabled guard");
    let view_scan = touch_copy
        .find("FoTokViewInspector;->findTouchedView")
        .expect("touch view scan");
    assert!(enabled_check < view_scan);
    assert!(touch_copy.contains("new-instance v0, Ljava/lang/ref/WeakReference;"));
    assert!(!touch_copy.contains("copy skipped: disabled"));

    assert_eq!(callbacks.matches("FoTokViewInspector;->install").count(), 1);
    assert!(!callbacks.contains("FoTokViewInspector;->scheduleInstall"));
    assert!(!window_callback.contains("dispatch down"));
}

#[test]
fn inspector_install_scheduling_does_not_retain_activities() {
    let inspector = bridge_template("diagnostics/FoTokViewInspector.smali");
    let scheduling = smali_method(
        &inspector,
        ".method public static scheduleInstall(Landroid/app/Activity;)V",
    );

    assert!(scheduling.contains("FoTokViewInspector;->install"));
    assert!(!scheduling.contains("Landroid/os/Handler;"));
    assert!(!scheduling.contains("postDelayed"));
    assert!(inspector.contains("lastTouched:Ljava/lang/ref/WeakReference;"));
}
