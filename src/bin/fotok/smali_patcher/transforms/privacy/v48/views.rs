use super::*;
use crate::smali_patcher::transforms::TransformResult;

const STORY_API_METHOD: &str =
    ".method public reportStoryViewed(Ljava/lang/String;Ljava/lang/String;)LX/074S;";
const STORY_API_LABEL: &str = ":fotok_privacy_story_network_continue";
const STORY_API_MARKER: &str = "# FOTOK_PRIVACY_HIDE_STORY_NETWORK";
const PROFILE_METHOD_V48: &str = concat!(
    ".method public final wa3(Ljava/lang/String;",
    "Lcom/ss/android/ugc/profile/platform/base/data/ProfileUser;LX/0OYJ;",
    "Lcom/ss/android/ugc/aweme/profile/model/User;Ljava/lang/String;)V"
);
const PROFILE_REPORT_CALL_V48: &str = concat!(
    "Lcom/ss/android/ugc/profile/business/ci/viewer/api/ProfileViewerApiService;",
    "->reportView(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)LX/03BG;"
);

pub(super) fn patch_story(content: &str) -> TransformResult<'_> {
    require_anchor(
        content,
        ".implements Lcom/ss/android/ugc/aweme/story/api/IStoryApi;",
        "48.0.4 story API interface",
    )?;
    patch_guard(
        content,
        GuardSpec {
            bridge_call: STORY_GUARD_CALL,
            label: STORY_API_LABEL,
            marker: STORY_API_MARKER,
            method_header: STORY_API_METHOD,
            expected_total_calls: 1,
            parameter_slots: 3,
            required_locals: 1,
            instructions: concat!(
                "    invoke-static {}, Ldev/fotok/bridge/FoTokPrivacy;->hideStoryViews()Z\n\n",
                "    move-result v0\n\n",
                "    if-eqz v0, :fotok_privacy_story_network_continue\n\n",
                "    new-instance v0, Lcom/ss/android/ugc/aweme/base/api/BaseResponse;\n\n",
                "    invoke-direct {v0}, Lcom/ss/android/ugc/aweme/base/api/BaseResponse;-><init>()V\n\n",
                "    invoke-static {v0}, LX/074S;->LJIL(Ljava/lang/Object;)LX/1Ryt;\n\n",
                "    move-result-object v0\n\n",
                "    return-object v0\n\n",
                "    :fotok_privacy_story_network_continue\n\n",
            ),
        },
        &[
            ("\"/tiktok/story/view/report/v1\"", "story view endpoint"),
            (
                "Lcom/ss/android/ugc/aweme/story/api/IStoryApi;->reportStoryViewed(Ljava/lang/String;Ljava/lang/String;)LX/074S;",
                "story view network call",
            ),
        ],
    )
}

pub(super) fn patch_profile(content: &str) -> TransformResult<'_> {
    require_anchor(
        content,
        ".super Lcom/ss/android/ugc/aweme/standard/vm/IProfilePlatformVM;",
        "48.0.4 profile superclass",
    )?;
    let (start, end) = exact_method_bounds(content, PROFILE_METHOD_V48)?;
    let method = &content[start..end];
    require_anchor(method, PROFILE_REPORT_CALL_V48, "profile view network call")?;
    require_anchor(
        method,
        "\"profile_view_history\"",
        "profile history preference",
    )?;

    let calls = content.matches(PROFILE_GUARD_CALL).count();
    let markers = content.matches(PROFILE_GUARD_MARKER).count();
    if calls == 1 && method.contains(PROFILE_GUARD_CALL) && markers <= 1 {
        return Ok((content.into(), 0));
    }
    if calls != 0 || markers != 0 {
        bail!("{PROFILE_METHOD_V48} contains a partial or misplaced privacy guard");
    }

    let anchor = concat!(
        "    if-ne v7, v2, :cond_1cb\n\n",
        "    sget-object v7, LX/1E2r;->LIZ:LX/02px;"
    );
    require_anchor(method, anchor, "profile report insertion point")?;
    require_anchor(method, "    :cond_1cb\n", "profile local continuation")?;
    let replacement = concat!(
        "    if-ne v7, v2, :cond_1cb\n\n",
        "    invoke-static {}, Ldev/fotok/bridge/FoTokPrivacy;->hideProfileViews()Z\n\n",
        "    move-result v7\n\n",
        "    if-nez v7, :cond_1cb\n\n",
        "    sget-object v7, LX/1E2r;->LIZ:LX/02px;"
    );
    let patched_method = method.replacen(anchor, replacement, 1);
    Ok((
        format!("{}{}{}", &content[..start], patched_method, &content[end..]).into(),
        1,
    ))
}
