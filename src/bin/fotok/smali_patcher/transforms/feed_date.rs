use super::TransformResult;
use anyhow::{Context, ensure};

const HOST: &str = concat!(
    ".class public final Lcom/ss/android/ugc/aweme/feed/assem/videoauthorinfo/",
    "VideoAuthorInfoVM;"
);
const METHOD: &str = ".method public final paramSync2StateAccept(";
const PARAMS: &str = concat!(
    "invoke-virtual {v7}, Lcom/ss/android/ugc/aweme/feed/model/VideoItemParams;->",
    "getAweme()Lcom/ss/android/ugc/aweme/feed/model/Aweme;\n\n",
    "    move-result-object v1\n\n",
    "    iget-object v10, v7, Lcom/ss/android/ugc/aweme/feed/model/VideoItemParams;",
    "->mEventType:Ljava/lang/String;"
);
const LABEL_SELECTION: &str = "    const-string/jumbo v0, \"show_play_count\"";
const STATE: &str = concat!(
    "    :goto_91\n",
    "    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;"
);
const CONSTRUCTOR: &str = concat!(
    "invoke-direct/range {v13 .. v18}, LX/08JN;-><init>(",
    "Ljava/lang/String;IILkotlin/Pair;Ljava/lang/String;)V"
);
// The original code overwrites v0 at LABEL_SELECTION. v18 is the native postTimeText.
const HOOK: &str = concat!(
    "    invoke-static {v10, v1}, Ldev/fotok/bridge/FoTokFeedDate;->label(",
    "Ljava/lang/String;Lcom/ss/android/ugc/aweme/feed/model/Aweme;)Ljava/lang/String;\n",
    "    move-result-object v0\n",
    "    if-eqz v0, :fotok_stock_post_time\n",
    "    move-object/from16 v18, v0\n",
    "    goto/16 :goto_91\n",
    "    :fotok_stock_post_time\n"
);

pub(super) fn patch(content: &str) -> TransformResult<'_> {
    if !content.starts_with(HOST) {
        return Ok((content.into(), 0));
    }
    patch_author_state(content, crate::class_profile::tiktok_version())
}

pub(in crate::smali_patcher) fn author_layout(
    version: &str,
) -> Option<(&'static str, &'static str)> {
    match version {
        "48.0.4" => Some((":goto_91", "LX/08JN;")),
        "48.4.2" => Some((":goto_90", "LX/0994;")),
        _ => None,
    }
}

fn patch_author_state<'a>(content: &'a str, version: &str) -> TransformResult<'a> {
    let Some((target, class)) = author_layout(version) else {
        return Ok((content.into(), 0));
    };
    let state = STATE.replace(":goto_91", target);
    let constructor = CONSTRUCTOR.replace("LX/08JN;", class);
    let hook = HOOK.replace(":goto_91", target);
    let (_, body) = content
        .split_once(METHOD)
        .context("missing author state method")?;
    let (body, _) = body
        .split_once(".end method")
        .context("unterminated author state")?;
    let (before, _) = body
        .split_once(LABEL_SELECTION)
        .context("missing feed label selection")?;
    let patched = before.ends_with(&hook);
    ensure!(
        before.contains(PARAMS)
            && before.contains(&state)
            && before.contains(&constructor)
            && content.matches(LABEL_SELECTION).count() == 1
            && content.matches("FoTokFeedDate;->label(").count() == usize::from(patched)
            && content.matches(":fotok_stock_post_time").count() == 2 * usize::from(patched),
        "unexpected feed author state layout"
    );
    if patched {
        return Ok((content.into(), 0));
    }
    let replacement = format!("{hook}{LABEL_SELECTION}");
    Ok((content.replacen(LABEL_SELECTION, &replacement, 1).into(), 1))
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn feed_date_settings_require_a_known_author_layout() {
        assert!(author_layout("48.4.2").is_some());
        assert!(author_layout("48.0.4").is_some());
        assert!(author_layout("47.1.3").is_none());
        assert!(author_layout("unknown").is_none());
    }

    #[test]
    fn feed_date_uses_the_4842_author_state() {
        let source = format!(
            "{HOST}\n{METHOD}...)V\n    {PARAMS}\n{STATE}\n    {CONSTRUCTOR}\n{LABEL_SELECTION}\n.end method"
        )
        .replace(":goto_91", ":goto_90")
        .replace("LX/08JN;", "LX/0994;");
        let (patched, count) = patch_author_state(&source, "48.4.2").unwrap();
        assert_eq!(count, 1);
        assert!(patched.contains("move-object/from16 v18, v0\n    goto/16 :goto_90"));
        assert_eq!(patch_author_state(&patched, "48.4.2").unwrap().1, 0);
        assert!(patch_author_state(&source, "48.0.4").is_err());
        assert!(patch_author_state(&source.replace("0994", "08JN"), "48.4.2").is_err());
    }

    #[test]
    fn feed_date_keeps_native_fallback_and_rejects_an_incompatible_state() {
        fn patch_author_state(source: &str) -> TransformResult<'_> {
            super::patch_author_state(source, "48.0.4")
        }
        let source = format!(
            "{HOST}\n{METHOD}...)V\n    {PARAMS}\n{STATE}\n    {CONSTRUCTOR}\n{LABEL_SELECTION}\n.end method"
        );
        let (patched, count) = patch_author_state(&source).unwrap();
        assert_eq!(count, 1);
        assert!(patched.contains("move-object/from16 v18, v0\n    goto/16 :goto_91"));
        assert!(patched.contains(&format!(":fotok_stock_post_time\n{LABEL_SELECTION}")));
        assert_eq!(patch_author_state(&patched).unwrap().1, 0);
        assert!(patch_author_state(&source.replace("v10, v7", "v2, v7")).is_err());
        assert!(patch_author_state(&source.replace("v13 .. v18", "v13 .. v17")).is_err());
        assert!(patch_author_state(&patched.replace("goto/16 :goto_91", "nop")).is_err());
    }
}
