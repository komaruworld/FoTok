use crate::smali_patcher::transforms::TransformResult;
use anyhow::{Context, Result};

use crate::class_profile::{STICKER_SHEET_47, STICKER_SHEET_48, STICKER_SHEET_4842};

const COMMENT_STICKER_ACTION_KEYS: [&str; 2] = ["unsave_sticker", "save_sticker"];
const COMMENT_STICKER_CONTEXT_RESOURCE_CALL: &str =
    "Landroid/content/Context;->getResources()Landroid/content/res/Resources;";
const COMMENT_STICKER_DOWNLOAD_CALL: &str = concat!(
    "Ldev/fotok/bridge/FoTokStickerDownloadMenu;->appendDownloadAction(",
    "Ljava/util/List;Ljava/lang/Object;Landroid/content/Context;",
    "Lcom/ss/android/ugc/aweme/comment/model/Comment;)V"
);
const COMMENT_STICKER_DOWNLOAD_MARKER: &str = "# FOTOK_COMMENT_STICKER_DOWNLOAD";
const COMMENT_STICKER_LONG_PRESS_COROUTINE: &str = "CommentLongPressFragment$loadLongPressItems$2";
const COMMENT_STICKER_MAX_ADD_SEARCH_LINES: usize = 96;
const COMMENT_STICKER_MODEL_DESCRIPTOR: &str = "Lcom/ss/android/ugc/aweme/comment/model/Comment;";
const COMMENT_STICKER_POPUP_ANCHOR: &str =
    "    iput-object v3, v2, LX/0HSt;->LJIIZILJ:Landroid/view/View;";
const COMMENT_STICKER_POPUP_CALL: &str = concat!(
    "Ldev/fotok/bridge/FoTokStickerDownloadPopup;->wrap(",
    "Landroid/view/View;Landroid/content/Context;",
    "Lcom/ss/android/ugc/aweme/comment/model/CommentStickerStruct;)",
    "Landroid/view/View;"
);
const COMMENT_STICKER_POPUP_COROUTINE: &str = "CommentImageComponent$onStickerLongPress$1$1$1";
const COMMENT_STICKER_POPUP_MARKER: &str = "# FOTOK_COMMENT_STICKER_DOWNLOAD_POPUP";
const COMMENT_STICKER_STRUCT_DESCRIPTOR: &str =
    "Lcom/ss/android/ugc/aweme/comment/model/CommentStickerStruct;";
const STICKER_SHEET_DOWNLOAD_BRIDGE: &str = "Ldev/fotok/bridge/FoTokStickerSheetDownload;";
const STICKER_SHEET_DOWNLOAD_SIGNATURE: &str =
    "(Landroid/view/View;Lcom/ss/android/ugc/aweme/base/model/UrlModel;)V";
const STICKER_SHEET_DOWNLOAD_MARKER: &str = "# FOTOK_STICKER_SHEET_DOWNLOAD";
const STICKER_SHEET_STATE_ANCHOR: &str =
    "    invoke-static/range {p2 .. p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;";

fn patch_fotok_sticker_sheet_download<'a>(
    content: &'a str,
    payload: &str,
    bridge_method: &str,
    load_image: &str,
    arguments: &str,
) -> TransformResult<'a> {
    let bind_header =
        format!(".method public final LIZ({payload}ZLjava/lang/String;Ljava/util/Map;)V");
    let (prefix, remainder) = content
        .split_once(&bind_header)
        .context("sticker sheet class is missing its expected bind method")?;
    let (body, suffix) = remainder
        .split_once("\n.end method")
        .context("sticker sheet bind method has no end")?;
    let bridge_call = format!(
        "{STICKER_SHEET_DOWNLOAD_BRIDGE}->{bridge_method}{STICKER_SHEET_DOWNLOAD_SIGNATURE}"
    );

    let existing_calls = body.matches(&bridge_call).count();
    let marker_count = body.matches(STICKER_SHEET_DOWNLOAD_MARKER).count();
    if existing_calls == 1 && marker_count <= 1 {
        return Ok((content.into(), 0));
    }
    if existing_calls != 0 || marker_count != 0 {
        anyhow::bail!(
            "sticker sheet contains {existing_calls} download calls and {marker_count} markers"
        );
    }

    let anchor_count = body.matches(STICKER_SHEET_STATE_ANCHOR).count();
    if anchor_count != 1 {
        anyhow::bail!("expected exactly one sticker-sheet state anchor, found {anchor_count}");
    }

    let replacement = format!(
        concat!(
            "    {marker}\n\n{load_image}\n\n",
            "    invoke-static {{{arguments}}}, {bridge_call}\n\n{anchor}",
        ),
        marker = STICKER_SHEET_DOWNLOAD_MARKER,
        load_image = load_image,
        arguments = arguments,
        bridge_call = bridge_call,
        anchor = STICKER_SHEET_STATE_ANCHOR,
    );
    let body = body.replacen(STICKER_SHEET_STATE_ANCHOR, &replacement, 1);
    Ok((
        format!("{prefix}{bind_header}{body}\n.end method{suffix}").into(),
        1,
    ))
}

/// Returns the popup coroutine's captured sticker field as a smali field reference.
///
/// TikTok renames the coroutine's synthetic fields in every release, so the
/// field is located by its type instead of by name.
fn comment_sticker_popup_field(content: &str) -> Result<String> {
    let class_descriptor = content
        .lines()
        .find_map(|line| line.strip_prefix(".class "))
        .and_then(|declaration| declaration.split_whitespace().last())
        .context("comment-sticker popup has no class declaration")?;
    let field_suffix = format!(":{COMMENT_STICKER_STRUCT_DESCRIPTOR}");
    let field_names = content
        .lines()
        .filter(|line| line.starts_with(".field ") && line.ends_with(&field_suffix))
        .filter_map(|line| line.split_whitespace().last())
        .filter_map(|declaration| declaration.split(':').next())
        .collect::<Vec<_>>();
    if field_names.len() != 1 {
        anyhow::bail!(
            "expected exactly one comment-sticker field in the popup coroutine, found {}",
            field_names.len()
        );
    }
    Ok(format!(
        "{class_descriptor}->{}{field_suffix}",
        field_names[0]
    ))
}

fn patch_fotok_comment_sticker_download_popup(content: &str) -> TransformResult<'_> {
    let anchor = match crate::class_profile::tiktok_version() {
        "48.4.2" => "    iput-object v1, v0, LX/0J7E;->LJIIZILJ:Landroid/view/View;",
        _ => "    iput-object v1, v0, LX/0L5J;->LJIIZILJ:Landroid/view/View;",
    };
    if content.matches(anchor).count() == 2 {
        if content.matches(COMMENT_STICKER_POPUP_CALL).count() == 2 {
            return Ok((content.into(), 0));
        }
        if content.contains(COMMENT_STICKER_POPUP_CALL) {
            anyhow::bail!("partial 48.x sticker popup hook");
        }
        let field = comment_sticker_popup_field(content)?;
        // The next listener call reads v3 in 48.4.2 and v7 in 48.0.4.
        // Both popup branches have finished using v8 after building the rows.
        let replacement = format!(
            "    iget-object v2, v6, {field}\n\n    invoke-virtual {{v1}}, Landroid/view/View;->getContext()Landroid/content/Context;\n\n    move-result-object v8\n\n    invoke-static {{v1, v8, v2}}, {COMMENT_STICKER_POPUP_CALL}\n\n    move-result-object v1\n\n{anchor}"
        );
        return Ok((content.replace(anchor, &replacement).into(), 2));
    }
    let existing_calls = content.matches(COMMENT_STICKER_POPUP_CALL).count();
    if existing_calls == 1 {
        let marker_count = content.matches(COMMENT_STICKER_POPUP_MARKER).count();
        if marker_count > 1 {
            anyhow::bail!(
                "comment-sticker popup contains one wrapper call but {marker_count} hook markers"
            );
        }
        return Ok((content.into(), 0));
    }
    if existing_calls != 0 {
        anyhow::bail!(
            "comment-sticker popup contains {existing_calls} download wrapper calls, expected one"
        );
    }
    if content.contains(COMMENT_STICKER_POPUP_MARKER) {
        anyhow::bail!("comment-sticker popup contains a hook marker without its wrapper call");
    }

    let anchor_count = content.matches(COMMENT_STICKER_POPUP_ANCHOR).count();
    if anchor_count != 1 {
        anyhow::bail!(
            "expected exactly one comment-sticker popup content anchor, found {anchor_count}"
        );
    }

    let sticker_field = comment_sticker_popup_field(content)?;
    let replacement = format!(
        concat!(
            "    {}\n\n",
            "    iget-object v0, p0, {}\n\n",
            "    invoke-static {{v3, v9, v0}}, {}\n\n",
            "    move-result-object v3\n\n",
            "{}"
        ),
        COMMENT_STICKER_POPUP_MARKER,
        sticker_field,
        COMMENT_STICKER_POPUP_CALL,
        COMMENT_STICKER_POPUP_ANCHOR
    );
    Ok((
        content
            .replacen(COMMENT_STICKER_POPUP_ANCHOR, &replacement, 1)
            .into(),
        1,
    ))
}

fn sticker_download_braced_registers(line: &str) -> Vec<&str> {
    let Some(open_brace) = line.find('{') else {
        return Vec::new();
    };
    let Some(relative_close) = line[open_brace + 1..].find('}') else {
        return Vec::new();
    };
    let close_brace = open_brace + 1 + relative_close;
    line[open_brace + 1..close_brace]
        .split(',')
        .map(str::trim)
        .filter(|register| !register.is_empty())
        .collect()
}

fn sticker_download_destination_register(line: &str) -> Option<&str> {
    let trimmed = line.trim();
    let (_, operands) = trimmed.split_once(char::is_whitespace)?;
    let register = operands.split(',').next()?.trim();
    sticker_download_is_register(register).then_some(register)
}

fn sticker_download_is_register(value: &str) -> bool {
    let mut characters = value.chars();
    matches!(characters.next(), Some('v' | 'p'))
        && characters.clone().count() > 0
        && characters.all(|character| character.is_ascii_digit())
}

fn validate_sticker_download_register(register: &str) -> Result<()> {
    let number = register[1..]
        .parse::<usize>()
        .with_context(|| format!("parse sticker-download register {register}"))?;
    if register.starts_with('p') || number > 15 {
        anyhow::bail!("sticker-download register {register} cannot be encoded by invoke-static");
    }
    Ok(())
}

fn unique_sticker_action_index(lines: &[&str], key: &str) -> Result<usize> {
    let quoted_key = format!("\"{key}\"");
    let matches = lines
        .iter()
        .enumerate()
        .filter_map(|(index, line)| line.contains(&quoted_key).then_some(index))
        .collect::<Vec<_>>();
    if matches.len() != 1 {
        anyhow::bail!(
            "expected exactly one {key} action in the comment-sticker long-press host, found {}",
            matches.len()
        );
    }
    Ok(matches[0])
}

fn sticker_download_comment_register(lines: &[&str], before: usize) -> Option<String> {
    lines[..before]
        .iter()
        .rev()
        .find(|line| {
            line.trim_start().starts_with("iget-object ")
                && line.contains(COMMENT_STICKER_MODEL_DESCRIPTOR)
        })
        .and_then(|line| sticker_download_destination_register(line))
        .map(str::to_owned)
}

fn sticker_download_context_register(lines: &[&str], before: usize) -> Option<String> {
    lines[..before]
        .iter()
        .rev()
        .find(|line| line.contains(COMMENT_STICKER_CONTEXT_RESOURCE_CALL))
        .and_then(|line| sticker_download_braced_registers(line).first().copied())
        .map(str::to_owned)
}

fn sticker_download_add_registers(
    lines: &[&str],
    key_index: usize,
    key: &str,
) -> Result<(usize, String, String)> {
    let search_end = lines.len().min(
        key_index
            .saturating_add(COMMENT_STICKER_MAX_ADD_SEARCH_LINES)
            .saturating_add(1),
    );
    for (index, line) in lines
        .iter()
        .enumerate()
        .take(search_end)
        .skip(key_index + 1)
    {
        if !line.contains("Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z") {
            continue;
        }
        let registers = sticker_download_braced_registers(line);
        if registers.len() != 2 {
            continue;
        }
        return Ok((index, registers[0].to_owned(), registers[1].to_owned()));
    }
    anyhow::bail!("missing ArrayList.add after the {key} sticker action")
}

pub(in crate::smali_patcher) fn patch_fotok_comment_sticker_download(
    content: &str,
) -> TransformResult<'_> {
    if content.lines().next().is_some_and(|line| {
        [
            "GetStickerResp;",
            "GetStickerFavoritesResp;",
            "PopularStickerListResponseV2;",
            "PhotoCommentStickerOnVideoResponse;",
            "GetStickerSetsResp;",
        ]
        .iter()
        .any(|name| line.ends_with(&format!("/im/sticker/api/model/{name}")))
    }) {
        return patch_sticker_original_metadata(content);
    }
    if content.starts_with(".class public final Lcom/ss/android/ugc/aweme/comment/longpresspanel/repo/CommentLongPressRepository;")
        && (content.contains("LX/17VI;") || content.contains("LX/11eH;")) {
        if content.matches(COMMENT_STICKER_DOWNLOAD_CALL).count() == 2 {
            return Ok((content.into(), 0));
        }
        let mut patched = content.to_owned();
        for key in COMMENT_STICKER_ACTION_KEYS {
            let key_offset = patched.find(&format!("\"{key}\"")).context("sticker repository action missing")?;
            let (anchor, args) = if crate::class_profile::tiktok_version() == "48.4.2" {
                ("    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z", "v3, v8, v6, v2")
            } else {
                ("    invoke-virtual {v5, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z", "v5, v9, v6, v2")
            };
            let offset = key_offset + patched[key_offset..].find(anchor).context("sticker repository list insertion missing")? + anchor.len();
            patched.insert_str(offset, &format!("\n\n    move-object/from16 v2, v53\n\n    invoke-static {{{args}}}, {COMMENT_STICKER_DOWNLOAD_CALL}"));
        }
        return Ok((patched.into(), 2));
    }
    let mut lines = content.lines();
    if let Some(class) = lines
        .next()
        .and_then(|line| line.strip_prefix(".class public final "))
        && lines.next() == Some(".super Landroid/widget/LinearLayout;")
    {
        if class == STICKER_SHEET_47.0 {
            return patch_fotok_sticker_sheet_download(
                content,
                STICKER_SHEET_47.1,
                "attach",
                concat!(
                    "    move-object/from16 v2, p0\n\n",
                    "    move-object/from16 v3, p1\n\n",
                    "    iget-object v3, v3, LX/1DNv;->LIZ:",
                    "Lcom/ss/android/ugc/aweme/base/model/UrlModel;",
                ),
                "v2, v3",
            );
        }
        if class == STICKER_SHEET_4842.0 && crate::class_profile::tiktok_version() == "48.4.2" {
            return patch_fotok_sticker_sheet_download(
                content,
                STICKER_SHEET_4842.1,
                "attachCommentSheet",
                "    iget-object v11, v4, LX/18Kg;->LIZ:Lcom/ss/android/ugc/aweme/base/model/UrlModel;",
                "v0, v11",
            );
        }
        if class == STICKER_SHEET_48.0 {
            // The Boolean call's move-result overwrites v5 at this anchor.
            return patch_fotok_sticker_sheet_download(
                content,
                STICKER_SHEET_48.1,
                "attachCommentSheet",
                concat!(
                    "    iget-object v5, v3, LX/17Oy;->LIZ:",
                    "Lcom/ss/android/ugc/aweme/base/model/UrlModel;",
                ),
                "v0, v5",
            );
        }
    }
    if content.contains(COMMENT_STICKER_POPUP_COROUTINE) {
        return patch_fotok_comment_sticker_download_popup(content);
    }
    if !content.contains(COMMENT_STICKER_LONG_PRESS_COROUTINE) {
        return Ok((content.into(), 0));
    }
    if !COMMENT_STICKER_ACTION_KEYS
        .iter()
        .all(|key| content.contains(&format!("\"{key}\"")))
    {
        return Ok((content.into(), 0));
    }

    let existing_calls = content.matches(COMMENT_STICKER_DOWNLOAD_CALL).count();
    if existing_calls == COMMENT_STICKER_ACTION_KEYS.len() {
        return Ok((content.into(), 0));
    }
    if existing_calls != 0 {
        anyhow::bail!(
            "comment-sticker download host contains only {existing_calls} of {} bridge calls",
            COMMENT_STICKER_ACTION_KEYS.len()
        );
    }

    let lines = content.lines().collect::<Vec<_>>();
    let first_key_index = unique_sticker_action_index(&lines, COMMENT_STICKER_ACTION_KEYS[0])?;
    let comment_register = sticker_download_comment_register(&lines, first_key_index)
        .context("missing current Comment register in comment-sticker long-press host")?;
    validate_sticker_download_register(&comment_register)?;

    let mut insertions = Vec::with_capacity(COMMENT_STICKER_ACTION_KEYS.len());
    for key in COMMENT_STICKER_ACTION_KEYS {
        let key_index = unique_sticker_action_index(&lines, key)?;
        let context_register = sticker_download_context_register(&lines, key_index)
            .with_context(|| format!("missing Context register before the {key} sticker action"))?;
        let (add_index, list_register, row_register) =
            sticker_download_add_registers(&lines, key_index, key)?;
        for register in [
            &list_register,
            &row_register,
            &context_register,
            &comment_register,
        ] {
            validate_sticker_download_register(register)?;
        }
        let indentation = lines[add_index]
            .chars()
            .take_while(|character| character.is_whitespace())
            .collect::<String>();
        insertions.push((
            add_index + 1,
            [
                format!("{indentation}{COMMENT_STICKER_DOWNLOAD_MARKER}"),
                format!(
                    "{indentation}invoke-static {{{list_register}, {row_register}, \
                     {context_register}, {comment_register}}}, {COMMENT_STICKER_DOWNLOAD_CALL}"
                ),
            ],
        ));
    }

    insertions.sort_by_key(|(index, _)| *index);
    let mut output_lines = lines
        .iter()
        .map(|line| (*line).to_owned())
        .collect::<Vec<_>>();
    for (index, insertion) in insertions.iter().rev() {
        output_lines.splice(*index..*index, insertion.iter().cloned());
    }

    let line_ending = if content.contains("\r\n") {
        "\r\n"
    } else {
        "\n"
    };
    let mut patched = output_lines.join(line_ending);
    if content.ends_with('\n') {
        patched.push_str(line_ending);
    }
    Ok((patched.into(), COMMENT_STICKER_ACTION_KEYS.len()))
}

fn patch_sticker_original_metadata(content: &str) -> TransformResult<'_> {
    const CALL: &str = "Ldev/fotok/bridge/FoTokStickerOriginal;->remember(Ljava/util/List;)V";
    if content.contains(CALL) {
        return Ok((content.into(), 0));
    }
    let getter = regex::Regex::new(
        r"(?ms)^\.method public final getSticker(?:s|Sets|List)\(\)Ljava/util/List;\n.*?^\.end method",
    )?;
    let returns = regex::Regex::new(r"(?m)^([ \t]+)return-object ([vp][0-9]+)[ \t]*$")?;
    let mut count = 0;
    let patched = getter.replace_all(content, |method: &regex::Captures<'_>| {
        returns
            .replace_all(&method[0], |ret: &regex::Captures<'_>| {
                count += 1;
                format!(
                    "{}invoke-static/range {{{} .. {}}}, {CALL}\n\n{}return-object {}",
                    &ret[1], &ret[2], &ret[2], &ret[1], &ret[2]
                )
            })
            .into_owned()
    });
    Ok((patched, count))
}

const UNIFIED_STICKER_CELLS_PACKAGE: &str =
    "Lcom/ss/android/ugc/aweme/im/sticker/df/stickerstore/panel/onclickdetail/unified/cells/";
const UNIFIED_STICKER_BIND_METHOD: &str = ".method public final onBindItemView(LX/05ue;)V";
const UNIFIED_STICKER_PREVIEW_CONFIG: &str = "LX/0RWy;";
const UNIFIED_STICKER_PREVIEW_CALL: &str = concat!(
    "Ldev/fotok/bridge/FoTokStickerSheetDownload;->rememberUnifiedPreview(",
    "LX/0RWy;)V"
);
const UNIFIED_STICKER_ACTION_CALL: &str = concat!(
    "Ldev/fotok/bridge/FoTokStickerSheetDownload;->attachUnified(",
    "Landroid/widget/LinearLayout;)V"
);
const UNIFIED_STICKER_MARKER: &str = "# FOTOK_UNIFIED_STICKER_SHEET_DOWNLOAD";

/// Adds a Download button to the sticker detail sheet that TikTok 47.1.3 opens
/// from chats; the sheet lives in the df_im_bootfinish dynamic feature DEX.
pub(in crate::smali_patcher) fn patch_fotok_unified_sticker_sheet_download(
    content: &str,
) -> TransformResult<'_> {
    let Some(class_descriptor) = content
        .lines()
        .find_map(|line| line.strip_prefix(".class "))
        .and_then(|declaration| declaration.split_whitespace().last())
    else {
        return Ok((content.into(), 0));
    };
    let Some(cell_name) = class_descriptor
        .strip_prefix(UNIFIED_STICKER_CELLS_PACKAGE)
        .and_then(|name| name.strip_suffix(';'))
    else {
        return Ok((content.into(), 0));
    };
    if content.contains(UNIFIED_STICKER_MARKER) {
        return Ok((content.into(), 0));
    }
    match cell_name {
        "PreviewCell" => patch_unified_sticker_preview_cell(content),
        "ActionCell" => patch_unified_sticker_action_cell(content, class_descriptor),
        _ => Ok((content.into(), 0)),
    }
}

/// Returns the byte range of the sheet cell's bind method.
fn unified_sticker_bind_method(content: &str) -> Result<std::ops::Range<usize>> {
    let start = content
        .find(UNIFIED_STICKER_BIND_METHOD)
        .context("unified sticker sheet cell has no onBindItemView")?;
    let end = content[start..]
        .find(".end method")
        .map(|offset| start + offset)
        .context("unified sticker sheet bind method has no end")?;
    Ok(start..end)
}

fn patch_unified_sticker_preview_cell(content: &str) -> TransformResult<'_> {
    let method = unified_sticker_bind_method(content)?;
    let preview_load = regex::Regex::new(&format!(
        r"(?m)^(?P<indent>[ \t]+)iget-object (?P<register>v\d+), [vp]\d+, LX/[^;]+;->[A-Za-z0-9_$]+:{}[ \t]*$",
        regex::escape(UNIFIED_STICKER_PREVIEW_CONFIG)
    ))?;
    let captures = preview_load
        .captures(&content[method.clone()])
        .context("unified sticker preview cell does not load its preview config")?;
    let register = captures
        .name("register")
        .expect("preview register")
        .as_str();
    validate_sticker_download_register(register)?;
    let indent = captures.name("indent").expect("preview indent").as_str();
    let insert_at = method.start + captures.get(0).expect("preview load").end();

    let mut patched = content.to_string();
    patched.insert_str(
        insert_at,
        &format!(
            "\n\n{indent}{UNIFIED_STICKER_MARKER}\n{indent}invoke-static {{{register}}}, \
             {UNIFIED_STICKER_PREVIEW_CALL}"
        ),
    );
    Ok((patched.into(), 1))
}

fn patch_unified_sticker_action_cell<'a>(
    content: &'a str,
    class_descriptor: &str,
) -> TransformResult<'a> {
    let container_suffix = ":Landroid/widget/LinearLayout;";
    let container_fields = content
        .lines()
        .filter(|line| line.starts_with(".field ") && line.ends_with(container_suffix))
        .filter_map(|line| line.split_whitespace().last())
        .collect::<Vec<_>>();
    if container_fields.len() != 1 {
        anyhow::bail!(
            "expected one button container in the unified sticker action cell, found {}",
            container_fields.len()
        );
    }
    let container_field = format!("{class_descriptor}->{}", container_fields[0]);

    let method = unified_sticker_bind_method(content)?;
    let body = &content[method.clone()];
    let registers = body
        .lines()
        .find_map(|line| line.trim().strip_prefix(".registers "))
        .and_then(|count| count.trim().parse::<usize>().ok())
        .context("unified sticker action bind method has no register count")?;
    // Two slots hold `this` and the bound item; iget-object encodes 4-bit registers.
    if registers < 3 || registers - 2 > 15 {
        anyhow::bail!("unified sticker action bind method uses {registers} registers");
    }

    let return_pattern = regex::Regex::new(r"(?m)^(?P<indent>[ \t]+)return-void[ \t]*$")?;
    let mut patched_body = String::with_capacity(body.len() + 512);
    let mut cursor = 0;
    let mut replacements = 0;
    for captures in return_pattern.captures_iter(body) {
        let return_line = captures.get(0).expect("return-void line");
        let indent = captures.name("indent").expect("return indent").as_str();
        patched_body.push_str(&body[cursor..return_line.start()]);
        patched_body.push_str(&format!(
            "{indent}{UNIFIED_STICKER_MARKER}\n\
             {indent}iget-object v0, p0, {container_field}\n\n\
             {indent}invoke-static {{v0}}, {UNIFIED_STICKER_ACTION_CALL}\n\n"
        ));
        patched_body.push_str(return_line.as_str());
        cursor = return_line.end();
        replacements += 1;
    }
    if replacements == 0 {
        anyhow::bail!("unified sticker action bind method has no return-void");
    }
    patched_body.push_str(&body[cursor..]);

    let mut patched = String::with_capacity(content.len() + 512);
    patched.push_str(&content[..method.start]);
    patched.push_str(&patched_body);
    patched.push_str(&content[method.end..]);
    Ok((patched.into(), replacements))
}
