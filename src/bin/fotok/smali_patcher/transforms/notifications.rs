use crate::smali_patcher::transforms::TransformResult;
use anyhow::bail;
use regex::Regex;

const FILTER_CALL: &str = concat!(
    "Ldev/fotok/bridge/FoTokNotificationFilter;->",
    "filterList(Ljava/util/List;)Ljava/util/List;"
);
const FILTER_MARKER: &str = "# FOTOK_FILTER_NOTIFICATION_LIKES";
const NOTICE_ITEMS_FIELD: &str = concat!(
    "Lcom/ss/android/ugc/aweme/notice/repo/list/bean/NoticeItems;->",
    "items:Ljava/util/List;"
);
const NOTICE_RESPONSE_FIELD: &str = concat!(
    "Lcom/ss/android/ugc/aweme/notice/repo/list/bean/NoticeResponse;->",
    "items:Ljava/util/List;"
);

pub(in crate::smali_patcher) fn patch_fotok_notification_like_lists(
    content: &str,
) -> TransformResult<'_> {
    if content.starts_with(
        ".class public final Lcom/ss/android/ugc/awemepushlib/manager/MessageShowHandler;",
    ) && (content.contains("LJIJJLI(Landroid/content/Context;LX/1U19;")
        || crate::class_profile::tiktok_version() == "48.4.2")
    {
        return patch_push_display(content);
    }
    if !content.contains(NOTICE_ITEMS_FIELD) && !content.contains(NOTICE_RESPONSE_FIELD) {
        return Ok((content.into(), 0));
    }

    let item_read_pattern = Regex::new(concat!(
        r"(?m)^(?P<indent>[ \t]*)iget-object (?P<register>[vp]\d+), [vp]\d+, ",
        r"Lcom/ss/android/ugc/aweme/notice/repo/list/bean/",
        r"(?:NoticeItems|NoticeResponse);->items:Ljava/util/List;\r?$"
    ))?;
    let reads = item_read_pattern.captures_iter(content).collect::<Vec<_>>();
    if reads.is_empty() {
        bail!("notification-items field reference has no readable list instruction");
    }

    let mut already_patched = 0;
    let mut injections = Vec::with_capacity(reads.len());
    for captures in reads {
        let instruction = captures.get(0).expect("notification item read capture");
        let indent = &captures["indent"];
        let register = &captures["register"];
        let injection = notification_filter_injection(indent, register);
        if content[instruction.end()..].starts_with(&injection) {
            already_patched += 1;
        } else {
            injections.push((instruction.end(), injection));
        }
    }

    if content.matches(FILTER_MARKER).count() != already_patched
        || content.matches(FILTER_CALL).count() != already_patched
    {
        bail!("notification-items target contains a partial or misplaced FoTok filter");
    }
    if injections.is_empty() {
        return Ok((content.into(), 0));
    }

    let replacement_count = injections.len();
    let added_capacity = injections
        .iter()
        .map(|(_, injection)| injection.len())
        .sum::<usize>();
    let mut patched = String::with_capacity(content.len() + added_capacity);
    let mut cursor = 0;
    for (offset, injection) in injections {
        patched.push_str(&content[cursor..offset]);
        patched.push_str(&injection);
        cursor = offset;
    }
    patched.push_str(&content[cursor..]);
    Ok((patched.into(), replacement_count))
}

fn patch_push_display(content: &str) -> TransformResult<'_> {
    let updated = crate::class_profile::tiktok_version() == "48.4.2";
    let header = ".method public static LJIJJLI(Landroid/content/Context;LX/1U19;ZILandroid/app/Notification;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Landroid/content/Intent;LX/1U1W;)Z\n    .registers 29\n";
    let call = "Ldev/fotok/bridge/FoTokNoticeRules;->hidePush(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z";
    let header = if updated {
        ".method public static LJIJJLI(Landroid/content/Context;LX/0Bu2;ZILandroid/app/Notification;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Landroid/content/Intent;LX/1T4q;)Z\n    .registers 30\n"
    } else {
        header
    };
    let Some((before, tail)) = content.split_once(header) else {
        bail!("push display signature changed");
    };
    let Some((body, _)) = tail.split_once(".end method") else {
        bail!("unterminated push display method");
    };
    if body.contains(call) {
        return Ok((content.into(), 0));
    }
    let notify = if updated {
        "NotificationManager;->notify(Ljava/lang/String;ILandroid/app/Notification;)V"
    } else {
        "LIZJ(ILandroid/app/Notification;)V"
    };
    if !body.contains("realNotify") || !body.contains(notify) {
        bail!("push display path changed");
    }
    let guard = format!(
        r#"
    move-object/from16 v0, p1
    if-eqz v0, :fotok_show_push
    iget-object v0, v0, LX/1U19;->extra:LX/1U16;
    if-eqz v0, :fotok_show_push
    iget-object v1, v0, LX/1U16;->pushType:Ljava/lang/String;
    iget-object v2, v0, LX/1U16;->itemType:Ljava/lang/String;
    iget-object v3, v0, LX/1U16;->notificationChannelId:Ljava/lang/String;
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v5, 0x1a
    if-lt v4, v5, :fotok_check_push
    move-object/from16 v4, p4
    if-eqz v4, :fotok_check_push
    invoke-virtual {{v4}}, Landroid/app/Notification;->getChannelId()Ljava/lang/String;
    move-result-object v4
    if-eqz v4, :fotok_check_push
    move-object v3, v4
    :fotok_check_push
    move-object/from16 v0, p0
    invoke-static {{v0, v1, v2, v3}}, {call}
    move-result v0
    if-eqz v0, :fotok_show_push
    const/4 v0, 0x0
    return v0
    :fotok_show_push
"#
    );
    let guard = if updated {
        guard
            .replace("LX/1U19;", "LX/0Bu2;")
            .replace("LX/1U16;", "LX/1T4M;")
    } else {
        guard
    };
    Ok((format!("{before}{header}{guard}{tail}").into(), 1))
}

fn notification_filter_injection(indent: &str, register: &str) -> String {
    format!(
        "\n\n{indent}{FILTER_MARKER}\n\
         {indent}invoke-static/range {{{register} .. {register}}}, {FILTER_CALL}\n\n\
         {indent}move-result-object {register}"
    )
}
