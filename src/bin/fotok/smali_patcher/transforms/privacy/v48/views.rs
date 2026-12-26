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
    patch_profile_layout(content, crate::class_profile::tiktok_version() == "48.4.2")
}

fn patch_profile_layout(content: &str, updated: bool) -> TransformResult<'_> {
    require_anchor(
        content,
        ".super Lcom/ss/android/ugc/aweme/standard/vm/IProfilePlatformVM;",
        "profile superclass",
    )?;
    let (header, report, register, expected, target, field) = if updated {
        (
            concat!(
                ".method public final Xb3(Ljava/lang/String;",
                "Lcom/ss/android/ugc/profile/platform/base/data/ProfileUser;LX/0LdI;",
                "Lcom/ss/android/ugc/aweme/profile/model/User;Ljava/lang/String;)V"
            ),
            concat!(
                "Lcom/ss/android/ugc/profile/business/ci/viewer/api/ProfileViewerApiService;",
                "->reportView(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)LX/03Ay;"
            ),
            "v10",
            "v1",
            ":cond_1ca",
            "LX/19n0;->LIZ:LX/035B;",
        )
    } else {
        (
            PROFILE_METHOD_V48,
            PROFILE_REPORT_CALL_V48,
            "v7",
            "v2",
            ":cond_1cb",
            "LX/1E2r;->LIZ:LX/02px;",
        )
    };
    let (start, end) = exact_method_bounds(content, header)?;
    let method = &content[start..end];
    require_anchor(method, report, "profile view network call")?;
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
        bail!("{header} contains a partial or misplaced privacy guard");
    }

    let branch = format!("    if-ne {register}, {expected}, {target}");
    let load = format!("    sget-object {register}, {field}");
    let anchor = format!("{branch}\n\n{load}");
    require_anchor(method, &anchor, "profile report insertion point")?;
    require_anchor(
        method,
        &format!("    {target}\n"),
        "profile local continuation",
    )?;
    let replacement = format!(
        "{branch}\n\n    invoke-static {{}}, {PROFILE_GUARD_CALL}\n\n    move-result {register}\n\n    if-nez {register}, {target}\n\n{load}"
    );
    let patched_method = method.replacen(&anchor, &replacement, 1);
    Ok((
        format!("{}{}{}", &content[..start], patched_method, &content[end..]).into(),
        1,
    ))
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn profile_4842_preserves_local_continuation_and_rejects_mismatches() {
        let source = r#".super Lcom/ss/android/ugc/aweme/standard/vm/IProfilePlatformVM;
.method public final Xb3(Ljava/lang/String;Lcom/ss/android/ugc/profile/platform/base/data/ProfileUser;LX/0LdI;Lcom/ss/android/ugc/aweme/profile/model/User;Ljava/lang/String;)V
    .registers 20
    const-string v10, "profile_view_history"
    if-ne v10, v1, :cond_1ca

    sget-object v10, LX/19n0;->LIZ:LX/035B;
    invoke-virtual {v10, v9, v8, v11}, Lcom/ss/android/ugc/profile/business/ci/viewer/api/ProfileViewerApiService;->reportView(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)LX/03Ay;
    :cond_1ca
    return-void
.end method
"#;
        let (patched, count) = patch_profile_layout(source, true).unwrap();
        assert_eq!(count, 1);
        assert!(patched.contains("move-result v10\n\n    if-nez v10, :cond_1ca"));
        assert!(patched.ends_with(source.split_once("    sget-object").unwrap().1));
        assert_eq!(patch_profile_layout(&patched, true).unwrap().1, 0);
        assert!(patch_profile_layout(source, false).is_err());
        assert!(patch_profile_layout(&source.replace("reportView", "unknown"), true).is_err());
    }
}
