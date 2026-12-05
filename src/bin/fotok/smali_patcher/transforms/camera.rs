use crate::smali_patcher::transforms::TransformResult;
use anyhow::{Context, ensure};
use regex::Regex;

const SETTINGS_CLASS: &str = "Lcom/ss/android/vesdk/VECameraSettings;";
const CAMERA_TYPE: &str = "Lcom/ss/android/vesdk/VECameraSettings$CAMERA_TYPE;";

pub(in crate::smali_patcher) fn patch_fotok_camera_type(content: &str) -> TransformResult<'_> {
    if super::smali_class_descriptor(content) != Some(SETTINGS_CLASS) {
        return Ok((content.into(), 0));
    }
    let signature = format!(" getCameraType(){CAMERA_TYPE}");
    let header = content
        .lines()
        .find(|line| line.starts_with(".method ") && line.ends_with(&signature))
        .context("missing VECameraSettings.getCameraType")?;
    let (prefix, rest) = content.split_once(header).expect("matched camera getter");
    let (body, suffix) = rest
        .split_once(".end method")
        .context("unterminated camera getter")?;
    let hook = format!("Ldev/fotok/bridge/FoTokCamera60Fps;->select({CAMERA_TYPE}){CAMERA_TYPE}");
    if body.contains(&hook) {
        return Ok((content.into(), 0));
    }
    let returns = Regex::new(r"(?m)^(?P<indent>[ \t]*)return-object (?P<reg>[vp][0-9]+)[ \t]*$")?;
    let count = returns.find_iter(body).count();
    ensure!(count > 0, "camera getter has no object return");
    let patched = returns.replace_all(body, |capture: &regex::Captures<'_>| {
        let reg = &capture["reg"];
        let indent = &capture["indent"];
        format!("{indent}invoke-static/range {{{reg} .. {reg}}}, {hook}\n\n{indent}move-result-object {reg}\n\n{indent}return-object {reg}")
    });
    Ok((
        format!("{prefix}{header}{patched}.end method{suffix}").into(),
        count,
    ))
}

pub(in crate::smali_patcher) fn patch_fotok_recording_quality(
    content: &str,
) -> TransformResult<'_> {
    let (signature, anchor, hook, after) = match super::smali_class_descriptor(content) {
        Some("Lcom/ss/android/vesdk/VECameraCapture;") => (
            "(Lcom/ss/android/vesdk/VECameraSettings;)L",
            "new-instance ",
            "invoke-static/range {p1 .. p1}, Ldev/fotok/bridge/FoTokRecordingQuality;->capture(Ljava/lang/Object;)V",
            false,
        ),
        Some("Lcom/ss/android/vesdk/VERecorder;") => (
            "(Lcom/ss/android/vesdk/VECameraCapture;Lcom/ss/android/vesdk/VEVideoEncodeSettings;Lcom/ss/android/vesdk/VEAudioEncodeSettings;Lcom/ss/android/vesdk/VEPreviewSettings;Z)I",
            ".registers ",
            "invoke-static/range {p1 .. p4}, Ldev/fotok/bridge/FoTokRecordingQuality;->begin(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V",
            true,
        ),
        Some(class)
            if class.starts_with("Lcom/ss/android/vesdk/")
                && content.contains("\"_checkForceOutputSize: width=\"") =>
        {
            (
                "(Lcom/ss/android/vesdk/VEVideoEncodeSettings;)V",
                "return-void",
                "invoke-static/range {p0 .. p1}, Ldev/fotok/bridge/FoTokRecordingQuality;->update(Ljava/lang/Object;Ljava/lang/Object;)V",
                false,
            )
        }
        _ => return Ok((content.into(), 0)),
    };
    let mut candidates = content.match_indices(".method ").filter_map(|(start, _)| {
        let (_, body) = content[start..].split_once('\n')?;
        let end = body.find(".end method")?;
        let header = content[start..].lines().next()?;
        let method = &body[..end];
        (header.contains(signature)
            && !header.contains(" static ")
            && (anchor != "new-instance "
                || method.contains("-><init>(Landroid/content/Context;)V")))
        .then_some((content.len() - body.len(), method))
    });
    let (start, body) = candidates
        .next()
        .context("missing VESDK recording method")?;
    ensure!(
        candidates.next().is_none(),
        "ambiguous VESDK recording method {signature}"
    );
    if body.contains(hook) {
        return Ok((content.into(), 0));
    }
    let mut offset = start;
    let mut matches = Vec::new();
    for line in body.split_inclusive('\n') {
        if line.trim_start().starts_with(anchor) {
            matches.push(if after { offset + line.len() } else { offset });
        }
        offset += line.len();
    }
    ensure!(
        matches.len() == 1,
        "expected one {anchor} in recorder method {signature}"
    );
    let mut patched = content.to_owned();
    patched.insert_str(matches[0], &format!("    {hook}\n\n"));
    Ok((patched.into(), 1))
}
