use super::*;

#[test]
fn camera_type_hook_preserves_stock_return_and_is_idempotent() {
    let source = r#".class public Lcom/ss/android/vesdk/VECameraSettings;
.super Ljava/lang/Object;

.method public getCameraType()Lcom/ss/android/vesdk/VECameraSettings$CAMERA_TYPE;
    .registers 2
    iget-object v0, p0, Lcom/ss/android/vesdk/VECameraSettings;->mConfigCameraType:Lcom/ss/android/vesdk/VECameraSettings$CAMERA_TYPE;
    return-object v0
.end method
"#;
    let (patched, count) = patch_fotok_camera_type(source).unwrap();
    assert_eq!(count, 1);
    assert!(
        patched.contains(
            "invoke-static/range {v0 .. v0}, Ldev/fotok/bridge/FoTokCamera60Fps;->select("
        )
    );
    assert!(patched.contains("move-result-object v0\n\n    return-object v0"));
    assert_eq!(
        patch_fotok_camera_type(&patched).unwrap(),
        (patched.as_ref().into(), 0)
    );
}

#[test]
fn camera_ab_keys_are_patchable() {
    for key in [
        "ve_is_in_camera2_blocklist",
        "ve_enable_camera_api2_detect",
        "avtools_enable_hd_record_resolution",
        "avtools_enable_hd_import_resolution",
        "ve_camera_fps_max",
        "ve_camera_type",
    ] {
        assert!(
            contains_fotok_ab_key(&format!(r#"const-string v0, "{key}""#)),
            "camera A/B transform must recognize {key}"
        );
    }
}
