use super::{TransformResult, smali_class_descriptor};
use anyhow::ensure;

const SESSION: &str = "Landroid/hardware/camera2/CameraCaptureSession;";
const BUILDER: &str = "Landroid/hardware/camera2/CaptureRequest$Builder;";
const CALLBACK: &str =
    "Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I";
const BRIDGE: &str = "Ldev/fotok/bridge/FoTokNativeCamera;";
const CREATE: &str = ".method public LJIIL(Ljava/util/List;LX/1VIM;Landroid/os/Handler;)V";

// TikTok 48.4.2 shares the session factory with TEImage2Mode. Only TEVideo2Mode
// with concrete outputs can enter the constrained path. v0 and v1 are locals.
const HIGH_SPEED: &str = r#"
    instance-of v0, p0, LX/1VI6;
    if-eqz v0, :fotok_regular_session
    if-eqz p1, :fotok_regular_session
    iget-object v0, p0, LX/1VI5;->LJIIJJI:Landroid/hardware/camera2/CameraDevice;
    iget-object v1, p0, LX/1VI5;->LJ:Landroid/hardware/camera2/CaptureRequest$Builder;
    invoke-static {v0, v1, p1, p2, p3}, Ldev/fotok/bridge/FoTokNativeCamera;->tryHighSpeed(Landroid/hardware/camera2/CameraDevice;Landroid/hardware/camera2/CaptureRequest$Builder;Ljava/util/List;Landroid/hardware/camera2/CameraCaptureSession$StateCallback;Landroid/os/Handler;)Z
    move-result v0
    if-eqz v0, :fotok_regular_session
    return-void

    :fotok_regular_session
"#;

pub(super) fn patch_camera_session(content: &str) -> TransformResult<'_> {
    if smali_class_descriptor(content) == Some("Lcom/ss/android/vesdk/r;")
        && content.contains("LJJLIIJ(ZFLjava/lang/String;)I")
        && content.contains("LJJJJZ:LX/1VLx;")
        && !content.contains("FoTokDirectVideo;->start(")
    {
        let start = "    const-string v2, \"te_record_start_record_ret\"";
        let stop = "    invoke-virtual {v0}, Lcom/ss/android/ttve/nativePort/TERecorderInterface;->LJJJJ()I";
        ensure!(
            content.matches(start).count() == 1 && content.matches(stop).count() == 1,
            "unexpected video segment methods"
        );
        // v3 is the native start result. The SDK reuses v0 for timing immediately afterwards.
        let begin = r#"    iget-object v0, p0, Lcom/ss/android/vesdk/r;->LJJJJZ:LX/1VLx;
    iget-object v0, v0, LX/1VLx;->LIZ:Ljava/lang/String;
    invoke-static {v0, p2, v3}, Ldev/fotok/bridge/FoTokDirectVideo;->start(Ljava/lang/String;FI)V"#;
        let end = "    invoke-static {}, Ldev/fotok/bridge/FoTokDirectVideo;->stop()V";
        let patched = content
            .replacen(start, &format!("{begin}\n\n{start}"), 1)
            .replacen(stop, &format!("{end}\n\n{stop}"), 1);
        return Ok((patched.into(), 2));
    }
    if smali_class_descriptor(content) == Some("LY/ARunnableS42S0101000_42_I1;")
        && content.contains("TERecorder@aadd.initializeNative")
        && !content.contains("FoTokDirectVideo;->complete(")
    {
        let anchor = "    iget-object v1, v0, Lcom/ss/android/vesdk/r;->LJJLIIIJLLLLLLLZ:LX/1Ra4;";
        ensure!(
            content.matches(anchor).count() == 1,
            "unexpected record completion"
        );
        let hook = r#"    iget-object v1, v0, Lcom/ss/android/vesdk/r;->LJJJJZ:LX/1VLx;
    iget-object v1, v1, LX/1VLx;->LIZ:Ljava/lang/String;
    iget v2, p0, LY/ARunnableS42S0101000_42_I1;->i1:I
    invoke-static {v1, v2}, Ldev/fotok/bridge/FoTokDirectVideo;->complete(Ljava/lang/String;I)V"#;
        return Ok((
            content
                .replacen(anchor, &format!("{hook}\n\n{anchor}"), 1)
                .into(),
            1,
        ));
    }
    if smali_class_descriptor(content) == Some("LX/1VLy;")
        && content.contains("\"OutputWidth\"")
        && content.contains("\"BitrateMode\"")
        && !content.contains("FoTokRecordingQuality;->commitEncoder(")
    {
        let header = ".method public static LJFF(Lcom/ss/android/vesdk/VEVideoEncodeSettings;)Lcom/ss/android/ttve/nativePort/TEBundle;\n    .registers 7\n";
        if content.contains(header) {
            let hook = "    invoke-static/range {p0 .. p0}, Ldev/fotok/bridge/FoTokRecordingQuality;->commitEncoder(Ljava/lang/Object;)V";
            return Ok((
                content
                    .replacen(header, &format!("{header}\n{hook}\n"), 1)
                    .into(),
                1,
            ));
        }
    }
    if smali_class_descriptor(content) != Some("LX/1VI5;")
        || !content.contains("\"TECameraModeBase\"")
        || !content.contains(CREATE)
        || content.contains(BRIDGE)
    {
        return Ok((content.into(), 0));
    }

    let header = format!("{CREATE}\n    .registers 11\n");
    ensure!(
        content.matches(&header).count() == 1,
        "unexpected Camera2 session factory register layout"
    );
    let mut patched = content.replacen(&header, &format!("{header}{HIGH_SPEED}"), 1);
    // Both stock submission methods keep their request builder in p1. Pass it
    // through so the actual session determines how to build and submit requests.
    for (name, hook, session, request) in [
        ("setRepeatingRequest", "repeat", "v0", "v2"),
        ("capture", "capture", "v1", "v0"),
    ] {
        let original = format!(
            "invoke-virtual {{{session}, {request}, p2, p3}}, {SESSION}->{name}(Landroid/hardware/camera2/CaptureRequest;{CALLBACK}"
        );
        ensure!(
            patched.matches(&original).count() == 1,
            "expected one Camera2 {name} call"
        );
        let replacement = format!(
            "invoke-static {{{session}, p1, p2, p3}}, {BRIDGE}->{hook}({SESSION}{BUILDER}{CALLBACK}"
        );
        patched = patched.replacen(&original, &replacement, 1);
    }
    Ok((patched.into(), 3))
}

#[cfg(test)]
mod tests {
    use super::*;

    const RECORDER: &str = r#".class public Lcom/ss/android/vesdk/r;
.field public LJJJJZ:LX/1VLx;
.method public final LJJLIIJ(ZFLjava/lang/String;)I
    .registers 10
    const-string v2, "te_record_start_record_ret"
    return v3
.end method
.method public final stop()I
    .registers 2
    invoke-virtual {v0}, Lcom/ss/android/ttve/nativePort/TERecorderInterface;->LJJJJ()I
    move-result v0
    return v0
.end method
"#;

    const COMPLETION: &str = r#".class public LY/ARunnableS42S0101000_42_I1;
.method public final run()V
    .registers 4
    const-string v1, "TERecorder@aadd.initializeNative"
    iget-object v1, v0, Lcom/ss/android/vesdk/r;->LJJLIIIJLLLLLLLZ:LX/1Ra4;
    return-void
.end method
"#;

    const ENCODER: &str = r#".class public LX/1VLy;
.method public static LJFF(Lcom/ss/android/vesdk/VEVideoEncodeSettings;)Lcom/ss/android/ttve/nativePort/TEBundle;
    .registers 7
    const-string v0, "OutputWidth"
    const-string v1, "BitrateMode"
    return-object v2
.end method
"#;

    fn patch_once(source: &str, expected: usize) -> String {
        let (patched, count) = patch_camera_session(source).unwrap();
        assert_eq!(count, expected);
        let (again, count) = patch_camera_session(&patched).unwrap();
        assert_eq!(count, 0);
        assert_eq!(again, patched);
        patched.into_owned()
    }

    #[test]
    fn direct_video_passes_segment_path_speed_and_result_before_native_stop() {
        let patched = patch_once(RECORDER, 2);
        assert!(patched.contains(
            r#"    iget-object v0, p0, Lcom/ss/android/vesdk/r;->LJJJJZ:LX/1VLx;
    iget-object v0, v0, LX/1VLx;->LIZ:Ljava/lang/String;
    invoke-static {v0, p2, v3}, Ldev/fotok/bridge/FoTokDirectVideo;->start(Ljava/lang/String;FI)V

    const-string v2, "te_record_start_record_ret""#
        ));
        assert!(patched.contains(
            r#"    invoke-static {}, Ldev/fotok/bridge/FoTokDirectVideo;->stop()V

    invoke-virtual {v0}, Lcom/ss/android/ttve/nativePort/TERecorderInterface;->LJJJJ()I
    move-result v0"#
        ));
    }

    #[test]
    fn direct_video_completes_before_the_stock_callback() {
        let patched = patch_once(COMPLETION, 1);
        assert!(patched.contains(
            r#"    iget-object v1, v0, Lcom/ss/android/vesdk/r;->LJJJJZ:LX/1VLx;
    iget-object v1, v1, LX/1VLx;->LIZ:Ljava/lang/String;
    iget v2, p0, LY/ARunnableS42S0101000_42_I1;->i1:I
    invoke-static {v1, v2}, Ldev/fotok/bridge/FoTokDirectVideo;->complete(Ljava/lang/String;I)V

    iget-object v1, v0, Lcom/ss/android/vesdk/r;->LJJLIIIJLLLLLLLZ:LX/1Ra4;"#
        ));
    }

    #[test]
    fn encoder_settings_are_committed_before_serialization() {
        let patched = patch_once(ENCODER, 1);
        assert!(patched.contains(r#"    .registers 7

    invoke-static/range {p0 .. p0}, Ldev/fotok/bridge/FoTokRecordingQuality;->commitEncoder(Ljava/lang/Object;)V
    const-string v0, "OutputWidth""#));
    }

    #[test]
    fn recording_hooks_ignore_other_classes_and_signatures() {
        for source in [
            RECORDER.replace("vesdk/r;", "vesdk/other;"),
            RECORDER.replace("LJJLIIJ(ZF", "LJJLIIJ(ZI"),
            COMPLETION.replace("ARunnableS42S0101000_42_I1", "OtherRunnable"),
            COMPLETION.replace("initializeNative", "other"),
            ENCODER.replace("LX/1VLy;", "LX/Other;"),
            ENCODER.replace("VEVideoEncodeSettings;", "VEAudioEncodeSettings;"),
            ENCODER.replace("TEBundle;", "OtherBundle;"),
        ] {
            let (patched, count) = patch_camera_session(&source).unwrap();
            assert_eq!(count, 0);
            assert_eq!(patched, source);
        }
    }

    const SOURCE: &str = r#".class public abstract LX/1VI5;
.super Ljava/lang/Object;
.method public LJIIL(Ljava/util/List;LX/1VIM;Landroid/os/Handler;)V
    .registers 11
    const-string v2, "TECameraModeBase"
    invoke-virtual {v0, v3}, Landroid/hardware/camera2/CameraDevice;->createCaptureSession(Landroid/hardware/camera2/params/SessionConfiguration;)V
    return-void
.end method
.method public final LJI(Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)LX/1VIv;
    .registers 9
    invoke-virtual {v1, v0, p2, p3}, Landroid/hardware/camera2/CameraCaptureSession;->capture(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I
.end method
.method public final LJJJJL(Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)LX/1VIv;
    .registers 9
    invoke-virtual {v0, v2, p2, p3}, Landroid/hardware/camera2/CameraCaptureSession;->setRepeatingRequest(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I
.end method
"#;

    #[test]
    fn camera_session_preserves_normal_factory_and_routes_both_requests_once() {
        let (patched, count) = patch_camera_session(SOURCE).unwrap();
        assert_eq!(count, 3);
        assert!(patched.contains("instance-of v0, p0, LX/1VI6;"));
        assert!(patched.contains("if-eqz p1, :fotok_regular_session"));
        assert!(patched.contains("->tryHighSpeed("));
        assert!(patched.contains("->createCaptureSession("));
        assert!(patched.contains(
            "invoke-static {v0, p1, p2, p3}, Ldev/fotok/bridge/FoTokNativeCamera;->repeat("
        ));
        assert!(patched.contains(
            "invoke-static {v1, p1, p2, p3}, Ldev/fotok/bridge/FoTokNativeCamera;->capture("
        ));
        assert_eq!(patch_camera_session(&patched).unwrap().1, 0);
    }

    #[test]
    fn camera_session_ignores_unrelated_classes_and_rejects_partial_hooks() {
        let other = SOURCE.replace("LX/1VI5;", "LX/Other;");
        assert_eq!(patch_camera_session(&other).unwrap().1, 0);
        assert!(patch_camera_session(&SOURCE.replace("setRepeatingRequest", "other")).is_err());
    }
}
