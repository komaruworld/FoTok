use crate::smali_patcher::transforms::TransformResult;

const COMMENT_ACTION_CALL: &str = concat!(
    "Ldev/fotok/bridge/FoTokNativeJsonActions;->appendCommentAction(",
    "Ljava/util/List;Landroid/content/Context;Ljava/lang/Object;)Ljava/util/List;"
);
const COMMENT_ACTION_MARKER: &str = "# FOTOK_COMMENT_JSON_ACTION";
const COMMENT_ADAPTER_ANCHOR: &str = "    iput-object p1, v3, LX/16V2;->LL:Ljava/util/List;";
const COMMENT_LONG_PRESS_COROUTINE: &str =
    "Lcom/ss/android/ugc/aweme/comment/longpresspanel/ui/CommentLongPressFragment;";
const COMMENT_LONG_PRESS_FRAGMENT_CLASS: &str = concat!(
    ".class public final ",
    "Lcom/ss/android/ugc/aweme/comment/longpresspanel/ui/CommentLongPressFragment;"
);
const MESSAGE_ACTION_CALL: &str = concat!(
    "Ldev/fotok/bridge/FoTokNativeJsonActions;->appendMessageAction(",
    "Ljava/util/List;Landroid/view/View;Ljava/lang/Object;)V"
);
const MESSAGE_ACTION_MARKER: &str = "# FOTOK_MESSAGE_JSON_ACTION";
const MESSAGE_ACTION_SINK: &str = "    iput-object v5, v2, LX/1Dq3;->LIZJ:Ljava/util/List;";
const MESSAGE_LONG_PRESS_CLASS: &str = concat!(
    ".class public final ",
    "Lcom/ss/android/ugc/aweme/im/sdk/chat/ui/adapter/MessageListLongPressAssem;"
);
const MESSAGE_LONG_PRESS_METHOD: &str = ".method public final EF1(LX/1Dpp;)V";

pub(in crate::smali_patcher) fn patch_fotok_native_json_actions(
    content: &str,
) -> TransformResult<'_> {
    if content.contains(COMMENT_LONG_PRESS_COROUTINE) {
        return patch_comment_action(content);
    }
    if content.contains(MESSAGE_LONG_PRESS_CLASS) {
        return patch_message_action(content);
    }
    Ok((content.into(), 0))
}

fn patch_comment_action(content: &str) -> TransformResult<'_> {
    if !content.contains(COMMENT_LONG_PRESS_FRAGMENT_CLASS)
        || !content.contains(COMMENT_ADAPTER_ANCHOR)
    {
        return Ok((content.into(), 0));
    }

    let call_count = content.matches(COMMENT_ACTION_CALL).count();
    let marker_count = content.matches(COMMENT_ACTION_MARKER).count();
    if call_count == 1 && marker_count <= 1 {
        return Ok((content.into(), 0));
    }
    if call_count != 0 || marker_count != 0 {
        anyhow::bail!(
            "comment long-press contains {call_count} JSON calls and {marker_count} markers"
        );
    }

    let anchor_count = content.matches(COMMENT_ADAPTER_ANCHOR).count();
    if anchor_count != 1 {
        anyhow::bail!("expected exactly one comment adapter anchor, found {anchor_count}");
    }

    let comment_field = if crate::class_profile::tiktok_version() == "48.4.2" {
        "LLJLIL"
    } else {
        "LLJJLIIIJLLLLLLLZ"
    };
    let replacement = format!(
        concat!(
            "    {}\n\n",
            "    invoke-virtual {{p0}}, Landroidx/fragment/app/Fragment;",
            "->getContext()Landroid/content/Context;\n\n",
            "    move-result-object v1\n\n",
            "    iget-object v2, p0, ",
            "Lcom/ss/android/ugc/aweme/comment/longpresspanel/ui/",
            "CommentLongPressFragment;->{}:",
            "Lcom/ss/android/ugc/aweme/comment/model/Comment;\n\n",
            "    invoke-static {{p1, v1, v2}}, {}\n\n",
            "    move-result-object p1\n\n",
            "{}"
        ),
        COMMENT_ACTION_MARKER, comment_field, COMMENT_ACTION_CALL, COMMENT_ADAPTER_ANCHOR
    );
    Ok((
        content
            .replacen(COMMENT_ADAPTER_ANCHOR, &replacement, 1)
            .into(),
        1,
    ))
}

fn patch_message_action(content: &str) -> TransformResult<'_> {
    let updated = crate::class_profile::tiktok_version() == "48.4.2";
    let method = if updated {
        ".method public final C03(LX/1Dpp;)V"
    } else {
        MESSAGE_LONG_PRESS_METHOD
    };
    if !content.contains(method) {
        anyhow::bail!("message long-press class is missing {method}");
    }

    let call_count = content.matches(MESSAGE_ACTION_CALL).count();
    let marker_count = content.matches(MESSAGE_ACTION_MARKER).count();
    if call_count == 1 && marker_count <= 1 {
        return Ok((content.into(), 0));
    }
    if call_count != 0 || marker_count != 0 {
        anyhow::bail!(
            "message long-press contains {call_count} JSON calls and {marker_count} markers"
        );
    }

    if updated {
        let sink = "    iput-object v11, v4, LX/1Dq3;->LIZJ:Ljava/util/List;";
        let body = content
            .split_once(method)
            .and_then(|(_, tail)| tail.split_once(".end method"))
            .ok_or_else(|| anyhow::anyhow!("unterminated message long-press method"))?
            .0;
        anyhow::ensure!(
            body.matches(sink).count() == 1 && content.matches(sink).count() == 1,
            "unexpected message action list"
        );
        let replacement = format!(
            "    iget-object v10, v8, LX/1Dpp;->LIZ:Landroid/view/View;\n\n    iget-object v1, v8, LX/1Dpp;->LIZIZ:LX/0BVO;\n\n    invoke-static {{v11, v10, v1}}, {MESSAGE_ACTION_CALL}\n\n{sink}"
        );
        return Ok((content.replacen(sink, &replacement, 1).into(), 1));
    }
    let current_sink = "    iput-object v2, v4, LX/1Dq3;->LIZJ:Ljava/util/List;";
    if content.matches(current_sink).count() == 1 {
        let replacement = format!(
            "    iget-object v8, v1, LX/1Dpp;->LIZ:Landroid/view/View;\n\n    iget-object v9, v1, LX/1Dpp;->LIZIZ:LX/0BVO;\n\n    invoke-static {{v2, v8, v9}}, {MESSAGE_ACTION_CALL}\n\n{current_sink}"
        );
        return Ok((content.replacen(current_sink, &replacement, 1).into(), 1));
    }

    let sink_count = content.matches(MESSAGE_ACTION_SINK).count();
    if sink_count != 1 {
        anyhow::bail!("expected exactly one message action sink, found {sink_count}");
    }

    let replacement = format!(
        concat!(
            "    {}\n\n",
            "    iget-object v6, v4, LX/1Dpp;->LIZ:Landroid/view/View;\n\n",
            "    iget-object v1, v4, LX/1Dpp;->LIZIZ:LX/0BVO;\n\n",
            "    invoke-static {{v5, v6, v1}}, {}\n\n",
            "{}"
        ),
        MESSAGE_ACTION_MARKER, MESSAGE_ACTION_CALL, MESSAGE_ACTION_SINK
    );
    Ok((
        content
            .replacen(MESSAGE_ACTION_SINK, &replacement, 1)
            .into(),
        1,
    ))
}
