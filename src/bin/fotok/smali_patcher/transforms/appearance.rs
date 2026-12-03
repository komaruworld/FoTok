use anyhow::Result;
use regex::Regex;

use crate::class_profile::classes;

pub(in crate::smali_patcher) fn remove_obsolete_stats_hooks(
    content: &str,
) -> Result<(String, usize)> {
    if !content.contains("Ldev/fotok/bridge/FoTokStats;") {
        return Ok((content.to_string(), 0));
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

    Ok((patched, replacements))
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
) -> Result<(String, usize)> {
    if smali_class_descriptor(content) != Some(classes().like_drawable.as_str())
        || content.contains("FoTokAccentView;->applyLikeDrawablePairAfterStock(")
    {
        return Ok((content.to_owned(), 0));
    }
    // Read the checked state from the selector itself. The order of the stock
    // filter calls does not identify which drawable represents a like.
    let checked = Regex::new(concat!(
        r"(?m)^(    const (?P<state>v\d+), 0x10100a1\n\s*",
        r"aput (?P<assigned>v\d+), (?P<array>v\d+), v\d+\n\s*)",
        r"(?P<add>invoke-virtual \{v\d+, (?P<used>v\d+), (?P<icon>v\d+)\}, ",
        r"Landroid/graphics/drawable/StateListDrawable;->addState\(\[ILandroid/graphics/drawable/Drawable;\)V)$"
    ))?;
    let Some(c) = checked.captures(content) else {
        return Ok((content.to_owned(), 0));
    };
    if c["state"] != c["assigned"] || c["array"] != c["used"] {
        return Ok((content.to_owned(), 0));
    }
    let at = c.name("add").expect("state insertion point").start();
    let mut patched = content.to_owned();
    patched.insert_str(at, &format!(
        "invoke-static {{p0, {}}}, Ldev/fotok/bridge/FoTokAccentView;->applyLikeDrawablePairAfterStock(Landroid/content/Context;Landroid/graphics/drawable/Drawable;)V\n\n    ",
        &c["icon"]
    ));
    Ok((patched, 1))
}

pub(in crate::smali_patcher) fn patch_fotok_comment_like_widget(
    content: &str,
) -> Result<(String, usize)> {
    let Some(class_descriptor) = smali_class_descriptor(content) else {
        return Ok((content.to_string(), 0));
    };
    let (selected_icon_field, likes_text_field, anchor_kind, bridge_method) = match class_descriptor
    {
        host if crate::class_profile::tiktok_version() == "48.0.4"
            && (host == classes().photo_comment_like
                || host == classes().photo_comment_like_v2) =>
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
        host if host == classes().photo_comment_like_v2 => (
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
        _ => return Ok((content.to_string(), 0)),
    };
    if content.contains(&format!("FoTokAccentView;->{bridge_method}(")) {
        return Ok((content.to_string(), 0));
    }
    let icon_declaration =
        format!(".field public {selected_icon_field}:Lcom/bytedance/tux/icon/TuxIconView;");
    let text_declaration =
        format!(".field public {likes_text_field}:Lcom/bytedance/tux/input/TuxTextView;");
    if !content.contains(&icon_declaration) || !content.contains(&text_declaration) {
        return Ok((content.to_string(), 0));
    }

    let method_pattern = Regex::new(
        r#"(?s)\.method [^\n]*\(Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/Integer;ZZ\)V\n.*?\.end method"#,
    )?;
    let Some(method_match) = method_pattern.find(content) else {
        return Ok((content.to_string(), 0));
    };
    let method = &content[method_match.start()..method_match.end()];

    let registers_pattern = Regex::new(r"(?m)^(?P<indent>\s*)\.registers (?P<count>\d+)$")?;
    let Some(registers_match) = registers_pattern.captures(method) else {
        return Ok((content.to_string(), 0));
    };
    let register_count = registers_match
        .name("count")
        .expect("register count")
        .as_str()
        .parse::<usize>()?;
    const PARAMETER_WORDS: usize = 6;
    if register_count < PARAMETER_WORDS {
        return Ok((content.to_string(), 0));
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
                return Ok((content.to_string(), 0));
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
                return Ok((content.to_string(), 0));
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

    Ok((patched, 1))
}

#[derive(Clone, Copy)]
pub(in crate::smali_patcher) enum CommentLikeAnchor {
    BeforeEventGate,
    BeforeReturn,
}

pub(in crate::smali_patcher) fn patch_missing_block_user_toast_strings(
    content: &str,
) -> Result<(String, usize)> {
    if !content.contains(
        ".class public final Lcom/ss/android/ugc/aweme/im/sdk/common/controller/block/BlockUserController;",
    ) || content.contains("FoTok block user fallback toast")
    {
        return Ok((content.to_string(), 0));
    }

    let method_pattern = Regex::new(
        r#"(?s)\.method public final LJIIL\(ILandroid/app/Activity;\)V\s+\.registers\s+\d+.*?\.end method"#,
    )?;
    if !method_pattern.is_match(content) {
        return Ok((content.to_string(), 0));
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

    let patched = method_pattern.replace(content, replacement).into_owned();
    Ok((patched, 1))
}

/// Removes the "@author:" attribution TikTok adds when copying a comment.
pub(in crate::smali_patcher) fn patch_fotok_comment_clipboard_attribution(
    content: &str,
) -> Result<(String, usize)> {
    let (content, clip_data_hooks) = patch_comment_clip_data_prefix(content)?;
    let (content, helper_hooks) = patch_clipboard_helper_attribution(&content)?;
    Ok((content, clip_data_hooks + helper_hooks))
}

/// TikTok 47.1.3 copies a comment through a dedicated ClipData builder that
/// receives the "@author: " prefix and the comment text separately, so the
/// prefix can be dropped exactly instead of being parsed out of the text.
fn patch_comment_clip_data_prefix(content: &str) -> Result<(String, usize)> {
    const COPY_LABEL: &str = "\"copy_label\"";

    if !content.contains(COPY_LABEL) || content.contains("FoTokClipboard;->dropCommentAttribution")
    {
        return Ok((content.to_string(), 0));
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
        return Ok((content.to_string(), 0));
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
fn patch_clipboard_helper_attribution(content: &str) -> Result<(String, usize)> {
    const NEW_PLAIN_TEXT_CALL: &str = concat!(
        "Landroid/content/ClipData;->newPlainText(",
        "Ljava/lang/CharSequence;Ljava/lang/CharSequence;)",
        "Landroid/content/ClipData;"
    );

    if !content.contains(NEW_PLAIN_TEXT_CALL)
        || content.contains("FoTokClipboard;->stripCommentAttribution")
    {
        return Ok((content.to_string(), 0));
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
        return Ok((content.to_string(), 0));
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

fn inject_after_register_declaration(
    content: &str,
    method_match: regex::Match<'_>,
    hook_lines: &[&str],
) -> Result<(String, usize)> {
    let method = method_match.as_str();
    let register_pattern =
        Regex::new(r"(?m)^(?P<indent>[ \t]*)\.(?:registers|locals)\s+\d+[ \t]*$")?;
    let Some(registers) = register_pattern.captures(method) else {
        return Ok((content.to_string(), 0));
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

    Ok((patched, 1))
}

pub(in crate::smali_patcher) fn patch_fotok_like_lottie_animation(
    content: &str,
) -> Result<(String, usize)> {
    if smali_class_descriptor(content) != Some(classes().like_drawable.as_str())
        || content.contains(" setImageDrawable(Landroid/graphics/drawable/Drawable;)V")
    {
        return Ok((content.to_owned(), 0));
    }
    let Some(parent) = content
        .lines()
        .find_map(|line| line.strip_prefix(".super "))
    else {
        return Ok((content.to_owned(), 0));
    };
    let lottie = if crate::class_profile::tiktok_version() == "48.0.4" {
        "LX/00QK;"
    } else {
        "LX/00R6;"
    };
    if !content.contains(&format!("instance-of v0, v1, {lottie}")) {
        return Ok((content.to_owned(), 0));
    }
    // Lottie installs its drawable asynchronously. Switching back to a
    // selector must remove the animation layer before drawing the next frame.
    Ok((
        format!(
            "{content}\n.method public setImageDrawable(Landroid/graphics/drawable/Drawable;)V\n    .locals 1\n\n    invoke-super {{p0, p1}}, {parent}->setImageDrawable(Landroid/graphics/drawable/Drawable;)V\n\n    instance-of v0, p1, {lottie}\n\n    invoke-static {{p0, v0}}, Ldev/fotok/bridge/FoTokAccentView;->applyCurrentLikeLottie(Landroid/widget/ImageView;Z)V\n\n    return-void\n.end method\n"
        ),
        1,
    ))
}

pub(in crate::smali_patcher) fn patch_fotok_badge_colors(content: &str) -> Result<(String, usize)> {
    let current = crate::class_profile::tiktok_version() == "48.0.4";
    let host = smali_class_descriptor(content);
    if host == Some("Lcom/ss/android/ugc/aweme/feed/assem/avatar/FeedAvatarDefaultAssem;") {
        let (style_icon, player) = if current {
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
            return Ok((content.to_owned(), 0));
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
                ),
            2,
        ));
    }

    let (tab, model, key, factory) = if current {
        (
            "LX/04pX;",
            "LX/04op;->LLJJJ:LX/04qf;",
            "LX/041O;->LIZIZ",
            "LJJIZ",
        )
    } else {
        (
            "LX/067i;",
            "LX/067h;->LLJJIJIL:LX/067R;",
            "LX/05wK;->LIZIZ",
            "LJJIL",
        )
    };
    if host != Some(tab) || content.contains("FoTokAccentView;->applyInboxBadge") {
        return Ok((content.to_owned(), 0));
    }
    let pattern = Regex::new(&format!(
        r"(?ms)^\.method [^\n]* {factory}\(\)Landroid/widget/TextView;\n.*?^\.end method"
    ))?;
    let Some(method) = pattern.find(content) else {
        return Ok((content.to_owned(), 0));
    };
    let ret = "    return-object v4";
    if method.as_str().matches(ret).count() != 1 || !method.as_str().contains("->setBackground(") {
        return Ok((content.to_owned(), 0));
    }
    let hook = format!(
        "    iget-object v0, p0, {model}\n\n    iget-object v0, v0, {key}:Ljava/lang/String;\n\n    invoke-static {{v4, v0}}, Ldev/fotok/bridge/FoTokAccentView;->applyInboxBadge(Landroid/widget/TextView;Ljava/lang/String;)V\n\n{ret}"
    );
    Ok((
        content.replacen(method.as_str(), &method.as_str().replace(ret, &hook), 1),
        1,
    ))
}

pub(in crate::smali_patcher) fn patch_window_brightness(content: &str) -> Result<(String, usize)> {
    const FIELD: &str = "Landroid/view/WindowManager$LayoutParams;->screenBrightness:F";
    if !content.contains(FIELD)
        || content.starts_with(".class public final Ldev/fotok/bridge/FoTokBrightness;")
    {
        return Ok((content.to_owned(), 0));
    }
    static STORE: std::sync::OnceLock<Regex> = std::sync::OnceLock::new();
    let store = STORE.get_or_init(|| Regex::new(
        r"(?m)^([ \t]*)iput[ \t]+([vp]\d+),[ \t]*([vp]\d+),[ \t]*Landroid/view/WindowManager\$LayoutParams;->screenBrightness:F\b"
    ).expect("window brightness store"));
    let count = store.find_iter(content).count();
    let patched = store.replace_all(content, "${1}invoke-static {${2}, ${3}}, Ldev/fotok/bridge/FoTokBrightness;->setWindowBrightness(FLandroid/view/WindowManager$$LayoutParams;)V");
    Ok((patched.into_owned(), count))
}
