use crate::smali_patcher::transforms::TransformResult;
use anyhow::{Result, bail};
use regex::{Captures, Regex};

const MEDIA_ACTION_MARKER: &str = "FOTOK_MEDIA_ACTIONS";
const MEDIA_ACTION_CLASS: &str = "LX/0IIu;";
const MEDIA_ACTION_ICON_WHITELIST_CLASS: &str = "LX/0IFS;";
const MEDIA_ACTION_ICON_WHITELIST_MARKER: &str = "fotokMediaIconWhitelist";
const MEDIA_LONG_PRESS_CLASS: &str = "LX/17TG;";
pub(in crate::smali_patcher) const MEDIA_LONG_PRESS_MENU_CALL: &str = concat!(
    "Ldev/fotok/bridge/FoTokMediaLongPressMenu;->appendActions(",
    "Ljava/util/List;LX/17BT;LX/17Bg;",
    "Lcom/ss/android/ugc/aweme/feed/model/Aweme;)V"
);
const MEDIA_SHARE_BUILDER_CLASS: &str = "LX/0IDD;";
const MEDIA_SHARE_STOCK_METHOD: &str = "fotokBuildStockActions";
const MEDIA_SHARE_MODEL_CLASS: &str = "LX/0IKP;";
pub(in crate::smali_patcher) const MEDIA_SHARE_MODEL_RESTORE_CALL: &str = concat!(
    "Ldev/fotok/bridge/FoTokMediaShareActions;->restoreFilteredActions(",
    "LX/0IKP;LX/0ICw;)V"
);

pub(in crate::smali_patcher) fn patch_fotok_watermark_ability(
    content: &str,
) -> TransformResult<'_> {
    if !content.contains("WaterMarkAbilityProtocol") {
        return Ok((content.into(), 0));
    }

    let mut patched = content.to_string();
    let mut replacements = 0usize;

    let pattern = Regex::new(
        r#"(?s)\.method public final (LJFF|LJIILIIL)\(\)Z\s*\.registers\s+\d+.*?\.end method"#,
    )?;
    patched = pattern
        .replace_all(&patched, |captures: &Captures<'_>| {
            replacements += 1;
            let method_name = captures.get(1).expect("method name").as_str();
            format!(
                ".method public final {method_name}()Z\n    .locals 1\n\n    const/4 v0, 0x0\n\n    return v0\n.end method"
            )
        })
        .to_string();

    if content.contains("DefaultWaterMarkAbilityProtocol") {
        for method_name in ["LIZJ", "LJFF", "LJIIJ", "LJIIJJI"] {
            let method_pattern = Regex::new(&format!(
                r#"(?s)(\.method public final {method_name}\([^)]*\)V)\s*\.registers\s+\d+.*?\.end method"#
            ))?;
            patched = method_pattern
                .replace_all(&patched, |captures: &Captures<'_>| {
                    replacements += 1;
                    let header = captures.get(1).expect("method header").as_str();
                    format!("{header}\n    .locals 0\n\n    return-void\n.end method")
                })
                .to_string();
        }
    }

    if content.contains("AwemeVideoWaterMarkAbilityProtocol") {
        let bool_pattern = Regex::new(
            r#"(?s)\.method public final (LJI|LJII|LJIIIIZZ|LJIIIZ)\(\)Z\s*\.registers\s+\d+.*?\.end method"#,
        )?;
        patched = bool_pattern
            .replace_all(&patched, |captures: &Captures<'_>| {
                replacements += 1;
                let method_name = captures.get(1).expect("method name").as_str();
                format!(
                    ".method public final {method_name}()Z\n    .locals 1\n\n    const/4 v0, 0x0\n\n    return v0\n.end method"
                )
            })
            .to_string();

        let pair_pattern = Regex::new(
            r#"(?s)\.method public final LIZLLL\(\)Landroid/util/Pair;\s*\.registers\s+\d+.*?\.end method"#,
        )?;
        patched = pair_pattern
            .replace_all(&patched, |_: &Captures<'_>| {
                replacements += 1;
                ".method public final LIZLLL()Landroid/util/Pair;\n    .registers 4\n\n    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;\n\n    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;\n\n    move-result-object v1\n\n    new-instance v2, Landroid/util/Pair;\n\n    invoke-direct {v2, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V\n\n    return-object v2\n.end method".to_string()
            })
            .to_string();
    }

    if replacements == 0 {
        return Ok((content.into(), 0));
    }

    Ok((patched.into(), replacements))
}

pub(in crate::smali_patcher) fn patch_fotok_aweme_download_source_selector(
    content: &str,
) -> TransformResult<'_> {
    if !content.contains("tag_no_water") || !content.contains("getDownloadNoWatermarkAddr") {
        return Ok((content.into(), 0));
    }

    let class_pattern = Regex::new(r#"(?m)^\.class [^\n]* (?P<class>LX/[^;]+;)"#)?;
    let Some(class_captures) = class_pattern.captures(content) else {
        return Ok((content.into(), 0));
    };
    let class_descriptor = class_captures
        .name("class")
        .expect("class descriptor")
        .as_str();

    let method_pattern = Regex::new(
        r#"(?s)\.method public final LIZIZ\(Lcom/ss/android/ugc/aweme/feed/model/Aweme;\)V\s*\.registers\s+\d+.*?\.end method"#,
    )?;
    let replacements = method_pattern.find_iter(content).count();
    if replacements == 0 {
        return Ok((content.into(), 0));
    }

    let replacement = format!(
        ".method public final LIZIZ(Lcom/ss/android/ugc/aweme/feed/model/Aweme;)V\n    .locals 1\n\n    const/4 v0, 0x1\n\n    invoke-virtual {{p0, p1, v0}}, {class_descriptor}->LIZ(Lcom/ss/android/ugc/aweme/feed/model/Aweme;Z)V\n\n    return-void\n.end method"
    );
    let patched = method_pattern
        .replace_all(content, replacement.as_str())
        .to_string();

    Ok((patched.into(), replacements))
}

pub(in crate::smali_patcher) fn patch_fotok_media_download_actions(
    content: &str,
) -> TransformResult<'_> {
    if content.contains(&format!(
        ".class public final {MEDIA_ACTION_ICON_WHITELIST_CLASS}"
    )) {
        if !content.contains(".field public static final LIZ:[Ljava/lang/String;")
            || !content.contains("\"live_watch_later\"")
        {
            return Ok((content.into(), 0));
        }
        return patch_media_action_icon_whitelist(content);
    }
    if content.contains(&format!(".class public final {MEDIA_ACTION_CLASS}")) {
        return patch_media_action_class(content);
    }
    if content.contains(&format!(".class public final {MEDIA_SHARE_MODEL_CLASS}"))
        && content.contains(".method public constructor <init>(LX/0ICw;)V")
    {
        return patch_media_share_model(content);
    }
    if content.contains(&format!(".class public final {MEDIA_SHARE_BUILDER_CLASS}"))
        && content.contains("panel_download_bar")
        && content.contains(".method public final LJJ()V")
    {
        return patch_media_share_builder(content);
    }
    if content.contains(&format!(".class public final {MEDIA_LONG_PRESS_CLASS}"))
        && content.contains("panel_download_bar")
        && content.contains(".method public final LIZJ(LX/17Bg;)Ljava/util/List;")
    {
        return patch_media_long_press_builder(content);
    }
    Ok((content.into(), 0))
}

fn patch_media_share_model(content: &str) -> TransformResult<'_> {
    let restore_call_count = content.matches(MEDIA_SHARE_MODEL_RESTORE_CALL).count();
    if restore_call_count == 1 {
        return Ok((content.into(), 0));
    }
    if restore_call_count > 1 {
        bail!("media share model contains {restore_call_count} restore hooks");
    }

    let constructor_pattern = Regex::new(
        r"(?s)(?P<body>\.method public constructor <init>\(LX/0ICw;\)V\n.*?)(?P<exit>    return-void\n\.end method)",
    )?;
    let constructor_count = constructor_pattern.find_iter(content).count();
    if constructor_count != 1 {
        bail!("media share model constructor count is {constructor_count}, expected 1");
    }

    let patched = constructor_pattern
        .replace(content, |captures: &Captures<'_>| {
            format!(
                "{}    # {MEDIA_ACTION_MARKER}: restore actions after TikTok filtering\n    invoke-static {{p0, p1}}, {MEDIA_SHARE_MODEL_RESTORE_CALL}\n\n{}",
                &captures["body"], &captures["exit"]
            )
        })
        .into_owned();
    Ok((patched.into(), 1))
}

fn patch_media_action_icon_whitelist(content: &str) -> TransformResult<'_> {
    let keys = [
        "fotok_download_video",
        "fotok_download_audio",
        "fotok_download_story",
    ];
    let count = keys.iter().filter(|key| content.contains(**key)).count();
    if content.contains(MEDIA_ACTION_ICON_WHITELIST_MARKER) && count == keys.len() {
        return Ok((content.into(), 0));
    }
    if count > 0 || content.contains(MEDIA_ACTION_ICON_WHITELIST_MARKER) {
        bail!("media icon whitelist contains a partial hook");
    }
    let pattern = Regex::new(r"filled-new-array/range \{v0 \.\. v(\d+)\}, \[Ljava/lang/String;")?;
    let capture = pattern
        .captures(content)
        .ok_or_else(|| anyhow::anyhow!("media icon array missing"))?;
    let last: usize = capture[1].parse()?;
    let matched = capture.get(0).unwrap();
    let registers = Regex::new(r"\.registers (\d+)")?;
    let count = registers
        .captures(content)
        .ok_or_else(|| anyhow::anyhow!("media icon registers missing"))?;
    let old: usize = count[1].parse()?;
    let extra = last + 4;
    let mut insertion = String::new();
    for (index, key) in [
        "fotok_download_video",
        "fotok_download_audio",
        "fotok_download_story",
    ]
    .iter()
    .enumerate()
    {
        insertion.push_str(&format!(
            "const-string/jumbo v{}, \"{}\"\n\n    ",
            last + index + 1,
            key
        ));
    }
    insertion.push_str(&format!(
        "filled-new-array/range {{v0 .. v{}}}, [Ljava/lang/String;",
        last + 3
    ));
    let patched=content.replacen(matched.as_str(),&insertion,1)
        .replacen(count.get(0).unwrap().as_str(),&format!(".registers {}",old.max(extra)),1)
        .replacen(".field public static final LIZ:[Ljava/lang/String;", ".field public static fotokMediaIconWhitelist:Z\n\n.field public static final LIZ:[Ljava/lang/String;",1);
    Ok((patched.into(), 3))
}

fn patch_media_action_class(content: &str) -> TransformResult<'_> {
    let updated = crate::class_profile::tiktok_version() == "48.4.2";
    let action = if updated {
        ".method public final LJIJI(Lcom/ss/android/ugc/aweme/share/base/model/BaseSharePackage;Landroid/content/Context;)V"
    } else {
        ".method public final LJIILJJIL(Landroid/content/Context;Lcom/ss/android/ugc/aweme/share/base/model/BaseSharePackage;)V"
    };
    let hook_signals = [
        ".field public fotokMode:I",
        "FoTokMediaDownloader;->showVideo",
        "FoTokMediaDownloader;->downloadAudio",
        "FoTokMediaDownloader;->downloadStory",
        "fotok_download_video",
        "fotok_download_audio",
        "fotok_download_story",
    ];
    let present_signals = hook_signals
        .iter()
        .filter(|signal| content.contains(**signal))
        .count();
    if present_signals == hook_signals.len() {
        return Ok((content.into(), 0));
    }
    if present_signals != 0 || content.contains(MEDIA_ACTION_MARKER) {
        bail!("media action contains a partial FoTok hook");
    }

    for signature in [
        ".method public final LJII()I",
        ".method public final LJIIIIZZ()I",
        action,
        ".method public final LJIJI(Landroid/widget/TextView;)V",
        ".method public final enable()Z",
        ".method public final key()Ljava/lang/String;",
    ] {
        if !content.contains(signature) {
            bail!("media action is missing expected method {signature}");
        }
    }
    let aweme = if updated { "LLJJJIL" } else { "LLJJIJI" };
    if !content.contains(&format!(
        ".field public final {aweme}:Lcom/ss/android/ugc/aweme/feed/model/Aweme;"
    )) {
        bail!("media action is missing its Aweme field");
    }

    let field_anchor = "# direct methods";
    let field_count = content.matches(field_anchor).count();
    if field_count != 1 {
        bail!("media action direct-method anchor count is {field_count}, expected 1");
    }
    let mut patched = content.replacen(
        field_anchor,
        &format!(".field public fotokMode:I\n\n# {MEDIA_ACTION_MARKER}: action\n\n{field_anchor}"),
        1,
    );

    // Reuse the stock icon IDs so the actions keep TikTok's download glyph
    // after raw resources shift in a new release.
    let stock_default_icon = stock_method_icon(content, ".method public final LJII()I")?;
    let stock_video_icon = stock_method_icon(content, ".method public final LJIIIIZZ()I")?;
    patched = replace_method(
        &patched,
        r"\.method public final LJII\(\)I",
        &format!(
            r#".method public final LJII()I
    .registers 3

    iget v0, p0, LX/0IIu;->fotokMode:I

    const/4 v1, 0x2

    if-ne v0, v1, :stock_icon

    const-string v0, "icon_mic_music"

    const v1, {stock_video_icon}

    invoke-static {{v0, v1}}, Ldev/fotok/bridge/FoTokResources;->rawIcon(Ljava/lang/String;I)I

    move-result v0

    return v0

    :stock_icon
    iget-object v0, p0, LX/0IIu;->LLJJJIL:Ljava/lang/Integer;

    if-eqz v0, :default_icon

    invoke-virtual {{v0}}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0

    :default_icon
    const v0, {stock_default_icon}

    return v0
.end method"#
        ),
    )?;
    patched = replace_method(
        &patched,
        r"\.method public final LJIIIIZZ\(\)I",
        &format!(
            r#".method public final LJIIIIZZ()I
    .registers 3

    iget v0, p0, LX/0IIu;->fotokMode:I

    const/4 v1, 0x2

    if-ne v0, v1, :video_icon

    const-string v0, "icon_mic_music"

    const v1, {stock_video_icon}

    invoke-static {{v0, v1}}, Ldev/fotok/bridge/FoTokResources;->rawIcon(Ljava/lang/String;I)I

    move-result v0

    return v0

    :video_icon
    const v0, {stock_video_icon}

    return v0
.end method"#
        ),
    )?;
    patched = replace_method(
        &patched,
        r"\.method public final LJIJI\(Landroid/widget/TextView;\)V",
        r#".method public final LJIJI(Landroid/widget/TextView;)V
    .registers 4

    iget v0, p0, LX/0IIu;->fotokMode:I

    if-eqz v0, :stock_label

    const/4 v1, 0x2

    if-ne v0, v1, :check_story_label

    const-string v0, "Скачать звук"

    goto :set_label

    :check_story_label
    const/4 v1, 0x3

    if-ne v0, v1, :video_label

    const-string v0, "Скачать"

    goto :set_label

    :video_label
    iget-object v0, p0, LX/0IIu;->LLJJIJI:Lcom/ss/android/ugc/aweme/feed/model/Aweme;

    invoke-static {v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->isPhotoPost(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :video_text

    const-string v0, "Скачать фото"

    goto :set_label

    :video_text
    const-string v0, "Скачать видео"

    :set_label
    invoke-static {v0}, Ldev/fotok/bridge/FoTokLanguage;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :stock_label
    invoke-static {p0, p1}, LX/0IVk;->LJ(LX/0IFn;Landroid/widget/TextView;)V

    return-void
.end method"#,
    )?;
    patched = inject_method_entry(
        &patched,
        action,
        r#"    iget v0, p0, LX/0IIu;->fotokMode:I

    const/4 v1, 0x1

    if-ne v0, v1, :fotok_check_audio

    iget-object v0, p0, LX/0IIu;->LLJJIJI:Lcom/ss/android/ugc/aweme/feed/model/Aweme;

    invoke-static {p1, v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->showVideo(Landroid/content/Context;Ljava/lang/Object;)V

    return-void

    :fotok_check_audio
    const/4 v1, 0x2

    if-ne v0, v1, :fotok_check_story

    iget-object v0, p0, LX/0IIu;->LLJJIJI:Lcom/ss/android/ugc/aweme/feed/model/Aweme;

    invoke-static {p1, v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->downloadAudio(Landroid/content/Context;Ljava/lang/Object;)V

    return-void

    :fotok_check_story
    const/4 v1, 0x3

    if-ne v0, v1, :fotok_stock_download

    iget-object v0, p0, LX/0IIu;->LLJJIJI:Lcom/ss/android/ugc/aweme/feed/model/Aweme;

    invoke-static {p1, v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->downloadStory(Landroid/content/Context;Ljava/lang/Object;)V

    return-void

    :fotok_stock_download"#,
    )?;
    patched = inject_method_entry(
        &patched,
        ".method public final enable()Z",
        r#"    iget v0, p0, LX/0IIu;->fotokMode:I

    if-eqz v0, :fotok_stock_enable

    const/4 v0, 0x1

    return v0

    :fotok_stock_enable"#,
    )?;
    patched = replace_method(
        &patched,
        r"\.method public final key\(\)Ljava/lang/String;",
        r#".method public final key()Ljava/lang/String;
    .registers 3

    iget v0, p0, LX/0IIu;->fotokMode:I

    const/4 v1, 0x1

    if-ne v0, v1, :check_audio_key

    const-string v0, "fotok_download_video"

    return-object v0

    :check_audio_key
    const/4 v1, 0x2

    if-ne v0, v1, :check_story_key

    const-string v0, "fotok_download_audio"

    return-object v0

    :check_story_key
    const/4 v1, 0x3

    if-ne v0, v1, :stock_key

    const-string v0, "fotok_download_story"

    return-object v0

    :stock_key
    const-string v0, "save"

    return-object v0
.end method"#,
    )?;

    if updated {
        patched = patched
            .replace(
                "LX/0IIu;->LLJJJIL:Ljava/lang/Integer;",
                "LX/0IIu;->LLJJL:Ljava/lang/Integer;",
            )
            .replace(
                "LX/0IIu;->LLJJIJI:Lcom/ss/android/ugc/aweme/feed/model/Aweme;",
                "LX/0IIu;->LLJJJIL:Lcom/ss/android/ugc/aweme/feed/model/Aweme;",
            )
            .replace(
                "{p1, v0}, Ldev/fotok/bridge/FoTokMediaDownloader;",
                "{p2, v0}, Ldev/fotok/bridge/FoTokMediaDownloader;",
            );
    }
    Ok((patched.into(), 6))
}

fn patch_media_share_builder(content: &str) -> TransformResult<'_> {
    let wrapper_call =
        format!("invoke-direct {{p0}}, {MEDIA_SHARE_BUILDER_CLASS}->{MEDIA_SHARE_STOCK_METHOD}()V");
    let wrapper_method = format!(".method private final {MEDIA_SHARE_STOCK_METHOD}()V");
    if content.contains(&wrapper_call)
        && content.contains(&wrapper_method)
        && content.matches("new-instance v2, LX/0IIu;").count() >= 3
    {
        return Ok((content.into(), 0));
    }

    let download_method_pattern =
        Regex::new(r"(?s)\.method public final LJJ\(\)V\n.*?\.end method")?;
    if download_method_pattern.find(content).is_none() {
        bail!("media share builder is missing LJJ()V");
    }
    let patched_download_method = r#".method public final LJJ()V
    .registers 10

    # {MEDIA_ACTION_MARKER}: share builder
    iget-object v0, p0, LX/0IDD;->LIZIZ:Lcom/ss/android/ugc/aweme/feed/model/Aweme;

    if-eqz v0, :fotok_media_done

    invoke-virtual {v0}, Lcom/ss/android/ugc/aweme/feed/model/Aweme;->getIsTikTokStory()Z

    move-result v1

    if-nez v1, :fotok_story_media

    invoke-static {v0}, LX/08Cc;->LJJIL(Lcom/ss/android/ugc/aweme/feed/model/Aweme;)Z

    move-result v1

    if-nez v1, :fotok_story_media

    # Some photo stories wrap a regular photo Aweme. Detect the story viewer by
    # its event type before falling back to the actions already built by TikTok.
    iget-object v1, p0, LX/0IDD;->LJIIIIZZ:Ljava/lang/String;

    if-eqz v1, :fotok_check_story_actions

    const-string v2, "story"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :fotok_story_media

    :fotok_check_story_actions
    iget-object v1, p0, LX/0IDD;->LJFF:LX/0ICw;

    iget-object v1, v1, LX/0ICw;->LJFF:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :fotok_story_action_loop
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :fotok_regular_media

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LX/0IFn;

    invoke-interface {v2}, LX/0IFn;->key()Ljava/lang/String;

    move-result-object v3

    const-string v4, "mute_their_posts"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->LJFF(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :fotok_story_action_loop

    :fotok_story_media

    new-instance v2, LX/0IIu;

    iget-object v3, p0, LX/0IDD;->LIZLLL:Landroid/app/Activity;

    iget-object v4, p0, LX/0IDD;->LIZIZ:Lcom/ss/android/ugc/aweme/feed/model/Aweme;

    iget-object v5, p0, LX/0IDD;->LJIIIIZZ:Ljava/lang/String;

    const-string v6, "fotok_download"

    iget-object v7, p0, LX/0IDD;->LJIIIZ:Ljava/lang/String;

    const/16 v8, 0x20

    invoke-direct/range {v2 .. v8}, LX/0IIu;-><init>(Landroid/app/Activity;Lcom/ss/android/ugc/aweme/feed/model/Aweme;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/4 v0, 0x3

    iput v0, v2, LX/0IIu;->fotokMode:I

    iget-object v0, p0, LX/0IDD;->LJFF:LX/0ICw;

    iget-object v0, v0, LX/0ICw;->LJFF:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    :fotok_regular_media
    invoke-virtual {v0}, Lcom/ss/android/ugc/aweme/feed/model/Aweme;->getVideo()Lcom/ss/android/ugc/aweme/feed/model/Video;

    move-result-object v0

    if-eqz v0, :fotok_media_done

    new-instance v2, LX/0IIu;

    iget-object v3, p0, LX/0IDD;->LIZLLL:Landroid/app/Activity;

    iget-object v4, p0, LX/0IDD;->LIZIZ:Lcom/ss/android/ugc/aweme/feed/model/Aweme;

    iget-object v5, p0, LX/0IDD;->LJIIIIZZ:Ljava/lang/String;

    const-string v6, "fotok_download"

    iget-object v7, p0, LX/0IDD;->LJIIIZ:Ljava/lang/String;

    const/16 v8, 0x20

    invoke-direct/range {v2 .. v8}, LX/0IIu;-><init>(Landroid/app/Activity;Lcom/ss/android/ugc/aweme/feed/model/Aweme;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/4 v0, 0x1

    iput v0, v2, LX/0IIu;->fotokMode:I

    iget-object v0, p0, LX/0IDD;->LJFF:LX/0ICw;

    iget-object v0, v0, LX/0ICw;->LJFF:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1, v2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    new-instance v2, LX/0IIu;

    iget-object v3, p0, LX/0IDD;->LIZLLL:Landroid/app/Activity;

    iget-object v4, p0, LX/0IDD;->LIZIZ:Lcom/ss/android/ugc/aweme/feed/model/Aweme;

    iget-object v5, p0, LX/0IDD;->LJIIIIZZ:Ljava/lang/String;

    const-string v6, "fotok_download"

    iget-object v7, p0, LX/0IDD;->LJIIIZ:Ljava/lang/String;

    const/16 v8, 0x20

    invoke-direct/range {v2 .. v8}, LX/0IIu;-><init>(Landroid/app/Activity;Lcom/ss/android/ugc/aweme/feed/model/Aweme;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/4 v0, 0x2

    iput v0, v2, LX/0IIu;->fotokMode:I

    iget-object v0, p0, LX/0IDD;->LJFF:LX/0ICw;

    iget-object v0, v0, LX/0ICw;->LJFF:Ljava/util/List;

    const/4 v1, 0x1

    invoke-interface {v0, v1, v2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    :fotok_media_done
    return-void
.end method"#
        .replace("{MEDIA_ACTION_MARKER}", MEDIA_ACTION_MARKER);
    let patched_download_method = if matches!(
        crate::class_profile::tiktok_version(),
        "48.0.4" | "48.4.2"
    ) {
        patched_download_method.replace(
            "    invoke-static {v0}, LX/08Cc;->LJJIL(Lcom/ss/android/ugc/aweme/feed/model/Aweme;)Z\n\n    move-result v1\n\n    if-nez v1, :fotok_story_media\n\n",
            "",
        )
    } else {
        patched_download_method
    };
    let patched_download_method = if crate::class_profile::tiktok_version() == "48.4.2" {
        patched_download_method.replace(
            "Lkotlin/jvm/internal/Intrinsics;->LJFF(Ljava/lang/Object;Ljava/lang/Object;)Z",
            "Lkotlin/jvm/internal/Intrinsics;->LJI(Ljava/lang/Object;Ljava/lang/Object;)Z",
        )
    } else {
        patched_download_method
    };
    let patched = download_method_pattern
        .replace(content, patched_download_method)
        .into_owned();

    let stock_method_pattern =
        Regex::new(r"(?s)\.method public final LJJJJLL\(\)V\n.*?\.end method")?;
    let Some(stock_method_match) = stock_method_pattern.find(&patched) else {
        bail!("media share builder is missing LJJJJLL()V");
    };
    let stock_method = stock_method_match.as_str();
    let internal_call_pattern = Regex::new(
        r"(?m)^[ \t]*invoke-virtual \{[^}]+\}, LX/0IDD;->LJJ\(\)V[ \t]*\n(?:[ \t]*\n)?",
    )?;
    let removed_calls = internal_call_pattern.find_iter(stock_method).count();
    if removed_calls == 0 {
        bail!("media share stock builder has no download-action call sites");
    }
    let stock_method = internal_call_pattern.replace_all(stock_method, "");
    let stock_method = stock_method.replacen(".method public final LJJJJLL()V", &wrapper_method, 1);
    let wrapper = format!(
        r#"

.method public final LJJJJLL()V
    .registers 1

    # {MEDIA_ACTION_MARKER}: share wrapper
    invoke-direct {{p0}}, {MEDIA_SHARE_BUILDER_CLASS}->{MEDIA_SHARE_STOCK_METHOD}()V

    invoke-virtual {{p0}}, {MEDIA_SHARE_BUILDER_CLASS}->LJJ()V

    return-void
.end method"#
    );
    let replacement = format!("{stock_method}{wrapper}");
    let mut result = String::with_capacity(patched.len() + replacement.len());
    result.push_str(&patched[..stock_method_match.start()]);
    result.push_str(&replacement);
    result.push_str(&patched[stock_method_match.end()..]);
    Ok((result.into(), removed_calls + 2))
}

fn patch_media_long_press_builder(content: &str) -> TransformResult<'_> {
    if crate::class_profile::tiktok_version() == "48.4.2"
        || content
            .contains(".method public final LIZJ(LX/17Bg;)Ljava/util/List;\n    .registers 31")
    {
        return patch_media_long_press_48(content);
    }
    let menu_call_count = content.matches(MEDIA_LONG_PRESS_MENU_CALL).count();
    if menu_call_count == 1 {
        return Ok((content.into(), 0));
    }
    if menu_call_count > 1 {
        bail!("media long-press builder contains {menu_call_count} menu hooks");
    }

    let entry_anchor = r#"    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v2, v1, LX/17TG;->LLJJIJI:Ljava/lang/String;"#;
    let entry_count = content.matches(entry_anchor).count();
    if entry_count != 1 {
        bail!("media long-press entry anchor count is {entry_count}, expected 1");
    }
    let entry_replacement = format!(
        r#"{entry_anchor}

    # {MEDIA_ACTION_MARKER}: long press entry
    move-object/from16 v3, p1

    iget-object v4, v1, LX/17TG;->LL:Lcom/ss/android/ugc/aweme/feed/model/Aweme;

    invoke-static {{v0, v1, v3, v4}}, {MEDIA_LONG_PRESS_MENU_CALL}"#
    );
    let mut patched = content.replacen(entry_anchor, &entry_replacement, 1);

    if patched.contains("fotok_download_video") || patched.contains("fotok_download_audio") {
        patched = migrate_legacy_long_press_hook(&patched)?;
    } else {
        let stock_action_label = find_stock_media_action_label(&patched)?;
        let original = format!(
            "    {stock_action_label}\n    invoke-virtual {{v0, v9}}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z"
        );
        let anchor_count = patched.matches(&original).count();
        if anchor_count != 1 {
            bail!("media long-press action anchor count is {anchor_count}, expected 1");
        }
        let replacement = format!(
            r#"    {stock_action_label}
    # {MEDIA_ACTION_MARKER}: suppress stock download for video
    iget-object v3, v1, LX/17TG;->LL:Lcom/ss/android/ugc/aweme/feed/model/Aweme;

    if-eqz v3, :fotok_keep_stock_media_action

    invoke-virtual {{v3}}, Lcom/ss/android/ugc/aweme/feed/model/Aweme;->getVideo()Lcom/ss/android/ugc/aweme/feed/model/Video;

    move-result-object v3

    if-nez v3, :fotok_media_actions_done

    :fotok_keep_stock_media_action
    invoke-virtual {{v0, v9}}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :fotok_media_actions_done"#
        );
        patched = patched.replacen(&original, &replacement, 1);
    }
    Ok((patched.into(), 2))
}

fn find_stock_media_action_label(content: &str) -> Result<&str> {
    let add_call = "invoke-virtual {v0, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z";
    let panel_offset = content
        .find("\"panel_download_bar\"")
        .ok_or_else(|| anyhow::anyhow!("media long-press panel marker not found"))?;
    let add_offset = content[panel_offset..]
        .find(add_call)
        .map(|offset| panel_offset + offset)
        .ok_or_else(|| anyhow::anyhow!("media long-press stock add not found"))?;
    let before_add = &content[..add_offset];
    let label_line_start = before_add
        .rfind("\n    :")
        .map(|pos| pos + 1)
        .ok_or_else(|| anyhow::anyhow!("media long-press stock action label not found"))?;
    let label_line_end = content[label_line_start..]
        .find('\n')
        .map(|offset| label_line_start + offset)
        .ok_or_else(|| anyhow::anyhow!("media long-press stock action label is unterminated"))?;
    let label = content[label_line_start..label_line_end].trim();
    if !label.starts_with(':') {
        anyhow::bail!("media long-press stock action label is malformed: {label}");
    }
    Ok(label)
}

fn migrate_legacy_long_press_hook(content: &str) -> Result<String> {
    let video_key = content
        .find("fotok_download_video")
        .ok_or_else(|| anyhow::anyhow!("legacy media hook is missing its video key"))?;
    if !content.contains("fotok_download_audio") {
        bail!("legacy media hook is missing its audio key");
    }
    let before_video = &content[..video_key];
    let label_start = before_video
        .rfind("\n    :")
        .ok_or_else(|| anyhow::anyhow!("legacy media hook start label not found"))?
        + 1;
    let label_end = content[label_start..]
        .find('\n')
        .map(|offset| label_start + offset + 1)
        .ok_or_else(|| anyhow::anyhow!("legacy media hook start label is unterminated"))?;
    let service_anchor = concat!(
        "    invoke-static {}, ",
        "Lcom/ss/android/ugc/aweme/framework/services/ServiceManager;",
        "->get()Lcom/ss/android/ugc/aweme/framework/services/ServiceManager;"
    );
    let block_end = content[video_key..]
        .find(service_anchor)
        .map(|offset| video_key + offset)
        .ok_or_else(|| anyhow::anyhow!("legacy media hook service anchor not found"))?;
    let start_label = &content[label_start..label_end];
    let replacement = format!(
        r#"{start_label}    iget-object v4, v2, LX/17TG;->LL:Lcom/ss/android/ugc/aweme/feed/model/Aweme;

    if-eqz v4, :fotok_keep_stock_media_action

    invoke-virtual {{v4}}, Lcom/ss/android/ugc/aweme/feed/model/Aweme;->getVideo()Lcom/ss/android/ugc/aweme/feed/model/Video;

    move-result-object v4

    if-nez v4, :fotok_media_actions_done

    :fotok_keep_stock_media_action
    invoke-virtual {{v0, v10}}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :fotok_media_actions_done
"#
    );
    let mut patched = String::with_capacity(content.len());
    patched.push_str(&content[..label_start]);
    patched.push_str(&replacement);
    patched.push_str(&content[block_end..]);
    Ok(patched)
}

/// Returns the raw icon resource ID that a stock icon getter returns by default.
fn stock_method_icon(content: &str, signature: &str) -> Result<String> {
    let pattern = Regex::new(&format!(
        r"(?s){}\n(?P<body>.*?)\.end method",
        regex::escape(signature)
    ))?;
    let body = pattern
        .captures(content)
        .and_then(|captures| captures.name("body"))
        .map(|body| body.as_str());
    let Some(body) = body else {
        bail!("media action is missing icon getter {signature}");
    };
    let icon_pattern = Regex::new(r"(?m)^\s*const [vp]\d+, (?P<icon>0x7f01[0-9a-f]{4})\s*$")?;
    let Some(icon) = icon_pattern
        .captures_iter(body)
        .filter_map(|captures| captures.name("icon"))
        .last()
    else {
        bail!("media action icon getter {signature} has no raw icon constant");
    };
    Ok(icon.as_str().to_owned())
}

fn replace_method(content: &str, signature_pattern: &str, replacement: &str) -> Result<String> {
    let pattern = Regex::new(&format!(r"(?s){signature_pattern}\n.*?\.end method"))?;
    let count = pattern.find_iter(content).count();
    if count != 1 {
        bail!("media action method pattern {signature_pattern} matched {count} times");
    }
    Ok(pattern.replace(content, replacement).into_owned())
}

fn inject_method_entry(content: &str, signature: &str, injection: &str) -> Result<String> {
    let signature_pattern = regex::escape(signature);
    let pattern = Regex::new(&format!(
        r"(?ms)(?P<header>^{signature_pattern}\n[ \t]+\.registers[ \t]+(?P<count>\d+)[ \t]*\n)(?P<body>.*?)^\.end method"
    ))?;
    let matches = pattern.captures_iter(content).collect::<Vec<_>>();
    let [captures] = matches.as_slice() else {
        bail!("media action entry {signature} must match once");
    };
    let parameters = if signature.contains("()") { 1 } else { 3 };
    let locals = if parameters == 1 { 1 } else { 2 };
    let count: usize = captures["count"].parse()?;
    let available = count
        .checked_sub(parameters)
        .ok_or_else(|| anyhow::anyhow!("invalid action registers"))?;
    let mut body = captures["body"].to_owned();
    let header = if available < locals {
        let registers = Regex::new(r"\bv(\d+)\b")?;
        body = registers
            .replace_all(&body, |r: &Captures<'_>| {
                let index: usize = r[1].parse().unwrap();
                if index >= available {
                    format!("p{}", index - available)
                } else {
                    r[0].to_owned()
                }
            })
            .into_owned();
        captures["header"].replace(
            &format!(".registers {count}"),
            &format!(".registers {}", parameters + locals),
        )
    } else {
        captures["header"].to_owned()
    };
    let replacement = format!("{header}\n{injection}\n{body}.end method");
    let matched = captures.get(0).unwrap();
    let mut patched = content.to_owned();
    patched.replace_range(matched.range(), &replacement);
    Ok(patched)
}

fn patch_media_long_press_48(content: &str) -> TransformResult<'_> {
    if content.contains(MEDIA_LONG_PRESS_MENU_CALL) {
        return Ok((content.into(), 0));
    }
    let updated = crate::class_profile::tiktok_version() == "48.4.2";
    let field = if updated { "LLJJJIL" } else { "LLJJIJI" };
    let label = if updated { ":goto_347" } else { ":goto_340" };
    let anchor = "    new-instance v2, Ljava/util/ArrayList;\n\n    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V\n\n    iget-object v1, v0, LX/17TG;->LLJJIJI:Ljava/lang/String;".replace("LLJJIJI", field);
    if content.matches(&anchor).count() != 1 {
        bail!("48.x long-press entry missing");
    }
    let insertion = format!(
        "{anchor}\n\n    move-object/from16 v3, p1\n\n    iget-object v4, v0, LX/17TG;->LL:Lcom/ss/android/ugc/aweme/feed/model/Aweme;\n\n    invoke-static {{v2, v0, v3, v4}}, {MEDIA_LONG_PRESS_MENU_CALL}"
    );
    let stock = "    :goto_340\n    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z".replace(":goto_340", label);
    if content.matches(&stock).count() != 1 {
        bail!("48.x stock download insertion missing");
    }
    let replacement = "    :goto_340\n    iget-object v4, v0, LX/17TG;->LL:Lcom/ss/android/ugc/aweme/feed/model/Aweme;\n\n    if-eqz v4, :fotok_keep_stock_download\n\n    invoke-virtual {v4}, Lcom/ss/android/ugc/aweme/feed/model/Aweme;->getVideo()Lcom/ss/android/ugc/aweme/feed/model/Video;\n\n    move-result-object v4\n\n    if-nez v4, :fotok_download_added\n\n    :fotok_keep_stock_download\n    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z\n\n    :fotok_download_added".replace(":goto_340", label);
    Ok((
        content
            .replacen(&anchor, &insertion, 1)
            .replacen(&stock, &replacement, 1)
            .into(),
        2,
    ))
}
