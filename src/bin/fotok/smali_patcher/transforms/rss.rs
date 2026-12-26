use crate::smali_patcher::transforms::TransformResult;
use anyhow::{Result, bail};
use regex::Regex;

pub(in crate::smali_patcher) fn patch_fotok_rss_fake_message_registry(
    content: &str,
) -> TransformResult<'_> {
    if content.contains("FoTokRssFakeMsgProtocol;-><init>()V") {
        return Ok((content.into(), 0));
    }
    if !content.contains("UnreadIndicatorFakeMsgProtocol;-><init>()V")
        || !content.contains("GoLiveFakeMsgProtocol;-><init>()V")
    {
        return Ok((content.into(), 0));
    }

    let golive_pattern = Regex::new(
        r#"(?m)(?P<labels>^[ \t]*:(?:catch|goto)_[0-9A-Za-z]+[ \t]*\n[ \t]*:try_start_[0-9A-Za-z]+[ \t]*\n)(?P<new_instance>[ \t]*new-instance v0, Lcom/ss/android/ugc/aweme/im/b2c/golive/GoLiveFakeMsgProtocol;)"#,
    )?;
    let Some(captures) = golive_pattern.captures(content) else {
        return Ok((content.into(), 0));
    };
    let matched = captures.get(0).expect("golive fake protocol capture");
    let labels = captures
        .name("labels")
        .expect("golive labels capture")
        .as_str();
    let new_instance = captures
        .name("new_instance")
        .expect("golive new-instance capture")
        .as_str();

    let add_call = if content.contains("Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z") {
        "    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z\n"
    } else {
        "    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokFeedFilter;->addIfAllowed(Ljava/util/List;Ljava/lang/Object;)Z\n"
    };

    let mut insertion = String::new();
    insertion.push_str(labels);
    insertion.push_str("    :try_start_fotok_rss_fake_msg\n");
    insertion.push_str("    new-instance v0, Ldev/fotok/bridge/FoTokRssFakeMsgProtocol;\n");
    insertion.push('\n');
    insertion.push_str(
        "    invoke-direct {v0}, Ldev/fotok/bridge/FoTokRssFakeMsgProtocol;-><init>()V\n",
    );
    insertion.push('\n');
    insertion.push_str(add_call);
    insertion.push_str("    :try_end_fotok_rss_fake_msg\n");
    insertion.push_str(
        "    .catch Ljava/lang/NoClassDefFoundError; {:try_start_fotok_rss_fake_msg .. :try_end_fotok_rss_fake_msg} :catch_fotok_rss_fake_msg\n",
    );
    insertion.push('\n');
    insertion.push_str("    :catch_fotok_rss_fake_msg\n");
    insertion.push_str(new_instance);

    let mut patched = String::with_capacity(content.len() + insertion.len());
    patched.push_str(&content[..matched.start()]);
    patched.push_str(&insertion);
    patched.push_str(&content[matched.end()..]);
    Ok((patched.into(), 1))
}

pub(in crate::smali_patcher) fn patch_fotok_rss_fake_message_model_visible_list(
    content: &str,
) -> TransformResult<'_> {
    if content.contains(
        "FoTokRssConversationBridge;->resolveVisibleMessages(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;",
    ) {
        return Ok((content.into(), 0));
    }
    if !content.contains(".class public final LX/1Dnz;")
        || !content.contains(".method public final LJI()Ljava/util/List;")
        || !content.contains("iput-object p3, p0, LX/1Dnz;->LIZLLL:Ljava/lang/String;")
    {
        return Ok((content.into(), 0));
    }

    let pattern = Regex::new(
        r"(?m)(    invoke-static \{(?P<list>v\d+), [^}]+\}, LX/035h;->LJJIIJ\(Ljava/util/List;ZLkotlin/jvm/functions/Function1;\)Z\n\n)    return-object (?P<returned>v\d+)",
    )?;
    let Some(captures) = pattern.captures(content) else {
        return Ok((content.into(), 0));
    };
    let list = &captures["list"];
    if list != &captures["returned"] {
        bail!("visible message return changed");
    }
    let matched = captures.get(0).unwrap();
    let insertion = format!(
        "{}    invoke-virtual/range {{p0 .. p0}}, LX/1Dnz;->getConversationId()Ljava/lang/String;\n\n    move-result-object v0\n\n    invoke-static {{v0, {list}}}, Ldev/fotok/bridge/FoTokRssConversationBridge;->resolveVisibleMessages(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;\n\n    move-result-object {list}\n\n    return-object {list}",
        &captures[1]
    );
    Ok((content.replacen(matched.as_str(), &insertion, 1).into(), 1))
}

pub(in crate::smali_patcher) fn patch_fotok_rss_fallback_conversation_list(
    content: &str,
) -> TransformResult<'_> {
    if content.contains("FoTokRssConversationBridge;->injectFallbackConversation") {
        return Ok((content.into(), 0));
    }
    if !content.contains("Ljava/util/List;") || !content.contains("return-object") {
        return Ok((content.into(), 0));
    }
    if !content.contains("Conversation")
        && !content.contains("conversation")
        && !content.contains("LX/0Bfh")
    {
        return Ok((content.into(), 0));
    }

    let method_pattern = Regex::new(
        r#"(?s)(?P<method>\.method\s+(?P<flags>[^\n]*)\(\)Ljava/util/List;\s+\.registers\s+(?P<registers>\d+).*?\.end method)"#,
    )?;
    let return_pattern = Regex::new(r#"(?m)(?P<indent>\s*)return-object\s+(?P<list>[vp]\d+)"#)?;
    let mut patched = String::with_capacity(content.len());
    let mut cursor = 0;
    let mut replacements = 0;

    for captures in method_pattern.captures_iter(content) {
        let method_match = captures.name("method").expect("method capture");
        let flags = captures.name("flags").expect("flags capture").as_str();
        let registers = captures
            .name("registers")
            .expect("registers capture")
            .as_str()
            .parse::<usize>()?;
        let method = method_match.as_str();
        if flags.contains(" static")
            || !method.contains("ArrayList")
                && !method.contains("CopyOnWriteArrayList")
                && !method.contains("Conversation")
                && !method.contains("conversation")
        {
            continue;
        }
        if !method_returns_conversation_list(method) {
            continue;
        }

        let Some(return_captures) = return_pattern.captures(method) else {
            continue;
        };
        let return_match = return_captures.get(0).expect("return capture");
        let indent = return_captures
            .name("indent")
            .expect("indent capture")
            .as_str();
        let list_register = return_captures.name("list").expect("list capture").as_str();
        let Some(receiver_register) = low_receiver_register(method, registers)? else {
            continue;
        };

        patched.push_str(&content[cursor..method_match.start() + return_match.start()]);
        patched.push_str(indent);
        patched.push_str("invoke-static {");
        patched.push_str(&receiver_register);
        patched.push_str(", ");
        patched.push_str(list_register);
        patched.push_str("}, Ldev/fotok/bridge/FoTokRssConversationBridge;->injectFallbackConversation(Ljava/lang/Object;Ljava/util/List;)V\n");
        patched.push_str(return_match.as_str());

        cursor = method_match.start() + return_match.end();
        replacements += 1;
        break;
    }

    if replacements == 0 {
        return Ok((content.into(), 0));
    }

    patched.push_str(&content[cursor..]);
    Ok((patched.into(), replacements))
}

pub(in crate::smali_patcher) fn patch_fotok_rss_session_list(content: &str) -> TransformResult<'_> {
    if content.contains("FoTokRssInboxBridge;->injectSessionRow") {
        return Ok((content.into(), 0));
    }
    if !content.contains(".class public final LX/0Bcu;") {
        return Ok((content.into(), 0));
    }
    if !content.contains("\"LX/0BcI;\"") {
        return Ok((content.into(), 0));
    }

    let method_pattern = Regex::new(
        r#"(?s)(?P<method>\.method\s+public final LIZJ\(Z\)Ljava/util/List;\s+\.registers\s+(?P<registers>\d+).*?\.end method)"#,
    )?;
    let Some(method_captures) = method_pattern.captures(content) else {
        return Ok((content.into(), 0));
    };
    let method_match = method_captures.name("method").expect("method capture");
    let method = method_match.as_str();
    if !method.contains("\"LX/0BcI;\"") {
        return Ok((content.into(), 0));
    }

    let return_pattern = Regex::new(r#"(?m)(?P<indent>\s*)return-object\s+(?P<list>[vp]\d+)"#)?;
    let Some(return_captures) = return_pattern.captures(method) else {
        return Ok((content.into(), 0));
    };
    let return_match = return_captures.get(0).expect("return capture");
    let indent = return_captures
        .name("indent")
        .expect("indent capture")
        .as_str();
    let list_register = return_captures.name("list").expect("list capture").as_str();

    let mut insertion = String::new();
    insertion.push_str(indent);
    insertion.push_str("invoke-static {p0, ");
    insertion.push_str(list_register);
    insertion.push_str("}, Ldev/fotok/bridge/FoTokRssInboxBridge;->injectSessionRow(Ljava/lang/Object;Ljava/util/List;)Ljava/util/List;\n");
    insertion.push_str(indent);
    insertion.push_str("move-result-object ");
    insertion.push_str(list_register);
    insertion.push('\n');
    insertion.push('\n');
    insertion.push_str(return_match.as_str());

    let mut patched_method = String::with_capacity(method.len() + insertion.len());
    patched_method.push_str(&method[..return_match.start()]);
    patched_method.push_str(&insertion);
    patched_method.push_str(&method[return_match.end()..]);

    let mut patched = String::with_capacity(content.len() + insertion.len());
    patched.push_str(&content[..method_match.start()]);
    patched.push_str(&patched_method);
    patched.push_str(&content[method_match.end()..]);

    Ok((patched.into(), 1))
}

pub(in crate::smali_patcher) fn patch_fotok_rss_session_snapshot(
    content: &str,
) -> TransformResult<'_> {
    if content.contains("FoTokRssInboxBridge;->injectSessionRow") {
        return Ok((content.into(), 0));
    }
    if !content.contains("VOSnapshotPlugin$afterPageRegistered$1") {
        return Ok((content.into(), 0));
    }

    let method_pattern = Regex::new(
        r#"(?s)(?P<method>\.method\s+public final invokeSuspend\(Ljava/lang/Object;\)Ljava/lang/Object;\s+\.registers\s+(?P<registers>\d+).*?\.end method)"#,
    )?;
    let Some(method_captures) = method_pattern.captures(content) else {
        return Ok((content.into(), 0));
    };
    let method_match = method_captures.name("method").expect("method capture");
    let method = method_match.as_str();
    let registers: usize = method_captures
        .name("registers")
        .expect("registers capture")
        .as_str()
        .parse()?;
    let receiver_register =
        low_receiver_register(method, registers)?.unwrap_or_else(|| "p0".to_string());

    let field = match crate::class_profile::tiktok_version() {
        "48.4.2" => "LJIJ",
        _ => "LJJIIJ",
    };
    let write_pattern = Regex::new(&format!(
        r"(?m)(?P<indent>\s*)iput-object\s+(?P<list>[vp]\d+),\s*(?P<owner>[vp]\d+),\s*LX/0Bcu;->{field}:Ljava/util/List;"
    ))?;
    let Some(write_captures) = write_pattern.captures(method) else {
        return Ok((content.into(), 0));
    };
    let write_match = write_captures.get(0).expect("snapshot cache write capture");
    let indent = write_captures
        .name("indent")
        .expect("indent capture")
        .as_str();
    let list_register = write_captures.name("list").expect("list capture").as_str();

    let mut insertion = String::new();
    insertion.push_str(indent);
    insertion.push_str("invoke-static {");
    insertion.push_str(&receiver_register);
    insertion.push_str(", ");
    insertion.push_str(list_register);
    insertion.push_str("}, Ldev/fotok/bridge/FoTokRssInboxBridge;->injectSessionRow(Ljava/lang/Object;Ljava/util/List;)Ljava/util/List;\n");
    insertion.push_str(indent);
    insertion.push_str("move-result-object ");
    insertion.push_str(list_register);
    insertion.push('\n');
    insertion.push('\n');
    insertion.push_str(write_match.as_str());

    let mut patched_method = String::with_capacity(method.len() + insertion.len());
    patched_method.push_str(&method[..write_match.start()]);
    patched_method.push_str(&insertion);
    patched_method.push_str(&method[write_match.end()..]);

    let mut patched = String::with_capacity(content.len() + insertion.len());
    patched.push_str(&content[..method_match.start()]);
    patched.push_str(&patched_method);
    patched.push_str(&content[method_match.end()..]);

    Ok((patched.into(), 1))
}

pub(in crate::smali_patcher) fn patch_fotok_rss_common_inbox_bridge(
    content: &str,
) -> TransformResult<'_> {
    if content.contains("FoTokRssInboxUiBridge;->injectSessionWrapper") {
        return Ok((content.into(), 0));
    }
    if !content.contains(
        ".class public final Lcom/ss/android/ugc/aweme/im/core/chatlist/impl/engine/ChatListEngine;",
    ) {
        return Ok((content.into(), 0));
    }

    let method_pattern = Regex::new(
        r#"(?s)(?P<method>\.method public final LJIILL\(LX/0Bcu;Ljava/util/List;Ljava/util/List;ZLjava/lang/String;\)V\s+\.registers\s+\d+.*?\.end method)"#,
    )?;
    let Some(method_match) = method_pattern.find(content) else {
        return Ok((content.into(), 0));
    };
    let method = method_match.as_str();

    let publish_pattern = Regex::new(
        r#"(?m)(?P<indent>\s*)invoke-virtual/range \{v8 \.\. v13\}, Lcom/ss/android/ugc/aweme/im/core/chatlist/impl/engine/ChatListEngine;->LJJIZ\(LX/0Bcu;Ljava/util/Collection;Ljava/lang/String;ZZ\)V"#,
    )?;
    let Some(publish_captures) = publish_pattern.captures(method) else {
        return Ok((content.into(), 0));
    };
    let publish_match = publish_captures.get(0).expect("publish capture");
    let indent = publish_captures
        .name("indent")
        .expect("indent capture")
        .as_str();

    let mut insertion = String::new();
    insertion.push_str(indent);
    insertion.push_str("const/4 v14, 0x0\n");
    insertion.push_str(indent);
    insertion.push_str("invoke-virtual {v7, v14}, LX/0Bcu;->LIZJ(Z)Ljava/util/List;\n");
    insertion.push_str(indent);
    insertion.push_str("move-result-object v14\n");
    insertion.push_str(indent);
    insertion.push_str("invoke-static {v6, v7, v14, v10, v13}, Ldev/fotok/bridge/FoTokRssInboxUiBridge;->injectSessionWrapper(Ljava/lang/Object;LX/0Bcu;Ljava/util/List;Ljava/util/List;Z)Ljava/util/List;\n");
    insertion.push_str(indent);
    insertion.push_str("move-result-object v10\n\n");
    insertion.push_str(publish_match.as_str());

    let mut patched_method = String::with_capacity(method.len() + insertion.len());
    patched_method.push_str(&method[..publish_match.start()]);
    patched_method.push_str(&insertion);
    patched_method.push_str(&method[publish_match.end()..]);

    let mut patched = String::with_capacity(content.len() + insertion.len());
    patched.push_str(&content[..method_match.start()]);
    patched.push_str(&patched_method);
    patched.push_str(&content[method_match.end()..]);

    Ok((patched.into(), 1))
}

pub(in crate::smali_patcher) fn patch_fotok_rss_inbox_fragment_view(
    content: &str,
) -> TransformResult<'_> {
    if content.contains("FoTokRssInboxView;->attachInboxRow") {
        return Ok((content.into(), 0));
    }
    if !content.contains(".class public final Lcom/ss/android/ugc/aweme/inbox/v2/InboxFragmentV2;")
    {
        return Ok((content.into(), 0));
    }

    let method_pattern = Regex::new(
        r#"(?s)(?P<method>\.method\s+public final onViewCreated\(Landroid/view/View;Landroid/os/Bundle;\)V\s+\.registers\s+\d+.*?\.end method)"#,
    )?;
    let Some(method_match) = method_pattern.find(content) else {
        return Ok((content.into(), 0));
    };
    let method = method_match.as_str();

    let return_pattern = Regex::new(r#"(?m)(?P<indent>\s*)return-void"#)?;
    let Some(return_captures) = return_pattern.captures(method) else {
        return Ok((content.into(), 0));
    };
    let return_match = return_captures.get(0).expect("return capture");
    let indent = return_captures
        .name("indent")
        .expect("indent capture")
        .as_str();

    let mut insertion = String::new();
    insertion.push_str(indent);
    insertion.push_str("invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokRssInboxView;->attachInboxRow(Ljava/lang/Object;Landroid/view/View;)V\n\n");
    insertion.push_str(return_match.as_str());

    let mut patched_method = String::with_capacity(method.len() + insertion.len());
    patched_method.push_str(&method[..return_match.start()]);
    patched_method.push_str(&insertion);
    patched_method.push_str(&method[return_match.end()..]);

    let mut patched = String::with_capacity(content.len() + insertion.len());
    patched.push_str(&content[..method_match.start()]);
    patched.push_str(&patched_method);
    patched.push_str(&content[method_match.end()..]);

    Ok((patched.into(), 1))
}

pub(in crate::smali_patcher) fn method_returns_conversation_list(method: &str) -> bool {
    method.contains("\"LX/0Bfh;\"")
}

pub(in crate::smali_patcher) fn low_receiver_register(
    method: &str,
    register_count: usize,
) -> Result<Option<String>> {
    if register_count <= 16 {
        return Ok(Some("p0".to_string()));
    }

    let alias_pattern = Regex::new(r#"(?m)^\s*move-object/from16\s+(v\d+),\s*p0\s*$"#)?;
    for captures in alias_pattern.captures_iter(method) {
        let register = captures.get(1).expect("alias register capture").as_str();
        if smali_v_register_index(register)? <= 15 {
            return Ok(Some(register.to_string()));
        }
    }

    Ok(None)
}

pub(in crate::smali_patcher) fn smali_v_register_index(register: &str) -> Result<usize> {
    Ok(register
        .strip_prefix('v')
        .ok_or_else(|| anyhow::anyhow!("expected v register: {register}"))?
        .parse::<usize>()?)
}
