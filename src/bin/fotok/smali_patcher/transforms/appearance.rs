use crate::smali_patcher::transforms::TransformResult;
use regex::Regex;

use crate::class_profile::classes;

pub(in crate::smali_patcher) fn remove_obsolete_stats_hooks(content: &str) -> TransformResult<'_> {
    if !content.contains("Ldev/fotok/bridge/FoTokStats;") {
        return Ok((content.into(), 0));
    }

    let lines: Vec<&str> = content.lines().collect();
    let mut kept = Vec::with_capacity(lines.len());
    let mut index = 0;
    let mut replacements = 0;

    while index < lines.len() {
        let line = lines[index];
        if let Some(register) = const_string_register(line)
            && let Some(next_line) = lines.get(index + 1)
            && is_stats_track_call(next_line, register)
        {
            replacements += 1;
            index += 2;
            continue;
        }

        if line.contains("Ldev/fotok/bridge/FoTokStats;->") {
            replacements += 1;
            index += 1;
            continue;
        }

        kept.push(line);
        index += 1;
    }

    let mut patched = kept.join("\n");
    if content.ends_with('\n') {
        patched.push('\n');
    }

    Ok((patched.into(), replacements))
}

pub(in crate::smali_patcher) fn smali_class_descriptor(content: &str) -> Option<&str> {
    content.lines().find_map(|line| {
        let trimmed = line.trim();
        if !trimmed.starts_with(".class ") {
            return None;
        }
        trimmed.split_whitespace().last()
    })
}

pub(in crate::smali_patcher) fn const_string_register(line: &str) -> Option<&str> {
    let trimmed = line.trim();
    let rest = trimmed.strip_prefix("const-string ")?;
    let (register, _) = rest.split_once(',')?;
    Some(register.trim())
}

pub(in crate::smali_patcher) fn is_stats_track_call(line: &str, register: &str) -> bool {
    let trimmed = line.trim();
    trimmed.starts_with("invoke-static")
        && trimmed.contains("Ldev/fotok/bridge/FoTokStats;->track(Ljava/lang/String;)V")
        && trimmed.contains(&format!("{{{register}}}"))
}

pub(in crate::smali_patcher) fn patch_fotok_like_state_drawables(
    content: &str,
) -> TransformResult<'_> {
    let owner = classes().like_drawable.as_str();
    if smali_class_descriptor(content) != Some(owner) {
        return Ok((content.into(), 0));
    }
    let selector = patch_like_selector(content)?;
    super::chain_patch(selector, |text| {
        // The alternate tap animation asks for the filled drawable directly,
        // before fetching the unselected outline and starting its animator.
        let call = format!(
            "    invoke-static {{v0, p2}}, {owner}->LJII(Landroid/content/Context;Lcom/ss/android/ugc/aweme/feed/model/Aweme;)Landroid/graphics/drawable/Drawable;"
        );
        let pattern = Regex::new(&format!(
            r"(?m){}\n\s*move-result-object v1\n\s*(invoke-virtual \{{p0\}}, Landroid/view/View;->getContext\(\)Landroid/content/Context;)",
            regex::escape(&call)
        ))?;
        let count = pattern.find_iter(text).count();
        let replacement = format!(
            "{call}\n    move-result-object v1\n    invoke-static {{v0, v1}}, Ldev/fotok/bridge/FoTokAccentView;->applyLikeDrawablePairAfterStock(Landroid/content/Context;Landroid/graphics/drawable/Drawable;)V\n    $1"
        );
        Ok((pattern.replace_all(text, replacement), count))
    })
}

fn patch_like_selector(content: &str) -> TransformResult<'_> {
    // Read the checked state from the selector itself. The order of the stock
    // filter calls does not identify which drawable represents a like.
    let checked = Regex::new(concat!(
        r"(?m)^(    const (?P<state>v\d+), 0x10100a1\n\s*",
        r"aput (?P<assigned>v\d+), (?P<array>v\d+), v\d+\n\s*)",
        r"(?P<add>invoke-virtual \{v\d+, (?P<used>v\d+), (?P<icon>v\d+)\}, ",
        r"Landroid/graphics/drawable/StateListDrawable;->addState\(\[ILandroid/graphics/drawable/Drawable;\)V)$"
    ))?;
    let Some(c) = checked.captures(content) else {
        return Ok((content.into(), 0));
    };
    if c["state"] != c["assigned"] || c["array"] != c["used"] {
        return Ok((content.into(), 0));
    }
    let at = c.name("add").expect("state insertion point").start();
    let mut patched = content.to_owned();
    patched.insert_str(at, &format!(
        "invoke-static {{p0, {}}}, Ldev/fotok/bridge/FoTokAccentView;->applyLikeDrawablePairAfterStock(Landroid/content/Context;Landroid/graphics/drawable/Drawable;)V\n\n    ",
        &c["icon"]
    ));
    Ok((patched.into(), 1))
}

pub(in crate::smali_patcher) fn patch_fotok_comment_like_widget(
    content: &str,
) -> TransformResult<'_> {
    let Some(class_descriptor) = smali_class_descriptor(content) else {
        return Ok((content.into(), 0));
    };
    let (selected_icon_field, likes_text_field, anchor_kind, bridge_method) = match class_descriptor
    {
        host if crate::class_profile::tiktok_version() == "48.4.2"
            && host == classes().photo_comment_like =>
        {
            (
                "LL",
                "LLJJJJ",
                CommentLikeAnchor::BeforeEventGate,
                "applyPhotoCommentLikeChild",
            )
        }
        host if crate::class_profile::tiktok_version() == "48.0.4"
            && (host == classes().photo_comment_like
                || Some(host) == classes().photo_comment_like_v2.as_deref()) =>
        {
            (
                "LL",
                "LLJJIJIIJIL",
                CommentLikeAnchor::BeforeEventGate,
                if host == classes().photo_comment_like {
                    "applyPhotoCommentLikeChild"
                } else {
                    "applyPhotoCommentLikeChildV2"
                },
            )
        }
        host if host == classes().comment_like
            && crate::class_profile::tiktok_version() == "48.4.2" =>
        {
            (
                "LLJLLL",
                "LLJZIJLIL",
                CommentLikeAnchor::BeforeEventGate,
                "applyMainCommentLikeChild",
            )
        }
        host if host == classes().compact_comment_like
            && crate::class_profile::tiktok_version() == "48.4.2" =>
        {
            (
                "LLJJL",
                "LLJL",
                CommentLikeAnchor::BeforeReturn,
                "applyCompactCommentLikeChild",
            )
        }
        host if host == classes().comment_like => (
            "LLJLILLLLZIIL",
            "LLJLLL",
            CommentLikeAnchor::BeforeEventGate,
            "applyMainCommentLikeChild",
        ),
        host if host == classes().photo_comment_like => (
            "LLLII",
            "LLLIIIIL",
            CommentLikeAnchor::BeforeEventGate,
            "applyPhotoCommentLikeChild",
        ),
        host if Some(host) == classes().photo_comment_like_v2.as_deref() => (
            "LLLII",
            "LLLIIIIL",
            CommentLikeAnchor::BeforeEventGate,
            "applyPhotoCommentLikeChildV2",
        ),
        host if host == classes().compact_comment_like => (
            "LLJJJ",
            "LLJJJJJIL",
            CommentLikeAnchor::BeforeReturn,
            "applyCompactCommentLikeChild",
        ),
        _ => return Ok((content.into(), 0)),
    };
    if content.contains(&format!("FoTokAccentView;->{bridge_method}(")) {
        return Ok((content.into(), 0));
    }
    let icon_declaration =
        format!(".field public {selected_icon_field}:Lcom/bytedance/tux/icon/TuxIconView;");
    let text_declaration =
        format!(".field public {likes_text_field}:Lcom/bytedance/tux/input/TuxTextView;");
    if !content.contains(&icon_declaration) || !content.contains(&text_declaration) {
        return Ok((content.into(), 0));
    }

    let method_pattern = Regex::new(
        r#"(?s)\.method [^\n]*\(Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/Integer;ZZ\)V\n.*?\.end method"#,
    )?;
    let Some(method_match) = method_pattern.find(content) else {
        return Ok((content.into(), 0));
    };
    let method = &content[method_match.start()..method_match.end()];

    let registers_pattern = Regex::new(r"(?m)^(?P<indent>\s*)\.registers (?P<count>\d+)$")?;
    let Some(registers_match) = registers_pattern.captures(method) else {
        return Ok((content.into(), 0));
    };
    let register_count = registers_match
        .name("count")
        .expect("register count")
        .as_str()
        .parse::<usize>()?;
    const PARAMETER_WORDS: usize = 6;
    if register_count < PARAMETER_WORDS {
        return Ok((content.into(), 0));
    }
    let scratch_register = format!("v{}", register_count - PARAMETER_WORDS);
    let registers_line = registers_match
        .get(0)
        .expect("registers directive")
        .as_str();
    let registers_indent = registers_match
        .name("indent")
        .expect("registers indent")
        .as_str();
    let mut patched_method = method.replacen(
        registers_line,
        &format!("{registers_indent}.registers {}", register_count + 1),
        1,
    );

    let hook = |indent: &str| {
        format!(
            "{indent}iget-object {scratch_register}, p0, {class_descriptor}->{selected_icon_field}:Lcom/bytedance/tux/icon/TuxIconView;\n\n\
             {indent}invoke-static {{{scratch_register}, p1}}, Ldev/fotok/bridge/FoTokAccentView;->{bridge_method}(Ljava/lang/Object;Ljava/lang/Boolean;)V\n\n\
             {indent}iget-object {scratch_register}, p0, {class_descriptor}->{likes_text_field}:Lcom/bytedance/tux/input/TuxTextView;\n\n\
             {indent}invoke-static {{{scratch_register}, p1}}, Ldev/fotok/bridge/FoTokAccentView;->{bridge_method}(Ljava/lang/Object;Ljava/lang/Boolean;)V"
        )
    };
    patched_method = match anchor_kind {
        CommentLikeAnchor::BeforeEventGate => {
            let event_gate_pattern = Regex::new(r"(?m)^(?P<indent>\s*)if-eqz p5, :[A-Za-z0-9_]+$")?;
            let event_gates: Vec<_> = event_gate_pattern.captures_iter(&patched_method).collect();
            if event_gates.len() != 1 {
                return Ok((content.into(), 0));
            }
            let event_gate = event_gates[0].get(0).expect("comment event gate").as_str();
            let indent = event_gates[0]
                .name("indent")
                .expect("comment event gate indent")
                .as_str();
            patched_method.replacen(
                event_gate,
                &format!("{}\n\n{}", hook(indent), event_gate),
                1,
            )
        }
        CommentLikeAnchor::BeforeReturn => {
            let return_pattern =
                Regex::new(r"(?m)^(?P<label>\s*:[A-Za-z0-9_]+)\n(?P<indent>\s*)return-void$")?;
            let returns: Vec<_> = return_pattern.captures_iter(&patched_method).collect();
            if returns.len() != 1 {
                return Ok((content.into(), 0));
            }
            let return_block = returns[0].get(0).expect("comment return block").as_str();
            let label = returns[0]
                .name("label")
                .expect("comment return label")
                .as_str();
            let indent = returns[0]
                .name("indent")
                .expect("comment return indent")
                .as_str();
            patched_method.replacen(
                return_block,
                &format!("{label}\n{}\n\n{indent}return-void", hook(indent)),
                1,
            )
        }
    };

    let mut patched = String::with_capacity(content.len() + 130);
    patched.push_str(&content[..method_match.start()]);
    patched.push_str(&patched_method);
    patched.push_str(&content[method_match.end()..]);

    Ok((patched.into(), 1))
}

#[derive(Clone, Copy)]
pub(in crate::smali_patcher) enum CommentLikeAnchor {
    BeforeEventGate,
    BeforeReturn,
}

pub(in crate::smali_patcher) fn patch_missing_block_user_toast_strings(
    content: &str,
) -> TransformResult<'_> {
    if !content.contains(
        ".class public final Lcom/ss/android/ugc/aweme/im/sdk/common/controller/block/BlockUserController;",
    ) || content.contains("FoTok block user fallback toast")
    {
        return Ok((content.into(), 0));
    }

    let method = if crate::class_profile::tiktok_version() == "48.4.2" {
        "LJIILIIL"
    } else {
        "LJIIL"
    };
    let method_pattern = Regex::new(&format!(
        r"(?s)\.method public final {method}\(ILandroid/app/Activity;\)V\s+\.registers\s+\d+.*?\.end method",
    ))?;
    if !method_pattern.is_match(content) {
        return Ok((content.into(), 0));
    }

    let replacement = r#".method public final LJIIL(ILandroid/app/Activity;)V
    .registers 4

    # FoTok block user fallback toast: TikTok stripped string resources here.
    if-eqz p2, :done

    const/4 v0, -0x1

    if-ne p1, v0, :failed

    const-string v1, "Done"

    goto :show

    :failed
    const-string v1, "Action failed"

    :show
    const/4 v0, 0x0

    invoke-static {p2, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :done
    return-void
.end method"#;

    let replacement = replacement.replacen(" LJIIL(", &format!(" {method}("), 1);
    let patched = method_pattern
        .replace(content, replacement.as_str())
        .into_owned();
    Ok((patched.into(), 1))
}

/// Removes the "@author:" attribution TikTok adds when copying a comment.
pub(in crate::smali_patcher) fn patch_fotok_comment_clipboard_attribution(
    content: &str,
) -> TransformResult<'_> {
    let initial = patch_comment_clip_data_prefix(content)?;
    super::chain_patch(initial, patch_clipboard_helper_attribution)
}

/// TikTok 47.1.3 copies a comment through a dedicated ClipData builder that
/// receives the "@author: " prefix and the comment text separately, so the
/// prefix can be dropped exactly instead of being parsed out of the text.
fn patch_comment_clip_data_prefix(content: &str) -> TransformResult<'_> {
    const COPY_LABEL: &str = "\"copy_label\"";

    if !content.contains(COPY_LABEL) || content.contains("FoTokClipboard;->dropCommentAttribution")
    {
        return Ok((content.into(), 0));
    }

    let method_pattern = Regex::new(concat!(
        r"(?s)\.method [^\n]*\bstatic\b[^\n]*\(",
        r"Ljava/lang/String;Ljava/lang/String;Ljava/util/List;\)",
        r"Landroid/content/ClipData;\n.*?\.end method"
    ))?;
    let Some(method_match) = method_pattern
        .find_iter(content)
        .find(|candidate| candidate.as_str().contains(COPY_LABEL))
    else {
        return Ok((content.into(), 0));
    };

    inject_after_register_declaration(
        content,
        method_match,
        &[
            "invoke-static {p0}, Ldev/fotok/bridge/FoTokClipboard;->dropCommentAttribution(Ljava/lang/String;)Ljava/lang/String;",
            "move-result-object p0",
        ],
    )
}

/// Older TikTok releases pass the whole "@author: text" string to a shared
/// clipboard helper, so the attribution is stripped from the text itself.
fn patch_clipboard_helper_attribution(content: &str) -> TransformResult<'_> {
    const NEW_PLAIN_TEXT_CALL: &str = concat!(
        "Landroid/content/ClipData;->newPlainText(",
        "Ljava/lang/CharSequence;Ljava/lang/CharSequence;)",
        "Landroid/content/ClipData;"
    );

    if !content.contains(NEW_PLAIN_TEXT_CALL)
        || content.contains("FoTokClipboard;->stripCommentAttribution")
    {
        return Ok((content.into(), 0));
    }

    let method_pattern = Regex::new(concat!(
        r"(?s)\.method [^\n]*\bstatic\b[^\n]*\(",
        r"Ljava/lang/String;Ljava/lang/String;",
        r"Landroid/content/Context;Lcom/bytedance/bpea/basics/Cert;\)V\n",
        r".*?\.end method"
    ))?;
    let Some(method_match) = method_pattern
        .find_iter(content)
        .find(|candidate| candidate.as_str().contains(NEW_PLAIN_TEXT_CALL))
    else {
        return Ok((content.into(), 0));
    };

    inject_after_register_declaration(
        content,
        method_match,
        &[
            "invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokClipboard;->stripCommentAttribution(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;",
            "move-result-object p1",
        ],
    )
}

fn inject_after_register_declaration<'a>(
    content: &'a str,
    method_match: regex::Match<'_>,
    hook_lines: &[&str],
) -> TransformResult<'a> {
    let method = method_match.as_str();
    let register_pattern =
        Regex::new(r"(?m)^(?P<indent>[ \t]*)\.(?:registers|locals)\s+\d+[ \t]*$")?;
    let Some(registers) = register_pattern.captures(method) else {
        return Ok((content.into(), 0));
    };
    let registers_match = registers.get(0).expect("register declaration capture");
    let indent = registers
        .name("indent")
        .expect("register indentation capture")
        .as_str();
    let hook = hook_lines
        .iter()
        .map(|line| format!("\n\n{indent}{line}"))
        .collect::<String>();

    let mut patched = String::with_capacity(content.len() + hook.len());
    patched.push_str(&content[..method_match.start()]);
    patched.push_str(&method[..registers_match.end()]);
    patched.push_str(&hook);
    patched.push_str(&method[registers_match.end()..]);
    patched.push_str(&content[method_match.end()..]);

    Ok((patched.into(), 1))
}

pub(in crate::smali_patcher) fn patch_fotok_like_lottie_animation(
    content: &str,
) -> TransformResult<'_> {
    if content.contains("\"#FF4B80\"") {
        return patch_repost_gradient(content);
    }
    let host = smali_class_descriptor(content);
    if let Some(host @ ("LX/04PO;" | "LX/05zn;" | "LX/06Mz;")) = host {
        return patch_double_tap_like_animation(content, host);
    }
    if host != Some(classes().like_drawable.as_str()) || content.contains("->beginLikeFrame(") {
        return Ok((content.into(), 0));
    }
    let lottie = if crate::class_profile::tiktok_version() == "48.0.4" {
        "LX/00QK;"
    } else {
        "LX/00R6;"
    };
    let signature = ".method public onDraw(Landroid/graphics/Canvas;)V\n";
    let Some((start, end)) = content.split_once(signature) else {
        return Ok((content.into(), 0));
    };
    let Some((method, tail)) = end.split_once(".end method") else {
        return Ok((content.into(), 0));
    };
    if !method.contains(".registers 3")
        || !method.contains(":try_start_0")
        || !method.contains("throw v0")
        || !method.contains("->onDraw(Landroid/graphics/Canvas;)V")
    {
        return Ok((content.into(), 0));
    }
    // Both loading and reusing a Lottie composition reach the same draw path.
    let method = method
        .replacen(".registers 3", ".registers 4", 1)
        .replacen(
            ":try_start_0",
            &format!(
                "const/4 v1, -0x1\n    invoke-virtual {{p0}}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;\n    move-result-object v0\n    instance-of v0, v0, {lottie}\n    if-eqz v0, :try_start_0\n    invoke-static {{p0, p1}}, Ldev/fotok/bridge/FoTokAccentView;->beginLikeFrame(Landroid/widget/ImageView;Landroid/graphics/Canvas;)I\n    move-result v1\n    :try_start_0"
            ),
            1,
        );
    let finish = "invoke-static {p1, v1}, Ldev/fotok/bridge/FoTokAccentView;->endLikeFrame(Landroid/graphics/Canvas;I)V";
    let method = method
        .replacen("throw v0", &format!("{finish}\n    throw v0"), 1)
        .replacen("return-void", &format!("{finish}\n    return-void"), 1);
    let patched = format!("{start}{signature}{method}.end method{tail}");
    let legacy_setter = Regex::new(
        r"(?m)^\.method public setImageDrawable\(Landroid/graphics/drawable/Drawable;\)V\n(?:[^\n]*\n)*?    invoke-static \{p0, v0\}, Ldev/fotok/bridge/FoTokAccentView;->applyCurrentLikeLottie\(Landroid/widget/ImageView;Z\)V\n\s*return-void\n\.end method\n",
    )?;
    Ok((legacy_setter.replace(&patched, "").into_owned().into(), 1))
}

fn patch_repost_gradient(content: &str) -> TransformResult<'_> {
    const HOOK: &str =
        "Ldev/fotok/bridge/FoTokAccentView;->repostGradient(Landroid/view/View;[I)[I";
    const GRADIENT: &str =
        "Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V";
    // The long-press fill and its fading edge use separate shaders. Only replace
    // the first shader's local color array, so a recycled view keeps its original.
    if !content.contains(".super Landroid/view/View;")
        || !content.contains("\"#FE2C55\"")
        || !content.contains("\"#FF3353\"")
        || !content.contains("->setDstIn(Landroid/graphics/Paint;)V")
    {
        return Ok((content.into(), 0));
    }
    let Some((_, body)) =
        content.split_once(".method public final onDraw(Landroid/graphics/Canvas;)V")
    else {
        return Ok((content.into(), 0));
    };
    let Some((draw, _)) = body.split_once(".end method") else {
        return Ok((content.into(), 0));
    };
    if draw.matches(GRADIENT).count() != 2 || draw.contains(HOOK) {
        return Ok((content.into(), 0));
    }
    let (fill, _) = draw.split_once(GRADIENT).expect("first gradient");
    let colors = Regex::new(r"(?m)^    iget-object v12, v1, LX/\w+;->\w+:\[I$")?;
    let Some(read) = colors.find(fill) else {
        return Ok((content.into(), 0));
    };
    if !fill[..read.start()].contains("move-object/from16 v1, p0")
        || !fill.ends_with("invoke-direct/range {v7 .. v14}, ")
    {
        return Ok((content.into(), 0));
    }
    let mut patched = content.to_owned();
    patched.insert_str(
        content.len() - body.len() + read.end(),
        &format!("\n\n    invoke-static {{v1, v12}}, {HOOK}\n\n    move-result-object v12"),
    );
    Ok((patched.into(), 1))
}

fn patch_double_tap_like_animation<'a>(content: &'a str, host: &str) -> TransformResult<'a> {
    let signature = ".method public final LIZJ(FFLcom/ss/android/ugc/aweme/feed/model/Aweme;)V\n";
    let Some((start, end)) = content.split_once(signature) else {
        return Ok((content.into(), 0));
    };
    let Some((method, tail)) = end.split_once(".end method") else {
        return Ok((content.into(), 0));
    };
    if method.contains("->doubleTapLikeColor(") {
        return Ok((content.into(), 0));
    }
    let tint = Regex::new(
        r"(?m)^(    invoke-virtual \{(v\d+), (v\d+)\}, Lcom/bytedance/tux/icon/TuxIconView;->setTintColor\(I\)V)$",
    )?;
    let field = if host == "LX/06Mz;" {
        "LLJLLL"
    } else {
        "LLJLIL"
    };
    let cached = Regex::new(&format!(
        r"(?m)^    sget-object (v\d+), {}->{field}:Landroid/graphics/drawable/Drawable;\n\s*(?:invoke-virtual \{{(v\d+), (v\d+)\}}, Landroid/widget/ImageView;->setImageDrawable\(Landroid/graphics/drawable/Drawable;\)V|invoke-static \{{(v\d+), (v\d+)\}}, Ldev/fotok/bridge/FoTokIconPackAsset;->setImageDrawable\(Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;\)V)$",
        regex::escape(host),
    ))?;
    let Some(stock) = cached.captures(method) else {
        return Ok((content.into(), 0));
    };
    let tint_count = tint.find_iter(method).count();
    let (view, drawable) = if let Some(view) = stock.get(2) {
        (view.as_str(), &stock[3])
    } else {
        (&stock[4], &stock[5])
    };
    if &stock[1] != drawable || tint_count == 0 {
        return Ok((content.into(), 0));
    }
    let stock = format!(
        "{}\n    invoke-static {{{view}}}, Ldev/fotok/bridge/FoTokAccentView;->applyDoubleTapLikeDrawable(Landroid/widget/ImageView;)V",
        &stock[0],
    );
    let method = cached.replace(method, regex::NoExpand(&stock));
    let method = tint.replace_all(
        &method,
        "    invoke-static {$2, $3}, Ldev/fotok/bridge/FoTokAccentView;->doubleTapLikeColor(Landroid/view/View;I)I\n    move-result $3\n$1",
    );
    Ok((
        format!("{start}{signature}{method}.end method{tail}").into(),
        tint_count + 1,
    ))
}

pub(in crate::smali_patcher) fn patch_fotok_badge_colors(content: &str) -> TransformResult<'_> {
    let current = crate::class_profile::tiktok_version() == "48.0.4";
    let host = smali_class_descriptor(content);
    let (popup, window, layout, image) = match crate::class_profile::tiktok_version() {
        "48.4.2" => ("LX/0KGp;", "LX/0JQ0;", "LLJLLIL", "LLJLLL"),
        "48.0.4" => ("LX/0IDY;", "LX/0ID4;", "LLJLL", "LLJLLIL"),
        _ => ("LX/0Icx;", "LX/0IbS;", "LLJLL", "LLJLLIL"),
    };
    if host == Some(popup) {
        let body = format!("iput-object v2, v0, {window}->{layout}:Landroid/widget/LinearLayout;");
        let arrow = format!("iput-object v5, v0, {window}->{image}:Landroid/widget/ImageView;");
        let body_hook = "invoke-static {v2}, Ldev/fotok/bridge/FoTokDynamicColors;->tintInboxPopupBody(Landroid/view/View;)V";
        let arrow_hook = "invoke-static {v5}, Ldev/fotok/bridge/FoTokDynamicColors;->tintInboxPopupArrow(Landroid/widget/ImageView;)V";
        anyhow::ensure!(
            content.matches(&body).count() == 1 && content.matches(&arrow).count() == 1,
            "unexpected inbox popup view bindings"
        );
        if content.contains(body_hook) && content.contains(arrow_hook) {
            return Ok((content.into(), 0));
        }
        anyhow::ensure!(
            !content.contains(body_hook) && !content.contains(arrow_hook),
            "partially patched inbox popup"
        );
        return Ok((
            content
                .replace(&body, &format!("{body}\n\n    {body_hook}"))
                .replace(&arrow, &format!("{arrow}\n\n    {arrow_hook}"))
                .into(),
            2,
        ));
    }
    let updated = crate::class_profile::tiktok_version() == "48.4.2";
    let (entrance, bind, avatar) = if updated {
        ("LX/0KBC;", "K6", "X6")
    } else if current {
        ("LX/0MTc;", "g6", "p6")
    } else {
        ("LX/0JkO;", "n6", "y6")
    };
    if host == Some(entrance) && !content.contains("->tintInboxActivityIcon(") {
        let pod = "Lcom/ss/android/ugc/aweme/inbox/widget/multi/InboxEntrancePod;";
        let cell = "Lcom/ss/android/ugc/aweme/notice/repo/list/bean/InboxEntranceCell;";
        let image = "Lcom/ss/android/ugc/aweme/base/ui/SmartAvatarImageView;";
        let registers = if updated { 9 } else { 10 };
        let header = format!(".method public {bind}({pod})V\n    .registers {registers}\n");
        if content.matches(&header).count() == 1 {
            let patched = content.replacen(&header, &format!(
                "{header}\n    iget-object v0, p1, {pod}->entranceCell:{cell}\n\n    invoke-virtual {{v0}}, {cell}->isActivity()Z\n\n    move-result v0\n\n    invoke-virtual {{p0}}, {entrance}->{avatar}(){image}\n\n    move-result-object v1\n\n    invoke-static {{v1, v0}}, Ldev/fotok/bridge/FoTokDynamicColors;->tintInboxActivityIcon(Landroid/widget/ImageView;Z)V\n"
            ), 1);
            return Ok((patched.into(), 1));
        }
    }
    let comment_send = if updated {
        "LX/0LYr;"
    } else if current {
        "LX/0Hno;"
    } else {
        "LX/0FQy;"
    };
    if host
        == Some(
            "Lcom/ss/android/ugc/aweme/im/chatlist/impl/ui/viewholder/chatlistvo/ChatListIMBaseVH;",
        )
    {
        let badge = if updated {
            "LX/03IO;"
        } else if current {
            "LX/0Epr;"
        } else {
            "LX/01fJ;"
        };
        let pattern = Regex::new(&format!(
            r"(?m)^    (invoke-virtual \{{v2, v0\}}, {}->setBadge(Background|Content)Color\(I\)V)$",
            regex::escape(badge),
        ))?;
        if pattern.find_iter(content).count() == 3 && !content.contains("->resolveInboxRowBadge") {
            let patched = pattern.replace_all(content, |caps: &regex::Captures<'_>| {
                format!(
                    "    invoke-static {{v1, v0}}, Ldev/fotok/bridge/FoTokAccentView;->resolveInboxRowBadge{}(Landroid/content/Context;I)I\n    move-result v0\n\n    {}",
                    &caps[2], &caps[1],
                )
            });
            return Ok((patched, 3));
        }
    }
    if host == Some(comment_send) {
        let binding = format!("iput-object v0, p0, {comment_send}->LJIIIZ:Landroid/view/View;");
        let hook = "invoke-static {v0}, Ldev/fotok/bridge/FoTokAccentView;->applyCommentSend(Landroid/view/View;)V";
        if content.matches(&binding).count() == 1 && !content.contains(hook) {
            return Ok((
                content
                    .replace(&binding, &format!("{binding}\n\n    {hook}"))
                    .into(),
                1,
            ));
        }
    }
    if host == Some("Lcom/ss/android/ugc/aweme/feed/assem/avatar/FeedAvatarDefaultAssem;") {
        let (style_icon, player) = if updated {
            ("LX/045t;->LJJII", "LX/01gk;")
        } else if current {
            ("LX/03nz;->LJJIIZI", "LX/01dr;")
        } else {
            ("LX/03ZO;->LJIJI", "LX/01eJ;")
        };
        let icon = format!(
            "invoke-interface {{v1, v0}}, {style_icon}(Lcom/bytedance/tux/icon/TuxIconView;)V"
        );
        let animation =
            format!("invoke-virtual {{v1, v0}}, {player}->setAnimation(Ljava/lang/String;)V");
        if content.contains("FoTokAccentView;->applyFollowBadge")
            || content.matches(&icon).count() != 1
            || content.matches(&animation).count() != 1
            || !content.contains("\"common_feed_anim_follow_people.json\"")
        {
            return Ok((content.into(), 0));
        }
        let hook = "Ldev/fotok/bridge/FoTokAccentView;->applyFollowBadge(Landroid/view/View;)V";
        return Ok((
            content
                .replace(
                    &icon,
                    &format!("{icon}\n\n    invoke-static {{v0}}, {hook}"),
                )
                .replace(
                    &animation,
                    &format!("{animation}\n\n    invoke-static {{v1}}, {hook}"),
                )
                .into(),
            2,
        ));
    }

    let (tab, model, key, factory, dot_factory) = if updated {
        (
            "LX/06UT;",
            "LX/06UQ;->LLJJJJLIIL:LX/06Uc;",
            "LX/06KO;->LIZIZ",
            "LJJJ",
            "LJFF",
        )
    } else if current {
        (
            "LX/04pX;",
            "LX/04op;->LLJJJ:LX/04qf;",
            "LX/041O;->LIZIZ",
            "LJJIZ",
            "LJI",
        )
    } else {
        (
            "LX/067i;",
            "LX/067h;->LLJJIJIL:LX/067R;",
            "LX/05wK;->LIZIZ",
            "LJJIL",
            "LJFF",
        )
    };
    if host != Some(tab) {
        return Ok((content.into(), 0));
    }
    let (content, dot_count) = patch_fotok_friends_dot(content, model, key, dot_factory)?;
    let pattern = Regex::new(&format!(
        r"(?ms)^\.method [^\n]* {factory}\(\)Landroid/widget/TextView;\n.*?^\.end method"
    ))?;
    let Some(method) = pattern.find(&content) else {
        return Ok((content, dot_count));
    };
    let ret = "    return-object v4";
    if method.as_str().matches(ret).count() != 1
        || !method.as_str().contains("->setBackground(")
        || method
            .as_str()
            .contains("FoTokAccentView;->applyInboxBadge")
    {
        return Ok((content, dot_count));
    }
    let hook = format!(
        "    iget-object v0, p0, {model}\n\n    iget-object v0, v0, {key}:Ljava/lang/String;\n\n    invoke-static {{v4, v0}}, Ldev/fotok/bridge/FoTokAccentView;->applyInboxBadge(Landroid/widget/TextView;Ljava/lang/String;)V\n\n{ret}"
    );
    Ok((
        content
            .replacen(method.as_str(), &method.as_str().replace(ret, &hook), 1)
            .into(),
        dot_count + 1,
    ))
}

fn patch_fotok_friends_dot<'a>(
    content: &'a str,
    model: &str,
    key: &str,
    factory: &str,
) -> TransformResult<'a> {
    let pattern = Regex::new(&format!(
        r"(?ms)^\.method public {factory}\(\)Landroid/widget/ImageView;\n.*?^\.end method"
    ))?;
    let Some(method) = pattern.find(content) else {
        return Ok((content.into(), 0));
    };
    let method = method.as_str();
    if method.contains("FoTokAccentView;->applyFriendsDot")
        || !method.contains("PreDrawableInflate;->LIZ(")
    {
        return Ok((content.into(), 0));
    }

    let drawable_binding = Regex::new(
        r"(?m)^    (?:invoke-virtual \{v3, v0\}, Landroid/widget/ImageView;->setImageDrawable\(Landroid/graphics/drawable/Drawable;\)V|invoke-static \{v3, v0\}, Ldev/fotok/bridge/FoTokIconPackAsset;->setImageDrawable\(Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;\)V)\n\s+const/16 v0, 0x8$",
    )?;
    let Some(binding) = drawable_binding.find(method) else {
        return Ok((content.into(), 0));
    };
    let bind = binding.as_str();
    let (call, next) = bind
        .split_once('\n')
        .expect("drawable binding followed by const");
    let hook = format!(
        "{call}\n\n    iget-object v0, p0, {model}\n\n    iget-object v0, v0, {key}:Ljava/lang/String;\n\n    invoke-static {{v3, v0}}, Ldev/fotok/bridge/FoTokAccentView;->applyFriendsDot(Landroid/widget/ImageView;Ljava/lang/String;)V\n{next}"
    );
    Ok((
        content
            .replacen(method, &method.replacen(bind, &hook, 1), 1)
            .into(),
        1,
    ))
}

pub(in crate::smali_patcher) fn patch_window_brightness(content: &str) -> TransformResult<'_> {
    const FIELD: &str = "Landroid/view/WindowManager$LayoutParams;->screenBrightness:F";
    if !content.contains(FIELD)
        || content.starts_with(".class public final Ldev/fotok/bridge/FoTokBrightness;")
    {
        return Ok((content.into(), 0));
    }
    static STORE: std::sync::OnceLock<Regex> = std::sync::OnceLock::new();
    let store = STORE.get_or_init(|| Regex::new(
        r"(?m)^([ \t]*)iput[ \t]+([vp]\d+),[ \t]*([vp]\d+),[ \t]*Landroid/view/WindowManager\$LayoutParams;->screenBrightness:F\b"
    ).expect("window brightness store"));
    let count = store.find_iter(content).count();
    let patched = store.replace_all(content, "${1}invoke-static {${2}, ${3}}, Ldev/fotok/bridge/FoTokBrightness;->setWindowBrightness(FLandroid/view/WindowManager$$LayoutParams;)V");
    Ok((patched, count))
}
