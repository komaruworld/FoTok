use crate::smali_patcher::transforms::TransformResult;
use anyhow::{Result, bail};
use regex::Regex;

mod v48;

const ACTIVITY_CLASS: &str = ".class public final LX/0COr;";
const ACTIVITY_FETCH_CLASS: &str = ".class public final LX/0IZ7;";
const ACTIVITY_FETCH_GUARD_LABEL: &str = ":fotok_privacy_activity_fetch_continue";
const ACTIVITY_FETCH_GUARD_MARKER: &str = "# FOTOK_PRIVACY_HIDE_ACTIVITY_FETCH_REPORT";
const ACTIVITY_FETCH_METHOD: &str =
    ".method public final LIZIZ(ZLjava/util/List;ZLX/03Vg;)Ljava/lang/Object;";
const ACTIVITY_FETCH_NETWORK_CALL: &str = "LX/0COs;->LIZ(";
const ACTIVITY_GUARD_CALL: &str = "Ldev/fotok/bridge/FoTokPrivacy;->hideActivityStatus()Z";
const ACTIVITY_GUARD_LABEL: &str = ":fotok_privacy_activity_status_continue";
const ACTIVITY_GUARD_MARKER: &str = "# FOTOK_PRIVACY_HIDE_ACTIVITY_STATUS";
const ACTIVITY_METHOD: &str =
    ".method public final LIZ(Ljava/lang/String;Ljava/lang/String;LX/03Vg;)Ljava/lang/Object;";
const ACTIVITY_REPORT_CALL: &str = concat!(
    "LX/0COr;->LIZIZ(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;",
    "LX/03Vg;)Ljava/lang/Object;"
);
const ACTIVITY_RESULT_CONSTRUCTOR: &str = "LX/0CwS;-><init>(Ljava/util/List;)V";
const ACTIVITY_NETWORK_GUARD_LABEL: &str = ":fotok_privacy_activity_network_continue";
const ACTIVITY_NETWORK_GUARD_MARKER: &str = "# FOTOK_PRIVACY_HIDE_ACTIVITY_NETWORK";
const ACTIVITY_NETWORK_METHOD: &str = concat!(
    ".method public final LIZIZ(Ljava/lang/String;Ljava/lang/Integer;",
    "Ljava/lang/String;LX/03Vg;)Ljava/lang/Object;"
);
const ACTIVITY_NETWORK_REPORT_CALL: &str = concat!(
    "LX/0COs;->LIZIZ(Ljava/lang/String;Ljava/lang/Integer;",
    "LX/03Vg;)Ljava/lang/Object;"
);
const ACTIVITY_SERVICE_CLASS: &str = concat!(
    ".class public final ",
    "Lcom/ss/android/ugc/aweme/im/activity/status/sdk/core/ActivityStatusContainer;"
);
const ACTIVITY_SERVICE_GUARD_LABEL: &str = ":fotok_privacy_activity_fetch_only_continue";
const ACTIVITY_SERVICE_GUARD_MARKER: &str = "# FOTOK_PRIVACY_ACTIVITY_FETCH_ONLY";
const ACTIVITY_SERVICE_METHOD: &str = ".method public final LJIIIZ(Ljava/lang/String;LX/0COX;)V";

const PROFILE_CLASS: &str = concat!(
    ".class public final ",
    "Lcom/ss/android/ugc/profile/platform/base/viewmodel/ProfilePlatformViewModel;"
);
const PROFILE_GUARD_CALL: &str = "Ldev/fotok/bridge/FoTokPrivacy;->hideProfileViews()Z";
const PROFILE_GUARD_MARKER: &str = "# FOTOK_PRIVACY_HIDE_PROFILE_VIEWS";
const PROFILE_METHOD: &str = concat!(
    ".method public final Q83(Ljava/lang/String;",
    "Lcom/ss/android/ugc/profile/platform/base/data/ProfileUser;LX/0OOc;",
    "Lcom/ss/android/ugc/aweme/profile/model/User;Ljava/lang/String;)V"
);
const PROFILE_REPORT_CALL: &str = concat!(
    "Lcom/ss/android/ugc/profile/business/ci/viewer/api/ProfileViewerApiService;",
    "->reportView(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)LX/02tT;"
);
const PROFILE_INSERTION_ANCHOR: &str = concat!(
    "    if-ne v7, v2, :cond_1c9\n\n",
    "    sget-object v7, LX/11By;->LIZ:LX/02nn;"
);
const PROFILE_INSERTION_REPLACEMENT: &str = concat!(
    "    if-ne v7, v2, :cond_1c9\n\n",
    "    # FOTOK_PRIVACY_HIDE_PROFILE_VIEWS\n",
    "    invoke-static {}, Ldev/fotok/bridge/FoTokPrivacy;->hideProfileViews()Z\n\n",
    "    move-result v7\n\n",
    "    if-nez v7, :cond_1c9\n\n",
    "    sget-object v7, LX/11By;->LIZ:LX/02nn;"
);

const READ_BATCH_CLASS: &str = ".class public final LX/1ISH;";
const READ_BATCH_GUARD_CALL: &str = "Ldev/fotok/bridge/FoTokPrivacy;->hideReadReceipts()Z";
const READ_BATCH_GUARD_LABEL: &str = ":fotok_privacy_batch_read_continue";
const READ_BATCH_GUARD_MARKER: &str = "# FOTOK_PRIVACY_HIDE_BATCH_READ_RECEIPTS";
const READ_BATCH_METHOD: &str =
    ".method public final LIZIZ(Ljava/util/List;LX/03Vg;)Ljava/lang/Object;";
const READ_NETWORK_CALL: &str = "LX/0BOS;->LLJIJIL(LX/0C80;ZLX/03Vg;)Ljava/lang/Object;";

const READ_SINGLE_CLASS: &str = ".class public final LX/0C2J;";
const READ_SINGLE_GUARD_CALL: &str = "Ldev/fotok/bridge/FoTokPrivacy;->hideReadReceipts()Z";
const READ_SINGLE_GUARD_LABEL: &str = ":fotok_privacy_single_read_continue";
const READ_SINGLE_GUARD_MARKER: &str = "# FOTOK_PRIVACY_HIDE_SINGLE_READ_RECEIPTS";
const READ_SINGLE_METHOD: &str = concat!(
    ".method public final LJFF(Lcom/bytedance/im/core/proto/Request;",
    "LX/03Vg;)Ljava/lang/Object;"
);

const READ_LEGACY_CLASS: &str = ".class public final LX/1IOD;";
const READ_LEGACY_GUARD_LABEL: &str = ":fotok_privacy_legacy_read_continue";
const READ_LEGACY_GUARD_MARKER: &str = "# FOTOK_PRIVACY_HIDE_LEGACY_READ_RECEIPTS";
const READ_LEGACY_METHOD: &str = concat!(
    ".method public final LJIIJJI(ILcom/bytedance/im/core/proto/",
    "MarkConversationReadRequestBody;Ljava/lang/String;I)V"
);

const STORY_CLASS: &str = ".class public final LX/07e2;";
const STORY_GUARD_CALL: &str = "Ldev/fotok/bridge/FoTokPrivacy;->hideStoryViews()Z";
const STORY_GUARD_LABEL: &str = ":fotok_privacy_story_views_local";
const STORY_GUARD_MARKER: &str = "# FOTOK_PRIVACY_HIDE_STORY_VIEWS";
const STORY_METHOD: &str =
    ".method public final LIZJ(Ljava/lang/Boolean;Ljava/lang/String;Ljava/lang/String;)V";
const STORY_REPORT_CALL: &str = concat!(
    "Lcom/ss/android/ugc/aweme/story/api/StoryApi;->reportStoryViewed(",
    "Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;)LX/055R;"
);

const TYPING_CLASS: &str = concat!(
    ".class public final ",
    "Lcom/ss/android/ugc/aweme/im/typingindicator/timer/TypingStatusSenderTimer;"
);
const TYPING_GUARD_CALL: &str = "Ldev/fotok/bridge/FoTokPrivacy;->hideTyping()Z";
const TYPING_GUARD_LABEL: &str = ":fotok_privacy_typing_continue";
const TYPING_GUARD_MARKER: &str = "# FOTOK_PRIVACY_HIDE_TYPING";
const TYPING_METHOD: &str = ".method public final LIZ(Ljava/lang/String;)V";

struct GuardSpec {
    bridge_call: &'static str,
    label: &'static str,
    marker: &'static str,
    method_header: &'static str,
    expected_total_calls: usize,
    parameter_slots: usize,
    required_locals: usize,
    instructions: &'static str,
}

pub(in crate::smali_patcher) fn patch_fotok_privacy_guards(content: &str) -> TransformResult<'_> {
    if let Some(result) = v48::patch(content) {
        return result;
    }
    if matches!(crate::class_profile::tiktok_version(), "48.0.4" | "48.4.2") {
        return Ok((content.into(), 0));
    }
    if content.contains(STORY_CLASS) {
        return patch_story_view_reporter(content);
    }
    if content.contains(PROFILE_CLASS) {
        return patch_profile_view_reporter(content);
    }
    if content.contains(TYPING_CLASS) {
        return patch_typing_status_sender(content);
    }
    if content.contains(ACTIVITY_FETCH_CLASS) {
        return patch_activity_status_fetcher(content);
    }
    if content.contains(ACTIVITY_SERVICE_CLASS) {
        return patch_activity_status_service(content);
    }
    if content.contains(ACTIVITY_CLASS) {
        return patch_activity_status_reporter(content);
    }
    if content.contains(READ_SINGLE_CLASS) {
        return patch_single_read_receipt_sender(content);
    }
    if content.contains(READ_BATCH_CLASS) {
        return patch_batch_read_receipt_sender(content);
    }
    if content.contains(READ_LEGACY_CLASS) {
        return patch_legacy_read_receipt_sender(content);
    }
    Ok((content.into(), 0))
}

fn patch_story_view_reporter(content: &str) -> TransformResult<'_> {
    require_anchor(
        content,
        ".implements LX/07e1;",
        "story-view reporter interface",
    )?;

    let method_bounds = exact_method_bounds(content, STORY_METHOD)?;
    let method = &content[method_bounds.0..method_bounds.1];
    require_anchor(
        method,
        "Lcom/ss/android/ugc/aweme/story/api/StoryApi;->LIZIZ:",
        "story-view API singleton",
    )?;
    require_anchor(method, STORY_REPORT_CALL, "story-view report call")?;
    require_anchor(
        method,
        "LX/0PUh;-><init>(Ljava/lang/String;)V",
        "story-view local callback",
    )?;
    require_anchor(method, "    .registers 7", "story-view registers")?;
    const LOCAL_STATE_ANCHOR: &str = "    invoke-static {}, LX/07e4;->LIZ()Z";
    require_anchor(method, LOCAL_STATE_ANCHOR, "story-view local state")?;

    let method_call_count = method.matches(STORY_GUARD_CALL).count();
    let total_call_count = content.matches(STORY_GUARD_CALL).count();
    let marker_count = content.matches(STORY_GUARD_MARKER).count();
    let label_count = content.matches(STORY_GUARD_LABEL).count();
    if method_call_count == 1 && total_call_count == 1 {
        if marker_count > 1 || label_count != 2 {
            bail!(
                "{STORY_METHOD} contains {marker_count} privacy markers and {label_count} labels"
            );
        }
        return Ok((content.into(), 0));
    }
    if method_call_count != 0 || total_call_count != 0 || marker_count != 0 || label_count != 0 {
        bail!("{STORY_METHOD} contains a partial or misplaced privacy guard");
    }

    let register_end = method
        .find("    .registers 7")
        .expect("validated story-view register directive")
        + "    .registers 7".len();
    let entry = entry_insertion_offset(method, register_end)?;
    let method_with_label = method.replacen(
        LOCAL_STATE_ANCHOR,
        concat!(
            "    :fotok_privacy_story_views_local\n",
            "    invoke-static {}, LX/07e4;->LIZ()Z"
        ),
        1,
    );
    const GUARD: &str = concat!(
        "    # FOTOK_PRIVACY_HIDE_STORY_VIEWS\n",
        "    invoke-static {}, Ldev/fotok/bridge/FoTokPrivacy;->hideStoryViews()Z\n\n",
        "    move-result v0\n\n",
        "    if-nez v0, :fotok_privacy_story_views_local\n\n",
    );
    let mut patched_method = String::with_capacity(method_with_label.len() + GUARD.len());
    patched_method.push_str(&method_with_label[..entry]);
    patched_method.push_str(GUARD);
    patched_method.push_str(&method_with_label[entry..]);

    let mut patched = String::with_capacity(content.len() + GUARD.len() + STORY_GUARD_LABEL.len());
    patched.push_str(&content[..method_bounds.0]);
    patched.push_str(&patched_method);
    patched.push_str(&content[method_bounds.1..]);
    Ok((patched.into(), 1))
}

fn patch_profile_view_reporter(content: &str) -> TransformResult<'_> {
    require_anchor(
        content,
        ".super Lcom/ss/android/ugc/aweme/standard/vm/IProfilePlatformVM;",
        "profile platform superclass",
    )?;

    let method_bounds = exact_method_bounds(content, PROFILE_METHOD)?;
    let method = &content[method_bounds.0..method_bounds.1];
    require_anchor(method, PROFILE_REPORT_CALL, "profile-view report call")?;
    require_anchor(
        method,
        "const-string v7, \"profile_view_history\"",
        "profile-view setting",
    )?;

    let method_call_count = method.matches(PROFILE_GUARD_CALL).count();
    let total_call_count = content.matches(PROFILE_GUARD_CALL).count();
    let marker_count = content.matches(PROFILE_GUARD_MARKER).count();
    if method_call_count == 1 && total_call_count == 1 {
        if marker_count > 1 {
            bail!("{PROFILE_METHOD} contains {marker_count} privacy markers");
        }
        return Ok((content.into(), 0));
    }
    if method_call_count != 0 || total_call_count != 0 || marker_count != 0 {
        bail!("{PROFILE_METHOD} contains a partial or misplaced privacy guard");
    }

    let anchor_count = method.matches(PROFILE_INSERTION_ANCHOR).count();
    if anchor_count != 1 {
        bail!(
            "privacy target profile-view insertion anchor matched {anchor_count} times, expected 1"
        );
    }
    let patched_method =
        method.replacen(PROFILE_INSERTION_ANCHOR, PROFILE_INSERTION_REPLACEMENT, 1);
    let mut patched = String::with_capacity(content.len() + PROFILE_INSERTION_REPLACEMENT.len());
    patched.push_str(&content[..method_bounds.0]);
    patched.push_str(&patched_method);
    patched.push_str(&content[method_bounds.1..]);
    Ok((patched.into(), 1))
}

fn patch_typing_status_sender(content: &str) -> TransformResult<'_> {
    require_anchor(
        content,
        ".implements Lcom/ss/android/ugc/aweme/im/chatroom/api/typingindicator/ITypingStatusSenderTimer;",
        "typing-status interface",
    )?;

    let method_bounds = exact_method_bounds(content, TYPING_METHOD)?;
    let method = &content[method_bounds.0..method_bounds.1];
    require_anchor(
        method,
        "LX/0CAt;->LIZ()LX/0CAl;",
        "typing adaptive-request guard",
    )?;
    require_anchor(method, "new-instance v2, LX/0nMX;", "typing coroutine")?;
    require_anchor(
        method,
        "LX/0nMX;-><init>(Ljava/lang/String;LX/03Vg;)V",
        "typing coroutine constructor",
    )?;

    patch_method_entry(
        content,
        method_bounds,
        GuardSpec {
            bridge_call: TYPING_GUARD_CALL,
            label: TYPING_GUARD_LABEL,
            marker: TYPING_GUARD_MARKER,
            method_header: TYPING_METHOD,
            expected_total_calls: 1,
            parameter_slots: 2,
            required_locals: 1,
            instructions: concat!(
                "    # FOTOK_PRIVACY_HIDE_TYPING\n",
                "    invoke-static {}, Ldev/fotok/bridge/FoTokPrivacy;->hideTyping()Z\n\n",
                "    move-result v0\n\n",
                "    if-eqz v0, :fotok_privacy_typing_continue\n\n",
                "    return-void\n\n",
                "    :fotok_privacy_typing_continue\n\n",
            ),
        },
    )
}

fn patch_activity_status_fetcher(content: &str) -> TransformResult<'_> {
    require_anchor(content, ".implements LX/0IZ6;", "activity-fetch interface")?;
    require_anchor(
        content,
        ".field public final LIZ:LX/0COs;",
        "activity-fetch API field",
    )?;

    let method_bounds = exact_method_bounds(content, ACTIVITY_FETCH_METHOD)?;
    let method = &content[method_bounds.0..method_bounds.1];
    require_anchor(
        method,
        ACTIVITY_FETCH_NETWORK_CALL,
        "activity-fetch network call",
    )?;
    require_anchor(method, "\"regular_fetch\"", "activity-fetch regular scene")?;

    patch_method_entry(
        content,
        method_bounds,
        GuardSpec {
            bridge_call: ACTIVITY_GUARD_CALL,
            label: ACTIVITY_FETCH_GUARD_LABEL,
            marker: ACTIVITY_FETCH_GUARD_MARKER,
            method_header: ACTIVITY_FETCH_METHOD,
            expected_total_calls: 1,
            parameter_slots: 5,
            required_locals: 1,
            instructions: concat!(
                "    # FOTOK_PRIVACY_HIDE_ACTIVITY_FETCH_REPORT\n",
                "    invoke-static {}, Ldev/fotok/bridge/FoTokPrivacy;->hideActivityStatus()Z\n\n",
                "    move-result v0\n\n",
                "    if-eqz v0, :fotok_privacy_activity_fetch_continue\n\n",
                "    const/4 v0, 0x0\n\n",
                "    move/from16 p3, v0\n\n",
                "    :fotok_privacy_activity_fetch_continue\n\n",
            ),
        },
    )
}

fn patch_activity_status_service(content: &str) -> TransformResult<'_> {
    require_anchor(
        content,
        ".implements Lcom/ss/android/ugc/aweme/im/activity/status/sdk/api/ActivityStatusService;",
        "activity-status service interface",
    )?;

    let method_bounds = exact_method_bounds(content, ACTIVITY_SERVICE_METHOD)?;
    let method = &content[method_bounds.0..method_bounds.1];
    require_anchor(
        method,
        "invoke-virtual {v4, p2}, LX/0CLg;->LJFF(LX/0COX;)V",
        "activity-status service activation",
    )?;
    require_anchor(
        method,
        "new-instance v1, LX/0COl;",
        "activity-status report poller",
    )?;
    require_anchor(
        method,
        "const-string v0, \"activate service(\"",
        "activity-status activation log",
    )?;

    patch_method_entry(
        content,
        method_bounds,
        GuardSpec {
            bridge_call: ACTIVITY_GUARD_CALL,
            label: ACTIVITY_SERVICE_GUARD_LABEL,
            marker: ACTIVITY_SERVICE_GUARD_MARKER,
            method_header: ACTIVITY_SERVICE_METHOD,
            expected_total_calls: 1,
            parameter_slots: 3,
            required_locals: 1,
            instructions: concat!(
                "    # FOTOK_PRIVACY_ACTIVITY_FETCH_ONLY\n",
                "    invoke-static {}, Ldev/fotok/bridge/FoTokPrivacy;->hideActivityStatus()Z\n\n",
                "    move-result v0\n\n",
                "    if-eqz v0, :fotok_privacy_activity_fetch_only_continue\n\n",
                "    sget-object p2, LX/0COX;->FETCH:LX/0COX;\n\n",
                "    :fotok_privacy_activity_fetch_only_continue\n\n",
            ),
        },
    )
}

fn patch_activity_status_reporter(content: &str) -> TransformResult<'_> {
    require_anchor(content, ".implements LX/0COq;", "activity-status interface")?;
    require_anchor(
        content,
        ".field public final LIZ:LX/0COs;",
        "activity-status API field",
    )?;

    let method_bounds = exact_method_bounds(content, ACTIVITY_METHOD)?;
    let method = &content[method_bounds.0..method_bounds.1];
    for event in [
        "\"app_launch\"",
        "\"enter_foreground\"",
        "\"enter_background\"",
        "\"app_kill\"",
    ] {
        require_anchor(method, event, "activity-status event mapping")?;
    }
    require_anchor(method, ACTIVITY_REPORT_CALL, "activity-status report call")?;
    require_anchor(
        method,
        ACTIVITY_RESULT_CONSTRUCTOR,
        "activity-status result constructor",
    )?;

    let network_method_bounds = exact_method_bounds(content, ACTIVITY_NETWORK_METHOD)?;
    let network_method = &content[network_method_bounds.0..network_method_bounds.1];
    require_anchor(
        network_method,
        ACTIVITY_NETWORK_REPORT_CALL,
        "activity-status network report call",
    )?;

    let (patched, entry_replacements) = patch_method_entry(
        content,
        method_bounds,
        GuardSpec {
            bridge_call: ACTIVITY_GUARD_CALL,
            label: ACTIVITY_GUARD_LABEL,
            marker: ACTIVITY_GUARD_MARKER,
            method_header: ACTIVITY_METHOD,
            expected_total_calls: 2,
            parameter_slots: 4,
            required_locals: 1,
            instructions: concat!(
                "    # FOTOK_PRIVACY_HIDE_ACTIVITY_STATUS\n",
                "    invoke-static {}, Ldev/fotok/bridge/FoTokPrivacy;->hideActivityStatus()Z\n\n",
                "    move-result v0\n\n",
                "    if-eqz v0, :fotok_privacy_activity_status_continue\n\n",
                "    new-instance v0, LX/0CwS;\n\n",
                "    invoke-direct {v0}, LX/0CwS;-><init>()V\n\n",
                "    return-object v0\n\n",
                "    :fotok_privacy_activity_status_continue\n\n",
            ),
        },
    )?;

    let network_method_bounds = exact_method_bounds(&patched, ACTIVITY_NETWORK_METHOD)?;
    super::chain_patch((patched, entry_replacements), |text| {
        patch_method_entry(
            text,
            network_method_bounds,
            GuardSpec {
                bridge_call: ACTIVITY_GUARD_CALL,
                label: ACTIVITY_NETWORK_GUARD_LABEL,
                marker: ACTIVITY_NETWORK_GUARD_MARKER,
                method_header: ACTIVITY_NETWORK_METHOD,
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
        )
    })
}

fn patch_single_read_receipt_sender(content: &str) -> TransformResult<'_> {
    require_anchor(
        content,
        ".field public final LIZ:LX/0BOS;",
        "single read-receipt API field",
    )?;
    require_anchor(
        content,
        ".field public final LIZIZ:LX/0BKX;",
        "single read-receipt context field",
    )?;

    let method_bounds = exact_method_bounds(content, READ_SINGLE_METHOD)?;
    let method = &content[method_bounds.0..method_bounds.1];
    require_anchor(
        method,
        "const-string v4, \"MarkConversationReadUseCase\"",
        "single read-receipt use case",
    )?;
    require_anchor(
        method,
        READ_NETWORK_CALL,
        "single read-receipt network call",
    )?;
    require_anchor(
        method,
        concat!(
            "invoke-direct {v5, v6, v2, v0, v1}, LX/0bir;-><init>(Z",
            "Ljava/lang/String;ILjava/lang/Exception;)V"
        ),
        "single read-receipt success result",
    )?;

    patch_method_entry(
        content,
        method_bounds,
        GuardSpec {
            bridge_call: READ_SINGLE_GUARD_CALL,
            label: READ_SINGLE_GUARD_LABEL,
            marker: READ_SINGLE_GUARD_MARKER,
            method_header: READ_SINGLE_METHOD,
            expected_total_calls: 1,
            parameter_slots: 3,
            required_locals: 5,
            instructions: concat!(
                "    # FOTOK_PRIVACY_HIDE_SINGLE_READ_RECEIPTS\n",
                "    invoke-static {}, Ldev/fotok/bridge/FoTokPrivacy;->hideReadReceipts()Z\n\n",
                "    move-result v0\n\n",
                "    if-eqz v0, :fotok_privacy_single_read_continue\n\n",
                "    new-instance v0, LX/0bir;\n\n",
                "    const/4 v1, 0x1\n\n",
                "    const-string v2, \"\"\n\n",
                "    const/16 v3, -0x3f6\n\n",
                "    const/4 v4, 0x0\n\n",
                "    invoke-direct {v0, v1, v2, v3, v4}, LX/0bir;-><init>(ZLjava/lang/String;ILjava/lang/Exception;)V\n\n",
                "    return-object v0\n\n",
                "    :fotok_privacy_single_read_continue\n\n",
            ),
        },
    )
}

fn patch_batch_read_receipt_sender(content: &str) -> TransformResult<'_> {
    require_anchor(
        content,
        ".field public final LIZLLL:I",
        "batch read-receipt command field",
    )?;
    require_anchor(
        content,
        "LX/0Beo;->BATCH_MARK_CONVERSATION_READ:LX/0Beo;",
        "batch read-receipt command",
    )?;

    let method_bounds = exact_method_bounds(content, READ_BATCH_METHOD)?;
    let method = &content[method_bounds.0..method_bounds.1];
    require_anchor(
        method,
        concat!(
            "invoke-virtual {v11}, LX/1ISw;->LIZIZ()",
            "Lcom/bytedance/im/core/proto/BatchMarkConversationReadRequestBody;"
        ),
        "batch read-receipt request body",
    )?;
    require_anchor(method, READ_NETWORK_CALL, "batch read-receipt network call")?;

    patch_method_entry(
        content,
        method_bounds,
        GuardSpec {
            bridge_call: READ_BATCH_GUARD_CALL,
            label: READ_BATCH_GUARD_LABEL,
            marker: READ_BATCH_GUARD_MARKER,
            method_header: READ_BATCH_METHOD,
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
    )
}

fn patch_legacy_read_receipt_sender(content: &str) -> TransformResult<'_> {
    require_anchor(
        content,
        ".super LX/0BzU;",
        "legacy read-receipt handler superclass",
    )?;
    require_anchor(
        content,
        "LX/0Beo;->MARK_CONVERSATION_READ_V3:LX/0Beo;",
        "legacy read-receipt command",
    )?;

    let method_bounds = exact_method_bounds(content, READ_LEGACY_METHOD)?;
    let method = &content[method_bounds.0..method_bounds.1];
    require_anchor(
        method,
        "LX/0C7k;->LJIJJ:Lcom/bytedance/im/core/proto/MarkConversationReadRequestBody;",
        "legacy read-receipt request body",
    )?;
    require_anchor(
        method,
        "LX/0BzU;->LJIIIZ(ILcom/bytedance/im/core/proto/RequestBody;",
        "legacy read-receipt network call",
    )?;

    patch_method_entry(
        content,
        method_bounds,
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
    )
}

fn patch_method_entry(
    content: &str,
    method_bounds: (usize, usize),
    spec: GuardSpec,
) -> TransformResult<'_> {
    let method = &content[method_bounds.0..method_bounds.1];
    let method_call_count = method.matches(spec.bridge_call).count();
    let total_call_count = content.matches(spec.bridge_call).count();
    let marker_count = content.matches(spec.marker).count();
    let label_count = content.matches(spec.label).count();

    if method_call_count == 1 && total_call_count <= spec.expected_total_calls {
        if marker_count > 1 || !matches!(label_count, 0 | 2) {
            bail!(
                "{} contains {marker_count} privacy markers and {label_count} labels",
                spec.method_header,
            );
        }
        return Ok((content.into(), 0));
    }
    if method_call_count != 0
        || total_call_count >= spec.expected_total_calls
        || marker_count != 0
        || label_count != 0
    {
        bail!(
            "{} contains a partial or misplaced privacy guard",
            spec.method_header
        );
    }

    let register_pattern =
        Regex::new(r"(?m)^[ \t]*\.(?P<kind>registers|locals)[ \t]+(?P<count>\d+)[ \t]*$")?;
    let register_captures = register_pattern.captures_iter(method).collect::<Vec<_>>();
    if register_captures.len() != 1 {
        bail!(
            "{} contains {} register directives, expected 1",
            spec.method_header,
            register_captures.len()
        );
    }
    let captures = &register_captures[0];
    let directive = captures.get(0).expect("register directive");
    let kind = captures
        .name("kind")
        .expect("register directive kind")
        .as_str();
    let count = captures
        .name("count")
        .expect("register count")
        .as_str()
        .parse::<usize>()?;
    let available_locals = if kind == "locals" {
        count
    } else {
        count.checked_sub(spec.parameter_slots).ok_or_else(|| {
            anyhow::anyhow!(
                "{} declares fewer registers than parameter slots",
                spec.method_header
            )
        })?
    };
    if available_locals < spec.required_locals {
        bail!(
            "{} has {available_locals} locals, needs {}",
            spec.method_header,
            spec.required_locals
        );
    }

    let insertion_in_method = entry_insertion_offset(method, directive.end())?;
    let insertion = method_bounds.0 + insertion_in_method;
    let mut patched = String::with_capacity(content.len() + spec.instructions.len());
    patched.push_str(&content[..insertion]);
    patched.push_str(spec.instructions);
    patched.push_str(&content[insertion..]);
    Ok((patched.into(), 1))
}

fn exact_method_bounds(content: &str, method_header: &str) -> Result<(usize, usize)> {
    let pattern = Regex::new(&format!(
        r"(?ms)^{}[ \t]*\r?\n.*?^\.end method[ \t]*$",
        regex::escape(method_header)
    ))?;
    let matches = pattern.find_iter(content).collect::<Vec<_>>();
    if matches.len() != 1 {
        bail!(
            "privacy target {method_header} matched {} times, expected 1",
            matches.len()
        );
    }
    Ok((matches[0].start(), matches[0].end()))
}

fn entry_insertion_offset(method: &str, register_end: usize) -> Result<usize> {
    let mut cursor = consume_line_break(method, register_end);

    loop {
        let Some((line_end, next_line)) = line_bounds(method, cursor) else {
            bail!("privacy target method has no executable body");
        };
        let line = &method[cursor..line_end];
        let trimmed = line.trim();
        if trimmed.is_empty() {
            cursor = next_line;
            continue;
        }
        if trimmed.starts_with(".param ") || trimmed == ".end param" {
            cursor = next_line;
            continue;
        }
        if trimmed.starts_with(".annotation ") {
            cursor = annotation_end(method, cursor)?;
            continue;
        }
        return Ok(cursor);
    }
}

fn annotation_end(method: &str, mut cursor: usize) -> Result<usize> {
    loop {
        let Some((line_end, next_line)) = line_bounds(method, cursor) else {
            bail!("privacy target method has an unterminated annotation");
        };
        if method[cursor..line_end].trim() == ".end annotation" {
            return Ok(next_line);
        }
        cursor = next_line;
    }
}

fn line_bounds(content: &str, start: usize) -> Option<(usize, usize)> {
    if start >= content.len() {
        return None;
    }
    let relative_end = content[start..].find('\n');
    match relative_end {
        Some(relative_end) => {
            let end = start + relative_end;
            Some((end, end + 1))
        }
        None => Some((content.len(), content.len())),
    }
}

fn consume_line_break(content: &str, start: usize) -> usize {
    if content[start..].starts_with("\r\n") {
        start + 2
    } else if content[start..].starts_with('\n') {
        start + 1
    } else {
        start
    }
}

fn require_anchor(content: &str, anchor: &str, name: &str) -> Result<()> {
    let count = content.matches(anchor).count();
    if count != 1 {
        bail!("privacy target {name} matched {count} times, expected 1");
    }
    Ok(())
}
