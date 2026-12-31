use crate::smali_patcher::transforms::TransformResult;
use anyhow::{Context, ensure};
use regex::Regex;

const SETTINGS_CLASS: &str = "Lcom/ss/android/vesdk/VECameraSettings;";
const CAMERA_TYPE: &str = "Lcom/ss/android/vesdk/VECameraSettings$CAMERA_TYPE;";

/// Reuse the stock processor's edit-model lookup after it has finalized the encoder.
pub(in crate::smali_patcher) fn patch_story_quality(content: &str) -> TransformResult<'_> {
    const HOOK: &str =
        "Ldev/fotok/bridge/FoTokRecordingQuality;->story(Ljava/lang/Object;Ljava/lang/Object;)V";
    if !content.contains("\"UploadStageTemplateCompileConfigProcessor\"") || content.contains(HOOK)
    {
        return Ok((content.into(), 0));
    }
    let lookup = Regex::new(
        r"(?m)^    iget-object v0, p0, LX/[\w$]+;->\w+:LX/[\w$]+;\s+iget-object v0, v0, LX/[\w$]+;->\w+:Lcom/ss/android/ugc/aweme/shortvideo/edit/VideoPublishEditModel;",
    )?;
    let returns = Regex::new(r"(?m)^    return-object (v(?:[1-9]|1[0-5]))$")?;
    for (start, _) in content.match_indices(".method ") {
        let Some((method, _)) = content[start..].split_once(".end method") else {
            continue;
        };
        let header = method.lines().next().unwrap_or_default();
        if !header.ends_with(")Lcom/ss/android/vesdk/VEVideoEncodeSettings;")
            || header.contains(" static ")
            || !method.contains("VEVideoEncodeConfigParams;->getPublishFps()I")
        {
            continue;
        }
        let Some(model) = lookup.find(method) else {
            continue;
        };
        let Some(result) = returns.captures(method) else {
            continue;
        };
        let mut patched = content.to_owned();
        patched.insert_str(
            start + result.get(0).expect("matched return").start(),
            &format!(
                "{}\n\n    invoke-static {{v0, {}}}, {HOOK}\n\n",
                model.as_str(),
                &result[1]
            ),
        );
        return Ok((patched.into(), 1));
    }
    Ok((content.into(), 0))
}

#[test]
fn story_quality_applies_after_export_configuration_once() {
    let source = r#".class public abstract LX/0wsJ;
.method public final LIZ(LX/0wtV;)Lcom/ss/android/vesdk/VEVideoEncodeSettings;
    .registers 12
    invoke-virtual {v5}, Lcom/ss/android/ugc/aweme/creative/compileconfig/VEVideoEncodeConfigParams;->getPublishFps()I
    move-result v0
    iget-object v0, p0, LX/0wsJ;->LIZ:LX/0wqU;
    iget-object v0, v0, LX/0wqQ;->LIZ:Lcom/ss/android/ugc/aweme/shortvideo/edit/VideoPublishEditModel;
    const-string v0, "UploadStageTemplateCompileConfigProcessor"
    :ready
    return-object v3
.end method
"#;
    let (patched, count) = patch_story_quality(source).unwrap();
    assert_eq!(count, 1);
    assert!(patched.contains(":ready\n    iget-object v0, p0,"));
    assert!(
        patched
            .contains("invoke-static {v0, v3}, Ldev/fotok/bridge/FoTokRecordingQuality;->story(")
    );
    assert_eq!(patch_story_quality(&patched).unwrap().1, 0);
    assert_eq!(
        patch_story_quality(&source.replace("getPublishFps", "other"))
            .unwrap()
            .1,
        0
    );
}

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
    if super::smali_class_descriptor(content) == Some("Lcom/ss/android/vesdk/VECameraCapture;")
        && content.contains("\"ve_enable_camera2_deferred_surface\"")
    {
        return patch_camera_settings(content);
    }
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

fn patch_camera_settings(content: &str) -> TransformResult<'_> {
    const HOOK: &str = "invoke-static/range {p2 .. p2}, Ldev/fotok/bridge/FoTokRecordingQuality;->capture(Ljava/lang/Object;)V";
    if content.contains(HOOK) {
        return Ok((content.into(), 0));
    }
    let anchor = content
        .find("\"ve_enable_camera2_deferred_surface\"")
        .unwrap();
    let start = content[..anchor]
        .rfind(".method ")
        .context("missing camera settings method")?;
    let header = content[start..].lines().next().unwrap_or_default();
    if !header.ends_with(";Lcom/ss/android/vesdk/VECameraSettings;)V") {
        return Ok((content.into(), 0));
    }
    let offset = content[start..]
        .split_inclusive('\n')
        .take(2)
        .map(str::len)
        .sum::<usize>();
    let deferred = Regex::new(r"(?m)^    iput-boolean (v\d+), p1, LX/\w+;->\w+:Z$")?;
    let found = deferred
        .captures(&content[anchor..])
        .context("missing deferred surface assignment")?;
    let reg = &found[1];
    let mut patched = content.to_owned();
    patched.insert_str(anchor + found.get(0).unwrap().start(), &format!(
        "    invoke-static {{{reg}}}, Ldev/fotok/bridge/FoTokNativeCamera;->deferred(Z)Z\n\n    move-result {reg}\n\n"
    ));
    patched.insert_str(start + offset, &format!("\n    {HOOK}\n"));
    Ok((patched.into(), 1))
}
