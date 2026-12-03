use super::*;

#[test]
fn standard_pipeline_preserves_transform_order() {
    let pipeline = PatchPipeline::standard();
    let names = pipeline
        .transforms
        .iter()
        .map(|transform| transform.name())
        .collect::<Vec<_>>();

    assert_eq!(
        names,
        [
            "baseline regex rules",
            "respect system brightness",
            "remove obsolete stats hooks",
            "override count getters",
            "format zero feed counts",
            "add settings entry",
            "apply experiment overrides",
            "show all chat bubbles",
            "attach avatar download on the avatar activities",
            "restore own-profile editor navigation",
            "select Camera2 for recording",
            "apply Camera2 quality to every recorder path",
            "enable hold-and-slide 2x lock",
            "remember playback speed",
            "open external links directly",
            "extend offline limits",
            "disable save-local watermarks",
            "disable watermark ability",
            "select clean download source",
            "add media download actions",
            "install HTTP logger",
            "select original comment image",
            "remove comment image text overlay",
            "disable comment image watermark",
            "install WebSocket logger",
            "install privacy guards",
            "disable screen capture detection",
            "apply Google login fix",
            "guard missing inner-push string",
            "add RSS fallback conversations",
            "add RSS sessions",
            "add RSS session snapshot",
            "install RSS inbox bridge",
            "attach RSS inbox row",
            "add FoTok support menu",
            "enable group chats",
            "restore block-user toast",
            "add FoTok Compose version footer",
            "filter comment lists",
            "format comment timestamps",
            "filter feed lists",
            "hide popular search queries",
            "hide typing sticker suggestions",
            "filter notification likes",
            "tint like-state drawables",
            "tint comment-like widget",
            "remove clipboard attribution",
            "tint inbox and follow badges",
            "tint like animation",
            "add profile UID action",
            "add chat UID title",
            "remove streak loading dialog",
            "forward streak parameters",
            "disable Tako feed icon",
            "start RSS scheduler",
            "bind streak session",
            "register RSS fake messages",
            "show RSS fake messages",
            "add native JSON actions",
            "capture message media info",
            "capture message JSON",
            "restore recalled direct messages",
            "enable sticker quick save",
            "add sticker download action",
            "bypass sticker moderation",
            "add unified sticker sheet download",
            "add FoTok version footer",
        ]
    );
}

#[test]
fn pipeline_discards_candidate_when_transform_reports_no_replacements() {
    fn uncounted_change(_: &str) -> Result<(String, usize)> {
        Ok(("must not survive".to_owned(), 0))
    }

    fn counted_change(content: &str) -> Result<(String, usize)> {
        Ok((format!("{content} patched"), 1))
    }

    let pipeline = PatchPipeline {
        transforms: vec![
            transform("uncounted change", uncounted_change),
            transform("counted change", counted_change),
        ],
    };

    let outcome = pipeline.apply("original").expect("apply test pipeline");

    assert_eq!(outcome.content, "original patched");
    assert_eq!(outcome.replacements, 1);
}
