use crate::smali_patcher::transforms::TransformResult;
use regex::{Captures, Regex};

pub(in crate::smali_patcher) fn patch_fotok_comment_image_crop_url(
    content: &str,
) -> TransformResult<'_> {
    if !content.contains("CommentImageStruct")
        || !content.contains("getCropUrl")
        || !content.contains("->cropUrl:Lcom/ss/android/ugc/aweme/base/model/UrlModel;")
    {
        return Ok((content.into(), 0));
    }

    let method_pattern = Regex::new(
        r#"(?ms)^(?P<header>\.method[^\n]* getCropUrl\(\)Lcom/ss/android/ugc/aweme/base/model/UrlModel;).*?^\.end method"#,
    )?;
    let mut replacements = 0usize;
    let patched = method_pattern
        .replace_all(content, |captures: &Captures<'_>| {
            let method = captures.get(0).expect("comment image getter").as_str();
            if !method.contains(".registers") && !method.contains(".locals") {
                return method.to_string();
            }
            if method.contains(
                "Lcom/ss/android/ugc/aweme/comment/model/CommentImageStruct;->originUrl:Lcom/ss/android/ugc/aweme/base/model/UrlModel;",
            ) || !method.contains(
                "Lcom/ss/android/ugc/aweme/comment/model/CommentImageStruct;->cropUrl:Lcom/ss/android/ugc/aweme/base/model/UrlModel;",
            ) {
                return method.to_string();
            }

            replacements += 1;
            let header = captures.name("header").expect("method header").as_str();
            format!(
                "{header}\n    .locals 1\n\n    iget-object v0, p0, Lcom/ss/android/ugc/aweme/comment/model/CommentImageStruct;->originUrl:Lcom/ss/android/ugc/aweme/base/model/UrlModel;\n\n    if-eqz v0, :cond_fotok_comment_crop_url\n\n    return-object v0\n\n    :cond_fotok_comment_crop_url\n    iget-object v0, p0, Lcom/ss/android/ugc/aweme/comment/model/CommentImageStruct;->cropUrl:Lcom/ss/android/ugc/aweme/base/model/UrlModel;\n\n    return-object v0\n.end method"
            )
        })
        .to_string();

    if replacements == 0 {
        return Ok((content.into(), 0));
    }

    Ok((patched.into(), replacements))
}

pub(in crate::smali_patcher) fn patch_fotok_comment_image_text_bitmap_overlay(
    content: &str,
) -> TransformResult<'_> {
    const MARKER: &str = "# fotok_skip_comment_text_bitmap";
    if content.contains(MARKER) {
        return Ok((content.into(), 0));
    }
    if crate::class_profile::tiktok_version() == "48.4.2"
        && content.starts_with(".class public final LX/19pX;")
    {
        let cleanup = "    invoke-static {v5}, LX/19pX;->LIZIZ(LX/19ln;)V";
        let commit = "    :cond_2cb\n    invoke-virtual {v5}, LX/19ln;->LJLJL()Lwu7/a;";
        let body = content
            .split_once(".method public final LIZ(LX/19ln;)V")
            .and_then(|(_, tail)| tail.split_once(".end method"))
            .map(|(body, _)| body)
            .unwrap_or_default();
        let overlay = body
            .split_once(cleanup)
            .and_then(|(_, tail)| tail.split_once(commit))
            .map(|(block, _)| block)
            .unwrap_or_default();
        anyhow::ensure!(
            overlay.contains("\"COMMENT_IMAGE_EDIT_FLATTEN\"")
                && overlay.contains("\"TEXT_BITMAP\"")
                && content.matches(cleanup).count() == 1,
            "unexpected 48.4.2 comment image overlay"
        );
        let replacement = format!("{cleanup}\n\n    {MARKER}\n    goto/16 :cond_2cb");
        return Ok((content.replacen(cleanup, &replacement, 1).into(), 1));
    }
    if !content.contains("CommentImageEditCompile@17c0.run$2$1")
        || !content.contains("COMMENT_IMAGE_EDIT_FLATTEN")
        || !content.contains("TEXT_BITMAP")
    {
        return Ok((content.into(), 0));
    }

    if content.contains("LX/19pX;->LIZ(LX/19ln;)V") {
        let cleanup_pattern = Regex::new(
            r#"(?m)^(?P<indent>\s*)invoke-static \{(?P<editor>[vp]\d+)\}, LX/19pX;->LIZ\(LX/19ln;\)V"#,
        )?;
        let Some(cleanup_captures) = cleanup_pattern.captures(content) else {
            return Ok((content.into(), 0));
        };
        let cleanup_match = cleanup_captures
            .get(0)
            .expect("comment text bitmap cleanup call");
        let editor_register = cleanup_captures
            .name("editor")
            .expect("comment image editor register")
            .as_str();
        let indent = cleanup_captures
            .name("indent")
            .expect("comment image cleanup indent")
            .as_str();

        let commit_pattern = Regex::new(&format!(
            r#"(?m)^\s*(?P<label>:[A-Za-z0-9_]+)\s*\n\s*invoke-virtual \{{{}\}}, LX/19ln;->LIZLLL\(\)LX/0TWr;"#,
            regex::escape(editor_register)
        ))?;
        let search_from = cleanup_match.end();
        let Some(commit_captures) = commit_pattern.captures(&content[search_from..]) else {
            return Ok((content.into(), 0));
        };
        let commit_label = commit_captures
            .name("label")
            .expect("comment image compile commit label")
            .as_str();

        let mut patched = content.to_string();
        let insert_at = cleanup_match.end();
        patched.insert_str(
            insert_at,
            &format!("\n\n{indent}goto/16 {commit_label}\n\n{indent}{MARKER}"),
        );

        return Ok((patched.into(), 1));
    }

    const TEXT_BITMAP_NEEDLE: &str = concat!(
        "    const-string v1, \"COMMENT_IMAGE_EDIT_FLATTEN\"\n",
        "\n",
        "    const-string v0, \"TEXT_BITMAP\"\n",
        "\n",
        "    invoke-virtual {v9, v1, v0}, Lcom/bytedance/ies/nle/editor_jni/NLENode;->setExtra(Ljava/lang/String;Ljava/lang/String;)V\n",
    );
    let Some(needle_start) = content.find(TEXT_BITMAP_NEEDLE) else {
        return Ok((content.into(), 0));
    };

    let commit_pattern = Regex::new(
        r#"(?m)^\s*(?P<label>:cond_\w+)\s*\n\s*invoke-virtual \{v2\}, LX/19ln;->LIZLLL\(\)LX/0DSc;"#,
    )?;
    let search_from = needle_start;
    let Some(commit_captures) = commit_pattern.captures(&content[search_from..]) else {
        return Ok((content.into(), 0));
    };
    let commit_label = commit_captures
        .name("label")
        .expect("comment image NLE commit label")
        .as_str();

    let line_start = content[..needle_start]
        .rfind('\n')
        .map(|index| index + 1)
        .unwrap_or(0);
    let indent = &content[line_start..needle_start];

    let mut patched = content.to_string();
    patched.insert_str(
        needle_start,
        &format!("{indent}goto/16 {commit_label}\n\n{indent}{MARKER}\n\n"),
    );

    Ok((patched.into(), 1))
}

pub(in crate::smali_patcher) fn patch_fotok_comment_photo_saver_watermark(
    content: &str,
) -> TransformResult<'_> {
    const MARKER: &str = "# fotok_skip_comment_photo_saver_watermark";
    if content.contains(MARKER) {
        return Ok((content.into(), 0));
    }
    if !content.contains(".method public final LIZ(Landroid/graphics/Bitmap;)V")
        || !content.contains("\"[tiktok_logo]\"")
    {
        return Ok((content.into(), 0));
    }

    let draw_pattern = Regex::new(
        r#"(?m)^(?P<indent>\s*)invoke-virtual \{(?P<canvas>[vp]\d+), [vp]\d+, [vp]\d+, [vp]\d+, [vp]\d+\}, Landroid/graphics/Canvas;->drawBitmap\(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;\)V"#,
    )?;
    let mut target = None;
    for captures in draw_pattern.captures_iter(content) {
        let draw_call = captures.get(0).expect("comment photo saver draw call");
        let indent = captures
            .name("indent")
            .expect("comment photo saver draw indent")
            .as_str();
        let canvas_register = captures
            .name("canvas")
            .expect("comment photo saver canvas register")
            .as_str();
        let before_start = draw_call.start().saturating_sub(320);
        let before = &content[before_start..draw_call.start()];
        let after_end = (draw_call.end() + 160).min(content.len());
        let after = &content[draw_call.end()..after_end];
        let restore_call =
            format!("invoke-virtual {{{canvas_register}}}, Landroid/graphics/Canvas;->restore()V");

        if !before.contains("Landroid/graphics/Canvas;->translate(FF)V")
            || !after.contains(&restore_call)
        {
            continue;
        }
        if target.is_some() {
            return Ok((content.into(), 0));
        }
        target = Some((draw_call.start(), draw_call.end(), indent.to_string()));
    }

    let Some((start, end, indent)) = target else {
        return Ok((content.into(), 0));
    };

    let mut patched = content.to_string();
    patched.replace_range(start..end, &format!("{indent}{MARKER}\n{indent}nop"));
    Ok((patched.into(), 1))
}
