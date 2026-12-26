//! Privacy senders verified against TikTok 48.0.4. Keep local read updates and
//! incoming status fetches intact; guard only the outgoing reports.
use super::*;

mod views;

const TYPING_COROUTINE_LABEL: &str = ":fotok_privacy_typing_coroutine_continue";
const TYPING_COROUTINE_MARKER: &str = "# FOTOK_PRIVACY_HIDE_QUEUED_TYPING";

pub(super) fn patch(content: &str) -> Option<TransformResult<'_>> {
    let target = content.lines().find(|line| line.starts_with(".class "))?;
    if crate::class_profile::tiktok_version() == "48.4.2" {
        return match target.strip_prefix(".class public final ")? {
            "LX/0gGv;" => Some(patch_batch_read(content)),
            "Lcom/ss/android/ugc/profile/platform/base/viewmodel/ProfilePlatformViewModel;" => {
                Some(views::patch_profile(content))
            }
            "LX/0HLi;" => Some(patch_mapped(content, patch_single_read)),
            "LX/0Mqh;" => Some(patch_mapped(content, patch_legacy_read)),
            "LX/0eLt;" => Some(patch_typing_coroutine(content)),
            "LX/0ICx;" => Some(patch_mapped(content, patch_reporter)),
            "LX/0OhF;" => Some(patch_mapped(content, patch_fetcher)),
            "Lcom/ss/android/ugc/aweme/im/activity/status/sdk/core/ActivityStatusContainer;" => {
                Some(patch_mapped(content, patch_service))
            }
            "Lcom/ss/android/ugc/aweme/story/api/StoryApi;" => {
                Some(patch_mapped(content, views::patch_story))
            }
            _ => None,
        };
    }
    let current = crate::class_profile::tiktok_version() == "48.0.4";
    match target.strip_prefix(".class public final ")? {
        "LX/0H2t;" if current || content.contains(".implements LX/0H2s;") => {
            Some(patch_reporter(content))
        }
        "LX/0JDF;" if current || content.contains(".field public final LIZ:LX/0H21;") => {
            Some(patch_fetcher(content))
        }
        "LX/0GLU;" if current || content.contains(".field public final LIZ:LX/0C11;") => {
            Some(patch_single_read(content))
        }
        "LX/0mQT;"
            if current
                || content.contains(
                    "Lcom/bytedance/im/core/proto/BatchMarkConversationReadRequestBody;",
                ) =>
        {
            Some(patch_batch_read(content))
        }
        "LX/0NgJ;" if current || content.contains(".super LX/0G9R;") => {
            Some(patch_legacy_read(content))
        }
        "LX/0mlG;" if content.contains("TypingStatusSenderTimer$sendTypingEvent$1") => {
            Some(patch_typing_coroutine(content))
        }
        "Lcom/ss/android/ugc/aweme/im/typingindicator/timer/TypingStatusSenderTimer;"
            if content.contains(".field public static final LJ:LX/05dL;") =>
        {
            Some(patch_typing(content))
        }
        "Lcom/ss/android/ugc/aweme/story/api/StoryApi;" if content.contains("LX/074S;") => {
            Some(views::patch_story(content))
        }
        "Lcom/ss/android/ugc/profile/platform/base/viewmodel/ProfilePlatformViewModel;"
            if content.contains("LX/0OYJ;")
                || crate::class_profile::tiktok_version() == "48.4.2" =>
        {
            Some(views::patch_profile(content))
        }
        "Lcom/ss/android/ugc/aweme/im/activity/status/sdk/core/ActivityStatusContainer;"
            if content.contains("LX/0Gn3;") =>
        {
            Some(patch_service(content))
        }
        _ => None,
    }
}

fn patch_mapped(content: &str, patch: fn(&str) -> TransformResult<'_>) -> TransformResult<'_> {
    let pairs = [
        ("LX/0CUr;", "LX/0G9R;"),
        ("LX/0HF6;", "LX/0F0Q;"),
        ("LX/0HZc;", "LX/0GfU;"),
        ("LX/0Htt;", "LX/0H2n;"),
        ("LX/0C7P;->LLJJIJIIJIL(", "LX/0C11;->LLJJJ("),
        ("LX/0HiV;->LJ(", "LX/0Gem;->LJI("),
        ("LX/0C7P;", "LX/0C11;"),
        ("LX/0HcX;", "LX/0Gjl;"),
        ("LX/0V99;", "LX/0YbD;"),
        ("LX/0421;", "LX/03CZ;"),
        ("LX/0ICv;", "LX/0H2s;"),
        ("LX/0ICx;", "LX/0H2t;"),
        ("LX/0IH3;", "LX/0IBC;"),
        ("LX/0IBT;", "LX/0H21;"),
        ("LX/0HrK;", "LX/0Gn3;"),
        ("LX/0ICr;", "LX/0H2p;"),
        ("LX/06Ui;", "LX/074S;"),
        ("LX/0PYH;", "LX/1Ryt;"),
    ];
    let mut normalized = content.to_owned();
    for (new, old) in pairs {
        normalized = normalized.replace(new, old);
    }
    let restore = |mut text: String| {
        for (new, old) in pairs {
            text = text.replace(old, new);
        }
        text
    };
    if restore(normalized.clone()) != content {
        bail!("ambiguous 48.4.2 privacy mapping");
    }
    let (patched, count) = patch(&normalized)?;
    Ok((restore(patched.into_owned()).into(), count))
}

fn patch_typing(content: &str) -> TransformResult<'_> {
    require_anchor(
        content,
        ".implements Lcom/ss/android/ugc/aweme/im/chatroom/api/typingindicator/ITypingStatusSenderTimer;",
        "48.0.4 typing timer interface",
    )?;
    patch_guard(
        content,
        GuardSpec {
            bridge_call: TYPING_GUARD_CALL,
            label: TYPING_GUARD_LABEL,
            marker: TYPING_GUARD_MARKER,
            method_header: TYPING_METHOD,
            expected_total_calls: 1,
            parameter_slots: 2,
            required_locals: 1,
            instructions: concat!(
                "    invoke-static {}, Ldev/fotok/bridge/FoTokPrivacy;->hideTyping()Z\n\n",
                "    move-result v0\n\n",
                "    if-eqz v0, :fotok_privacy_typing_continue\n\n",
                "    return-void\n\n",
                "    :fotok_privacy_typing_continue\n\n",
            ),
        },
        &[
            ("LX/0GIS;->LIZ()LX/0GIU;", "typing adaptive-request guard"),
            (
                "LX/0mlG;-><init>(Ljava/lang/String;LX/03CZ;)V",
                "typing coroutine",
            ),
        ],
    )
}

fn patch_typing_coroutine(content: &str) -> TransformResult<'_> {
    require_anchor(
        content,
        "TypingStatusSenderTimer$sendTypingEvent$1",
        "48.0.4 typing coroutine identity",
    )?;
    patch_guard(
        content,
        GuardSpec {
            bridge_call: TYPING_GUARD_CALL,
            label: TYPING_COROUTINE_LABEL,
            marker: TYPING_COROUTINE_MARKER,
            method_header: ".method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;",
            expected_total_calls: 1,
            parameter_slots: 2,
            required_locals: 1,
            instructions: concat!(
                "    invoke-static {}, Ldev/fotok/bridge/FoTokPrivacy;->hideTyping()Z\n\n",
                "    move-result v0\n\n",
                "    if-eqz v0, :fotok_privacy_typing_coroutine_continue\n\n",
                "    sget-object v0, Lkotlin/Unit;->LIZ:Lkotlin/Unit;\n\n",
                "    return-object v0\n\n",
                "    :fotok_privacy_typing_coroutine_continue\n\n",
            ),
        },
        &[(
            if crate::class_profile::tiktok_version() == "48.4.2" {
                "LX/0Fea;->LJIL(Ljava/lang/String;)V"
            } else {
                "LX/0F1z;->LIZ(Ljava/lang/String;)V"
            },
            "typing network sender",
        )],
    )
}

fn patch_guard<'a>(
    content: &'a str,
    spec: GuardSpec,
    anchors: &[(&str, &str)],
) -> TransformResult<'a> {
    let bounds = exact_method_bounds(content, spec.method_header)?;
    let method = &content[bounds.0..bounds.1];
    for (anchor, name) in anchors {
        require_anchor(method, anchor, name)?;
    }
    patch_method_entry(content, bounds, spec)
}

fn patch_reporter(content: &str) -> TransformResult<'_> {
    require_anchor(content, ".implements LX/0H2s;", "48.0.4 activity reporter")?;
    let initial = patch_guard(
        content,
        GuardSpec {
            bridge_call: ACTIVITY_GUARD_CALL,
            label: ACTIVITY_GUARD_LABEL,
            marker: ACTIVITY_GUARD_MARKER,
            method_header: ".method public final LIZ(Ljava/lang/String;Ljava/lang/String;LX/03CZ;)Ljava/lang/Object;",
            expected_total_calls: 2,
            parameter_slots: 4,
            required_locals: 1,
            instructions: concat!(
                "    # FOTOK_PRIVACY_HIDE_ACTIVITY_STATUS\n",
                "    invoke-static {}, Ldev/fotok/bridge/FoTokPrivacy;->hideActivityStatus()Z\n\n",
                "    move-result v0\n\n",
                "    if-eqz v0, :fotok_privacy_activity_status_continue\n\n",
                "    new-instance v0, LX/0IBC;\n\n",
                "    invoke-direct {v0}, LX/0IBC;-><init>()V\n\n",
                "    return-object v0\n\n",
                "    :fotok_privacy_activity_status_continue\n\n",
            ),
        },
        &[
            ("\"app_launch\"", "activity launch event"),
            ("\"enter_foreground\"", "activity foreground event"),
            ("\"enter_background\"", "activity background event"),
            ("\"app_kill\"", "activity shutdown event"),
            (
                "LX/0H2t;->LIZIZ(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;LX/03CZ;)Ljava/lang/Object;",
                "activity report call",
            ),
            ("LX/0IBC;-><init>(Ljava/util/List;)V", "activity result"),
        ],
    )?;
    crate::smali_patcher::transforms::chain_patch(initial, |text| {
        patch_guard(
            text,
            GuardSpec {
                bridge_call: ACTIVITY_GUARD_CALL,
                label: ACTIVITY_NETWORK_GUARD_LABEL,
                marker: ACTIVITY_NETWORK_GUARD_MARKER,
                method_header: ".method public final LIZIZ(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;LX/03CZ;)Ljava/lang/Object;",
                expected_total_calls: 2,
                parameter_slots: 5,
                required_locals: 1,
                instructions: concat!(
                    "    # FOTOK_PRIVACY_HIDE_ACTIVITY_NETWORK\n",
                    "    invoke-static {}, Ldev/fotok/bridge/FoTokPrivacy;->hideActivityStatus()Z\n\n",
                    "    move-result v0\n\n",
                    "    if-eqz v0, :fotok_privacy_activity_network_continue\n\n",
                    "    new-instance v0, Ljava/util/ArrayList;\n\n",
                    "    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V\n\n",
                    "    return-object v0\n\n",
                    "    :fotok_privacy_activity_network_continue\n\n",
                ),
            },
            &[(
                "LX/0H21;->LIZ(Ljava/lang/String;Ljava/lang/Integer;LX/03CZ;)Ljava/lang/Object;",
                "activity network call",
            )],
        )
    })
}

fn patch_fetcher(content: &str) -> TransformResult<'_> {
    require_anchor(
        content,
        ".field public final LIZ:LX/0H21;",
        "48.0.4 activity fetch API",
    )?;
    patch_guard(
        content,
        GuardSpec {
            bridge_call: ACTIVITY_GUARD_CALL,
            label: ACTIVITY_FETCH_GUARD_LABEL,
            marker: ACTIVITY_FETCH_GUARD_MARKER,
            method_header: ".method public final LIZIZ(Ljava/util/List;LX/03CZ;ZZ)Ljava/lang/Object;",
            expected_total_calls: 1,
            parameter_slots: 5,
            required_locals: 1,
            // In 48.0.4 p3 selects the fetch scene; p4 attaches our own activity.
            instructions: concat!(
                "    # FOTOK_PRIVACY_HIDE_ACTIVITY_FETCH_REPORT\n",
                "    invoke-static {}, Ldev/fotok/bridge/FoTokPrivacy;->hideActivityStatus()Z\n\n",
                "    move-result v0\n\n",
                "    if-eqz v0, :fotok_privacy_activity_fetch_continue\n\n",
                "    const/4 v0, 0x0\n\n",
                "    move/from16 p4, v0\n\n",
                "    :fotok_privacy_activity_fetch_continue\n\n",
            ),
        },
        &[
            ("\"regular_fetch\"", "activity fetch scene"),
            ("if-eqz p4,", "activity fetch report flag"),
            (
                "LX/0H21;->LIZIZ(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;LX/03CZ;)Ljava/lang/Object;",
                "activity fetch network call",
            ),
        ],
    )
}

fn patch_service(content: &str) -> TransformResult<'_> {
    patch_guard(
        content,
        GuardSpec {
            bridge_call: ACTIVITY_GUARD_CALL,
            label: ACTIVITY_SERVICE_GUARD_LABEL,
            marker: ACTIVITY_SERVICE_GUARD_MARKER,
            method_header: ".method public final LJIIJ(Ljava/lang/String;LX/0Gn3;)V",
            expected_total_calls: 1,
            parameter_slots: 3,
            required_locals: 1,
            instructions: concat!(
                "    # FOTOK_PRIVACY_ACTIVITY_FETCH_ONLY\n",
                "    invoke-static {}, Ldev/fotok/bridge/FoTokPrivacy;->hideActivityStatus()Z\n\n",
                "    move-result v0\n\n",
                "    if-eqz v0, :fotok_privacy_activity_fetch_only_continue\n\n",
                "    sget-object p2, LX/0Gn3;->FETCH:LX/0Gn3;\n\n",
                "    :fotok_privacy_activity_fetch_only_continue\n\n",
            ),
        },
        &[
            ("\"activate service(\"", "activity service activation"),
            ("LX/0Gem;->LJI(LX/0Gn3;)V", "activity fetch activation"),
            ("new-instance v1, LX/0H2p;", "activity report poller"),
        ],
    )
}

fn patch_single_read(content: &str) -> TransformResult<'_> {
    require_anchor(
        content,
        ".field public final LIZ:LX/0C11;",
        "48.0.4 read API",
    )?;
    patch_guard(
        content,
        GuardSpec {
            bridge_call: READ_SINGLE_GUARD_CALL,
            label: READ_SINGLE_GUARD_LABEL,
            marker: READ_SINGLE_GUARD_MARKER,
            method_header: ".method public final LJIILJJIL(Lcom/bytedance/im/core/proto/Request;LX/03CZ;)Ljava/lang/Object;",
            expected_total_calls: 1,
            parameter_slots: 3,
            required_locals: 5,
            instructions: concat!(
                "    # FOTOK_PRIVACY_HIDE_SINGLE_READ_RECEIPTS\n",
                "    invoke-static {}, Ldev/fotok/bridge/FoTokPrivacy;->hideReadReceipts()Z\n\n",
                "    move-result v0\n\n",
                "    if-eqz v0, :fotok_privacy_single_read_continue\n\n",
                "    new-instance v0, LX/0YbD;\n\n",
                "    const/4 v1, 0x1\n\n",
                "    const-string v2, \"\"\n\n",
                "    const/16 v3, -0x3f6\n\n",
                "    const/4 v4, 0x0\n\n",
                "    invoke-direct {v0, v1, v2, v3, v4}, LX/0YbD;-><init>(ZLjava/lang/String;ILjava/lang/Exception;)V\n\n",
                "    return-object v0\n\n",
                "    :fotok_privacy_single_read_continue\n\n",
            ),
        },
        &[
            ("\"MarkConversationReadUseCase\"", "single read use case"),
            (
                "LX/0C11;->LLJJJ(LX/0Gjl;ZLX/03CZ;)Ljava/lang/Object;",
                "single read network call",
            ),
            (
                "invoke-direct {v8, v2, v11, v10, v7}, LX/0YbD;-><init>(ZLjava/lang/String;ILjava/lang/Exception;)V",
                "single read success result",
            ),
        ],
    )
}

fn patch_batch_read(content: &str) -> TransformResult<'_> {
    let updated = crate::class_profile::tiktok_version() == "48.4.2";
    require_anchor(
        content,
        if updated {
            "LX/0HF6;->BATCH_MARK_CONVERSATION_READ:LX/0HF6;"
        } else {
            "LX/0F0Q;->BATCH_MARK_CONVERSATION_READ:LX/0F0Q;"
        },
        "batch read command",
    )?;
    patch_guard(
        content,
        GuardSpec {
            bridge_call: READ_BATCH_GUARD_CALL,
            label: READ_BATCH_GUARD_LABEL,
            marker: READ_BATCH_GUARD_MARKER,
            method_header: if updated {
                ".method public final LIZIZ(Ljava/util/List;LX/0421;)Ljava/lang/Object;"
            } else {
                ".method public final LIZIZ(Ljava/util/List;LX/03CZ;)Ljava/lang/Object;"
            },
            expected_total_calls: 1,
            parameter_slots: 3,
            required_locals: 1,
            instructions: concat!(
                "    # FOTOK_PRIVACY_HIDE_BATCH_READ_RECEIPTS\n",
                "    invoke-static {}, Ldev/fotok/bridge/FoTokPrivacy;->hideReadReceipts()Z\n\n",
                "    move-result v0\n\n",
                "    if-eqz v0, :fotok_privacy_batch_read_continue\n\n",
                "    sget-object v0, Lkotlin/Unit;->LIZ:Lkotlin/Unit;\n\n",
                "    return-object v0\n\n",
                "    :fotok_privacy_batch_read_continue\n\n",
            ),
        },
        &[
            (
                if updated {
                    "LX/0gGy;->LIZIZ()Lcom/bytedance/im/core/proto/BatchMarkConversationReadRequestBody;"
                } else {
                    "LX/0mQc;->LIZIZ()Lcom/bytedance/im/core/proto/BatchMarkConversationReadRequestBody;"
                },
                "batch read request",
            ),
            (
                if updated {
                    "LX/0C7P;->LLJJIJIIJIL(LX/0HcX;ZLX/0421;)Ljava/lang/Object;"
                } else {
                    "LX/0C11;->LLJJJ(LX/0Gjl;ZLX/03CZ;)Ljava/lang/Object;"
                },
                "batch read network call",
            ),
        ],
    )
}

fn patch_legacy_read(content: &str) -> TransformResult<'_> {
    require_anchor(content, ".super LX/0G9R;", "48.0.4 legacy read handler")?;
    require_anchor(
        content,
        "LX/0F0Q;->MARK_CONVERSATION_READ_V3:LX/0F0Q;",
        "48.0.4 legacy read command",
    )?;
    patch_guard(
        content,
        GuardSpec {
            bridge_call: READ_SINGLE_GUARD_CALL,
            label: READ_LEGACY_GUARD_LABEL,
            marker: READ_LEGACY_GUARD_MARKER,
            method_header: READ_LEGACY_METHOD,
            expected_total_calls: 1,
            parameter_slots: 5,
            required_locals: 1,
            instructions: concat!(
                "    # FOTOK_PRIVACY_HIDE_LEGACY_READ_RECEIPTS\n",
                "    invoke-static {}, Ldev/fotok/bridge/FoTokPrivacy;->hideReadReceipts()Z\n\n",
                "    move-result v0\n\n",
                "    if-eqz v0, :fotok_privacy_legacy_read_continue\n\n",
                "    return-void\n\n",
                "    :fotok_privacy_legacy_read_continue\n\n",
            ),
        },
        &[
            (
                "LX/0GfU;->LJIIZILJ:Lcom/bytedance/im/core/proto/MarkConversationReadRequestBody;",
                "legacy read body",
            ),
            (
                "LX/0G9R;->LJIIIZ(ILcom/bytedance/im/core/proto/RequestBody;LX/0H2n;[Ljava/lang/Object;)J",
                "legacy read network call",
            ),
        ],
    )
}
