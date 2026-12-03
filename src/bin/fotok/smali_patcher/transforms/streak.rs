use anyhow::{Result, bail};
use regex::Regex;

pub(in crate::smali_patcher) fn patch_story_streak_loading_dialog(
    content: &str,
) -> Result<(String, usize)> {
    if !content.contains(
        ".class public final Lcom/ss/android/ugc/aweme/story/streaks/StoryStreaksServiceImpl;",
    ) || !content.contains(".method public final LJI(Landroid/content/Context;)V")
    {
        return Ok((content.to_string(), 0));
    }

    let Some(start_idx) = content.find(".method public final LJI(Landroid/content/Context;)V")
    else {
        return Ok((content.to_string(), 0));
    };
    let end_idx = match content[start_idx..].find(".end method") {
        Some(offset) => start_idx + offset + ".end method".len(),
        None => return Ok((content.to_string(), 0)),
    };

    let method_body = &content[start_idx..end_idx];
    if method_body.contains("StoryStreaksServiceImpl.LJI loading dialog skipped") {
        return Ok((content.to_string(), 0));
    }

    let replacement = r#".method public final LJI(Landroid/content/Context;)V
    .registers 3

    const-string v0, "FoTokFakeStreak"

    const-string p1, "StoryStreaksServiceImpl.LJI loading dialog skipped"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method"#;

    let mut patched = String::with_capacity(content.len() - method_body.len() + replacement.len());
    patched.push_str(&content[..start_idx]);
    patched.push_str(replacement);
    patched.push_str(&content[end_idx..]);

    Ok((patched, 1))
}

pub(in crate::smali_patcher) fn patch_open_edit_page_handler_streak_params(
    content: &str,
) -> Result<(String, usize)> {
    if !content.contains(
        ".class public final Lcom/ss/android/ugc/aweme/main/replace/OpenEditPageHandlerActivity;",
    ) || !content.contains(".method public final openVideoEdit()V")
    {
        return Ok((content.to_string(), 0));
    }

    let Some(start_idx) = content.find(".method public final openVideoEdit()V") else {
        return Ok((content.to_string(), 0));
    };
    let end_idx = match content[start_idx..].find(".end method") {
        Some(offset) => start_idx + offset + ".end method".len(),
        None => return Ok((content.to_string(), 0)),
    };

    let method_body = &content[start_idx..end_idx];
    if method_body.contains("story_streak_data") && method_body.contains("story_streak_gif_path") {
        return Ok((content.to_string(), 0));
    }

    let open_call_pattern = Regex::new(
        r#"(?m)(?P<indent>\s*)invoke-virtual \{(?P<route>v\d+)\}, Lcom/bytedance/router/SmartRoute;->open\(\)V"#,
    )?;
    let Some(captures) = open_call_pattern.captures(method_body) else {
        return Ok((content.to_string(), 0));
    };
    let full_match = captures.get(0).expect("open call capture");
    let indent = captures.name("indent").expect("indent capture").as_str();
    let route_register = captures
        .name("route")
        .expect("route register capture")
        .as_str();

    let mut insertion = String::new();
    insertion.push_str(indent);
    insertion.push_str("const-string v0, \"FoTokFakeStreak\"\n\n");
    insertion.push_str(indent);
    insertion.push_str("const-string v1, \"OpenEditPageHandlerActivity: openVideoEdit called, forwarding streak params...\"\n\n");
    insertion.push_str(indent);
    insertion.push_str(
        "invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I\n\n",
    );

    for key in ["story_streak_data", "story_streak_gif_path"] {
        insertion.push_str(indent);
        insertion.push_str("invoke-virtual {p0}, Lcom/bytedance/ies/foundation/activity/BaseActivity;->getIntent()Landroid/content/Intent;\n\n");
        insertion.push_str(indent);
        insertion.push_str("move-result-object v0\n\n");
        insertion.push_str(indent);
        insertion.push_str("const-string v1, \"");
        insertion.push_str(key);
        insertion.push_str("\"\n\n");
        insertion.push_str(indent);
        insertion.push_str("invoke-static {v0, v1}, Lcom/ss/android/ugc/aweme/main/replace/OpenEditPageHandlerActivity;->INVOKEVIRTUAL_com_ss_android_ugc_aweme_main_replace_OpenEditPageHandlerActivity_com_ss_android_ugc_aweme_lancet_IntentLancet_getStringExtra(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;\n\n");
        insertion.push_str(indent);
        insertion.push_str("move-result-object v0\n\n");

        // Log the value retrieved using only v0, v1, v2
        insertion.push_str(indent);
        insertion.push_str("move-object v2, v0\n\n");
        insertion.push_str(indent);
        insertion.push_str("new-instance v0, Ljava/lang/StringBuilder;\n\n");
        insertion.push_str(indent);
        insertion.push_str("invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V\n\n");
        insertion.push_str(indent);
        insertion.push_str("const-string v1, \"OpenEditPageHandlerActivity: retrieved ");
        insertion.push_str(key);
        insertion.push_str(" = \"\n\n");
        insertion.push_str(indent);
        insertion.push_str("invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;\n\n");
        insertion.push_str(indent);
        insertion.push_str("move-result-object v0\n\n");
        insertion.push_str(indent);
        insertion.push_str("invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;\n\n");
        insertion.push_str(indent);
        insertion.push_str("move-result-object v0\n\n");
        insertion.push_str(indent);
        insertion.push_str(
            "invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;\n\n",
        );
        insertion.push_str(indent);
        insertion.push_str("move-result-object v0\n\n");
        insertion.push_str(indent);
        insertion.push_str("const-string v1, \"FoTokFakeStreak\"\n\n");
        insertion.push_str(indent);
        insertion.push_str("invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I\n\n");

        // Restore key in v1 and retrieve value back to v0 (which is in v2)
        insertion.push_str(indent);
        insertion.push_str("move-object v0, v2\n\n");
        insertion.push_str(indent);
        insertion.push_str("const-string v1, \"");
        insertion.push_str(key);
        insertion.push_str("\"\n\n");
        insertion.push_str(indent);
        insertion.push_str("invoke-virtual {");
        insertion.push_str(route_register);
        insertion.push_str(", v1, v0}, Lcom/bytedance/router/SmartRoute;->withParam(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/router/SmartRoute;\n\n");
    }

    insertion.push_str(indent);
    insertion.push_str("const-string v0, \"FoTokFakeStreak\"\n\n");
    insertion.push_str(indent);
    insertion.push_str(
        "const-string v1, \"OpenEditPageHandlerActivity: calling SmartRoute.open()\"\n\n",
    );
    insertion.push_str(indent);
    insertion.push_str(
        "invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I\n\n",
    );

    let mut patched_method = String::with_capacity(method_body.len() + insertion.len());
    patched_method.push_str(&method_body[..full_match.start()]);
    patched_method.push_str(&insertion);
    patched_method.push_str(&method_body[full_match.start()..]);

    let mut patched = String::with_capacity(content.len() + insertion.len());
    patched.push_str(&content[..start_idx]);
    patched.push_str(&patched_method);
    patched.push_str(&content[end_idx..]);

    Ok((patched, 2))
}

const CHAT_LIST_SINGLE_CHAT_VH_CLASS: &str = concat!(
    ".class public ",
    "Lcom/ss/android/ugc/aweme/im/chatlist/impl/ui/viewholder/chatlistvo/ChatListSingleChatVH;"
);
const CHAT_LIST_SINGLE_CHAT_BIND_METHOD: &str = ".method public final e8(LX/0BcL;I)V";

pub(in crate::smali_patcher) fn patch_fotok_streak_session_bind(
    content: &str,
) -> Result<(String, usize)> {
    if content.contains(CHAT_LIST_SINGLE_CHAT_VH_CLASS)
        || content.contains(".class public abstract Lcom/ss/android/ugc/aweme/im/chatlist/impl/ui/viewholder/chatlistvo/ChatListSingleChatVH;") {
        return patch_fotok_streak_chat_list_vo_bind(content);
    }
    if !content.contains(
        ".class public abstract Lcom/ss/android/ugc/aweme/im/chatlist/impl/ui/viewholder/v2/SessionListBaseVH;",
    ) || !(content.contains(".method public final S5(LX/1RG2;)Z")
        || content.contains(".method public final P5(LX/1RG2;)Z")
        || content.contains(".method public c6(LX/1RG2;I)V")
        || content.contains(".method public final G5(LX/1RG2;)Z")
        || content.contains(".method public W5(LX/1RG2;I)V")
        || content.contains(".method public final K5(LX/0CcB;I)V"))
    {
        return Ok((content.to_string(), 0));
    }
    if content.contains("FoTokStreakScheduler;->recordSession")
        && content.contains("FoTokStreakAuto;->checkAndSendById")
    {
        return Ok((content.to_string(), 0));
    }
    if content.contains(".method public final K5(LX/0CcB;I)V") {
        let (patched, replacements) = patch_fotok_streak_session_bind_4623(content)?;
        if replacements > 0 {
            return Ok((patched, replacements));
        }
    }
    if content.contains(".method public W5(LX/1RG2;I)V") {
        let (patched, replacements) = patch_fotok_streak_session_bind_w5(content)?;
        if replacements > 0 {
            return Ok((patched, replacements));
        }
    }
    if content.contains(".method public final G5(LX/1RG2;)Z") {
        let (patched, replacements) = patch_fotok_streak_session_bind_g5(content)?;
        if replacements > 0 {
            return Ok((patched, replacements));
        }
    }
    if content.contains(".method public c6(LX/1RG2;I)V") {
        let (patched, replacements) = patch_fotok_streak_session_bind_current(content)?;
        if replacements > 0 {
            return Ok((patched, replacements));
        }
    }
    if content.contains(".method public final P5(LX/1RG2;)Z") {
        let (patched, replacements) = patch_fotok_streak_session_bind_session_id(content)?;
        if replacements > 0 {
            return Ok((patched, replacements));
        }
    }

    let method_pattern = Regex::new(
        r#"(?s)(?P<method>\.method public final (?:S5\(LX/1RG2;\)Z|P5\(LX/1RG2;\)Z)\s+\.registers\s+\d+.*?\.end method)"#,
    )?;
    let Some(method_match) = method_pattern.find(content) else {
        return Ok((content.to_string(), 0));
    };
    let method = method_match.as_str();
    let conversation_id_pattern = Regex::new(
        r#"(?m)(?P<needle>\s*invoke-virtual \{v6\}, LX/(?:0kJ4|1Imo|0ycp);->getConversationId\(\)Ljava/lang/String;\n\n\s*move-result-object v9)"#,
    )?;
    let Some(conversation_id_match) = conversation_id_pattern.find(method) else {
        return Ok((content.to_string(), 0));
    };

    let insertion = r#"
    move-object/from16 v0, p0

    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v9}, Ldev/fotok/bridge/FoTokStreakScheduler;->recordSession(Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {v0, v9}, Ldev/fotok/bridge/FoTokStreakAuto;->checkAndSendById(Landroid/content/Context;Ljava/lang/String;)V
"#;

    let mut patched_method = String::with_capacity(method.len() + insertion.len());
    patched_method.push_str(&method[..conversation_id_match.end()]);
    patched_method.push_str(insertion);
    patched_method.push_str(&method[conversation_id_match.end()..]);

    let mut patched = String::with_capacity(content.len() + insertion.len());
    patched.push_str(&content[..method_match.start()]);
    patched.push_str(&patched_method);
    patched.push_str(&content[method_match.end()..]);

    Ok((patched, 1))
}

// Records single-chat sessions bound by the chat list introduced in 47.1.3.
fn patch_fotok_streak_chat_list_vo_bind(content: &str) -> Result<(String, usize)> {
    const MARKER: &str = "# FOTOK_STREAK_SESSION_BIND";
    if content.contains(MARKER) {
        return Ok((content.to_string(), 0));
    }
    let method_pattern = Regex::new(&format!(
        r"(?m)^{}\n    \.registers (?P<registers>\d+)\n",
        regex::escape(CHAT_LIST_SINGLE_CHAT_BIND_METHOD)
    ))?;
    let Some(captures) = method_pattern.captures(content) else {
        return Ok((content.to_string(), 0));
    };
    let registers: usize = captures["registers"].parse()?;
    // p0, p1 and p2 occupy three registers; the hook needs two locals.
    if registers < 5 {
        bail!("chat list bind method has {registers} registers, expected at least 5");
    }
    let entry = captures.get(0).expect("bind method entry");
    let injection = format!(
        r#"
    {MARKER}
    invoke-virtual {{p1}}, LX/0BcL;->getExtra()LX/0BcP;

    move-result-object v0

    if-eqz v0, :fotok_streak_session_bind_done

    invoke-virtual {{v0}}, LX/0BcP;->getSessionId()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {{v1}}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {{v1, v0}}, Ldev/fotok/bridge/FoTokStreakScheduler;->recordSession(Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {{v1, v0}}, Ldev/fotok/bridge/FoTokStreakAuto;->checkAndSendById(Landroid/content/Context;Ljava/lang/String;)V

    :fotok_streak_session_bind_done
"#
    );
    let mut patched = String::with_capacity(content.len() + injection.len());
    patched.push_str(&content[..entry.end()]);
    patched.push_str(&injection);
    patched.push_str(&content[entry.end()..]);
    Ok((patched, 1))
}

pub(in crate::smali_patcher) fn patch_fotok_streak_session_bind_4623(
    content: &str,
) -> Result<(String, usize)> {
    let method_pattern = Regex::new(
        r#"(?s)(?P<method>\.method public final K5\(LX/0CcB;I\)V\s+\.registers 25.*?\.end method)"#,
    )?;
    let Some(method_match) = method_pattern.find(content) else {
        return Ok((content.to_string(), 0));
    };
    let method = method_match.as_str();
    if !method.contains("move-object/from16 v3, p0") {
        return Ok((content.to_string(), 0));
    }

    let session_id_pattern = Regex::new(
        r#"(?m)(?P<needle>\s*invoke-interface \{v1\}, LX/1RG2;->getSessionId\(\)Ljava/lang/String;\n\n\s*move-result-object v4)(?P<consumer>\n\n\s*invoke-interface \{v6, v5, v4\}, LX/0Bk6;->LIZ\(Ljava/lang/String;Ljava/lang/String;\)LX/0Bk6;)"#,
    )?;
    let Some(session_id_captures) = session_id_pattern.captures(method) else {
        return Ok((content.to_string(), 0));
    };
    let session_id_match = session_id_captures
        .name("needle")
        .expect("session ID capture");

    let insertion = r#"

    iget-object v7, v3, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7, v4}, Ldev/fotok/bridge/FoTokStreakScheduler;->recordSession(Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {v7, v4}, Ldev/fotok/bridge/FoTokStreakAuto;->checkAndSendById(Landroid/content/Context;Ljava/lang/String;)V
"#;

    let mut patched_method = String::with_capacity(method.len() + insertion.len());
    patched_method.push_str(&method[..session_id_match.end()]);
    patched_method.push_str(insertion);
    patched_method.push_str(&method[session_id_match.end()..]);

    let mut patched = String::with_capacity(content.len() + insertion.len());
    patched.push_str(&content[..method_match.start()]);
    patched.push_str(&patched_method);
    patched.push_str(&content[method_match.end()..]);

    Ok((patched, 1))
}

pub(in crate::smali_patcher) fn patch_fotok_streak_session_bind_g5(
    content: &str,
) -> Result<(String, usize)> {
    let method_pattern = Regex::new(
        r#"(?s)(?P<method>\.method public final G5\(LX/1RG2;\)Z\s+\.registers\s+\d+.*?\.end method)"#,
    )?;
    let Some(method_match) = method_pattern.find(content) else {
        return Ok((content.to_string(), 0));
    };
    let method = method_match.as_str();
    let session_id_pattern = Regex::new(
        r#"(?m)(?P<needle>\s*invoke-interface \{v3\}, LX/1RG2;->getSessionId\(\)Ljava/lang/String;\n\n\s*move-result-object v0)"#,
    )?;
    let Some(session_id_match) = session_id_pattern.find(method) else {
        return Ok((content.to_string(), 0));
    };

    let insertion = r#"

    move-object/from16 v12, p0

    iget-object v12, v12, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v12}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v12

    invoke-static {v12, v0}, Ldev/fotok/bridge/FoTokStreakScheduler;->recordSession(Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {v12, v0}, Ldev/fotok/bridge/FoTokStreakAuto;->checkAndSendById(Landroid/content/Context;Ljava/lang/String;)V
"#;

    let mut patched_method = String::with_capacity(method.len() + insertion.len());
    patched_method.push_str(&method[..session_id_match.end()]);
    patched_method.push_str(insertion);
    patched_method.push_str(&method[session_id_match.end()..]);

    let mut patched = String::with_capacity(content.len() + insertion.len());
    patched.push_str(&content[..method_match.start()]);
    patched.push_str(&patched_method);
    patched.push_str(&content[method_match.end()..]);

    Ok((patched, 1))
}

pub(in crate::smali_patcher) fn patch_fotok_streak_session_bind_w5(
    content: &str,
) -> Result<(String, usize)> {
    let method_pattern = Regex::new(
        r#"(?s)(?P<header>\.method public W5\(LX/1RG2;I\)V\s+\.registers\s+\d+)(?P<body>.*?\.end method)"#,
    )?;
    let Some(captures) = method_pattern.captures(content) else {
        return Ok((content.to_string(), 0));
    };
    let Some(method_match) = captures.get(0) else {
        return Ok((content.to_string(), 0));
    };
    let Some(header_match) = captures.name("header") else {
        return Ok((content.to_string(), 0));
    };

    let insertion = r#"

    if-eqz p1, :fotok_autostreak_done

    invoke-interface {p1}, LX/1RG2;->getSessionId()Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :fotok_autostreak_done

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :fotok_autostreak_done

    iget-object v8, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v8}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-static {v8, v9}, Ldev/fotok/bridge/FoTokStreakScheduler;->recordSession(Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {v8, v9}, Ldev/fotok/bridge/FoTokStreakAuto;->checkAndSendById(Landroid/content/Context;Ljava/lang/String;)V

    :fotok_autostreak_done
"#;

    let insert_at = header_match.end();
    let mut patched = String::with_capacity(content.len() + insertion.len());
    patched.push_str(&content[..insert_at]);
    patched.push_str(insertion);
    patched.push_str(&content[insert_at..method_match.end()]);
    patched.push_str(&content[method_match.end()..]);

    Ok((patched, 1))
}

pub(in crate::smali_patcher) fn patch_fotok_streak_session_bind_session_id(
    content: &str,
) -> Result<(String, usize)> {
    let method_pattern = Regex::new(
        r#"(?s)(?P<method>\.method public final P5\(LX/1RG2;\)Z\s+\.registers\s+\d+.*?\.end method)"#,
    )?;
    let Some(method_match) = method_pattern.find(content) else {
        return Ok((content.to_string(), 0));
    };
    let method = method_match.as_str();
    let session_id_pattern = Regex::new(
        r#"(?m)(?P<needle>\s*invoke-interface \{v3\}, LX/1RG2;->getSessionId\(\)Ljava/lang/String;\n\n\s*move-result-object v0)"#,
    )?;
    let Some(session_id_match) = session_id_pattern.find(method) else {
        return Ok((content.to_string(), 0));
    };

    let insertion = r#"

    move-object/from16 v12, p0

    iget-object v12, v12, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v12}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v12

    invoke-static {v12, v0}, Ldev/fotok/bridge/FoTokStreakScheduler;->recordSession(Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {v12, v0}, Ldev/fotok/bridge/FoTokStreakAuto;->checkAndSendById(Landroid/content/Context;Ljava/lang/String;)V
"#;

    let mut patched_method = String::with_capacity(method.len() + insertion.len());
    patched_method.push_str(&method[..session_id_match.end()]);
    patched_method.push_str(insertion);
    patched_method.push_str(&method[session_id_match.end()..]);

    let mut patched = String::with_capacity(content.len() + insertion.len());
    patched.push_str(&content[..method_match.start()]);
    patched.push_str(&patched_method);
    patched.push_str(&content[method_match.end()..]);

    Ok((patched, 1))
}

pub(in crate::smali_patcher) fn patch_fotok_streak_session_bind_current(
    content: &str,
) -> Result<(String, usize)> {
    let method_pattern = Regex::new(
        r#"(?s)(?P<header>\.method public c6\(LX/1RG2;I\)V\s+\.registers\s+\d+)(?P<body>.*?\.end method)"#,
    )?;
    let Some(captures) = method_pattern.captures(content) else {
        return Ok((content.to_string(), 0));
    };
    let Some(method_match) = captures.get(0) else {
        return Ok((content.to_string(), 0));
    };
    let Some(header_match) = captures.name("header") else {
        return Ok((content.to_string(), 0));
    };

    let insertion = r#"

    if-eqz p1, :fotok_autostreak_done

    invoke-interface {p1}, LX/1RG2;->getSessionId()Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :fotok_autostreak_done

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :fotok_autostreak_done

    iget-object v8, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v8}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-static {v8, v9}, Ldev/fotok/bridge/FoTokStreakScheduler;->recordSession(Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {v8, v9}, Ldev/fotok/bridge/FoTokStreakAuto;->checkAndSendById(Landroid/content/Context;Ljava/lang/String;)V

    :fotok_autostreak_done
"#;

    let insert_at = header_match.end();
    let mut patched = String::with_capacity(content.len() + insertion.len());
    patched.push_str(&content[..insert_at]);
    patched.push_str(insertion);
    patched.push_str(&content[insert_at..method_match.end()]);
    patched.push_str(&content[method_match.end()..]);

    Ok((patched, 1))
}
