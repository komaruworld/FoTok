use std::borrow::Cow;
use std::sync::OnceLock;

use regex::Regex;

struct Rule {
    pattern: Regex,
    replacement: &'static str,
}

impl Rule {
    fn new(pattern: &str, replacement: &'static str) -> Self {
        Self {
            pattern: Regex::new(pattern).unwrap(),
            replacement,
        }
    }
}

pub(in crate::smali_patcher) fn apply_regex_rules(content: &str) -> (Cow<'_, str>, usize) {
    let mut patched_content = Cow::Borrowed(content);
    let mut replacements = 0;
    for rule in regex_rules() {
        let matches = rule.pattern.find_iter(&patched_content).count();
        if matches == 0 {
            continue;
        }
        replacements += matches;
        patched_content = rule
            .pattern
            .replace_all(&patched_content, rule.replacement)
            .into_owned()
            .into();
    }

    (patched_content, replacements)
}

fn regex_rules() -> &'static [Rule] {
    static RULES: OnceLock<Vec<Rule>> = OnceLock::new();

    RULES.get_or_init(build_regex_rules)
}

fn build_regex_rules() -> Vec<Rule> {
    vec![
        Rule::new(
            r#"invoke-virtual\s+\{([^}]+)\}\s*,\s*L(?:android/widget/(?:ImageView|ImageButton)|androidx/appcompat/widget/(?:AppCompatImageView|AppCompatImageButton)|com/bytedance/tux/icon/TuxIconView|com/bytedance/android/live/design/view/icon/LiveIconView);->setImageDrawable\(Landroid/graphics/drawable/Drawable;\)V"#,
            "invoke-static {${1}}, Ldev/fotok/bridge/FoTokIconPackAsset;->setImageDrawable(Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;)V",
        ),
        Rule::new(
            r#"invoke-virtual/range\s+\{([^}]+)\}\s*,\s*L(?:android/widget/(?:ImageView|ImageButton)|androidx/appcompat/widget/(?:AppCompatImageView|AppCompatImageButton)|com/bytedance/tux/icon/TuxIconView|com/bytedance/android/live/design/view/icon/LiveIconView);->setImageDrawable\(Landroid/graphics/drawable/Drawable;\)V"#,
            "invoke-static/range {${1}}, Ldev/fotok/bridge/FoTokIconPackAsset;->setImageDrawable(Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;)V",
        ),
        Rule::new(
            r#"invoke-virtual\s+\{([^}]+)\}\s*,\s*L(?:android/widget/(?:ImageView|ImageButton)|androidx/appcompat/widget/(?:AppCompatImageView|AppCompatImageButton)|com/bytedance/tux/icon/TuxIconView|com/bytedance/android/live/design/view/icon/LiveIconView);->setImageResource\(I\)V"#,
            "invoke-static {${1}}, Ldev/fotok/bridge/FoTokIconPackAsset;->setImageResource(Landroid/widget/ImageView;I)V",
        ),
        Rule::new(
            r#"invoke-virtual/range\s+\{([^}]+)\}\s*,\s*L(?:android/widget/(?:ImageView|ImageButton)|androidx/appcompat/widget/(?:AppCompatImageView|AppCompatImageButton)|com/bytedance/tux/icon/TuxIconView|com/bytedance/android/live/design/view/icon/LiveIconView);->setImageResource\(I\)V"#,
            "invoke-static/range {${1}}, Ldev/fotok/bridge/FoTokIconPackAsset;->setImageResource(Landroid/widget/ImageView;I)V",
        ),
        Rule::new(
            r#"invoke-(?:virtual|interface|static)(?:/range)?\s+\{([^}]+)\}\s*,\s*Landroid/telephony/TelephonyManager;->getSimCountryIso\(\)Ljava/lang/String;"#,
            "invoke-static {${1}}, Ldev/fotok/bridge/FoTokMock;->getSimCountryIso(Landroid/telephony/TelephonyManager;)Ljava/lang/String;",
        ),
        Rule::new(
            r#"invoke-(?:virtual|interface|static)(?:/range)?\s+\{([^}]+)\}\s*,\s*Landroid/telephony/TelephonyManager;->getNetworkCountryIso\(\)Ljava/lang/String;"#,
            "invoke-static {${1}}, Ldev/fotok/bridge/FoTokMock;->getNetworkCountryIso(Landroid/telephony/TelephonyManager;)Ljava/lang/String;",
        ),
        Rule::new(
            r#"invoke-(?:virtual|interface|static)(?:/range)?\s+\{([^}]+)\}\s*,\s*Landroid/telephony/TelephonyManager;->getSimOperator\(\)Ljava/lang/String;"#,
            "invoke-static {${1}}, Ldev/fotok/bridge/FoTokMock;->getSimOperator(Landroid/telephony/TelephonyManager;)Ljava/lang/String;",
        ),
        Rule::new(
            r#"invoke-(?:virtual|interface|static)(?:/range)?\s+\{([^}]+)\}\s*,\s*Landroid/telephony/TelephonyManager;->getNetworkOperator\(\)Ljava/lang/String;"#,
            "invoke-static {${1}}, Ldev/fotok/bridge/FoTokMock;->getNetworkOperator(Landroid/telephony/TelephonyManager;)Ljava/lang/String;",
        ),
        Rule::new(
            r#"invoke-(?:virtual|interface|static)(?:/range)?\s+\{([^}]+)\}\s*,\s*Landroid/telephony/TelephonyManager;->getSimOperatorName\(\)Ljava/lang/String;"#,
            "invoke-static {${1}}, Ldev/fotok/bridge/FoTokMock;->getSimOperatorName(Landroid/telephony/TelephonyManager;)Ljava/lang/String;",
        ),
        Rule::new(
            r#"invoke-(?:virtual|interface|static)(?:/range)?\s+\{([^}]+)\}\s*,\s*Landroid/telephony/TelephonyManager;->getNetworkOperatorName\(\)Ljava/lang/String;"#,
            "invoke-static {${1}}, Ldev/fotok/bridge/FoTokMock;->getNetworkOperatorName(Landroid/telephony/TelephonyManager;)Ljava/lang/String;",
        ),
        Rule::new(
            r#"invoke-(?:virtual|interface|static)(?:/range)?\s+\{([^}]+)\}\s*,\s*Ljava/util/Locale;->getCountry\(\)Ljava/lang/String;"#,
            "invoke-static {${1}}, Ldev/fotok/bridge/FoTokMock;->getCountry(Ljava/util/Locale;)Ljava/lang/String;",
        ),
        Rule::new(
            r#"invoke-(?:virtual|interface|static)(?:/range)?\s+\{[^}]*\}\s*,\s*Ljava/util/Locale;->getDefault\(\)Ljava/util/Locale;"#,
            "invoke-static {}, Ldev/fotok/bridge/FoTokMock;->getDefaultLocale()Ljava/util/Locale;",
        ),
        Rule::new(
            r#"invoke-(?:virtual|interface|static)(?:/range)?\s+\{[^}]*\}\s*,\s*L[^;]+;->getCurrentRegionCode\([^)]*\)Ljava/lang/String;"#,
            "invoke-static {}, Ldev/fotok/bridge/FoTokMock;->getAppRegionStatic()Ljava/lang/String;",
        ),
        Rule::new(
            r#"invoke-(?:virtual|interface|static)(?:/range)?\s+\{[^}]*\}\s*,\s*L[^;]+;->getStoreRegionUpperCase\([^)]*\)Ljava/lang/String;"#,
            "invoke-static {}, Ldev/fotok/bridge/FoTokMock;->getAppRegionStatic()Ljava/lang/String;",
        ),
        Rule::new(
            r#"invoke-(?:virtual|interface|static)(?:/range)?\s+\{[^}]*\}\s*,\s*L[^;]+;->getStoreRegion\([^)]*\)Ljava/lang/String;"#,
            "invoke-static {}, Ldev/fotok/bridge/FoTokMock;->getAppRegionStatic()Ljava/lang/String;",
        ),
        Rule::new(
            r#"invoke-(?:virtual|interface|static)(?:/range)?\s+\{([^}]+)\}\s*,\s*Landroid/telephony/SubscriptionInfo;->getCountryIso\(\)Ljava/lang/String;"#,
            "invoke-static {${1}}, Ldev/fotok/bridge/FoTokMock;->getSubscriptionCountryIso(Landroid/telephony/SubscriptionInfo;)Ljava/lang/String;",
        ),
        Rule::new(
            r#"invoke-(?:virtual|interface|static)(?:/range)?\s+\{([^}]+)\}\s*,\s*Landroid/telephony/SubscriptionInfo;->getMcc\(\)I"#,
            "invoke-static {${1}}, Ldev/fotok/bridge/FoTokMock;->getSubscriptionMcc(Landroid/telephony/SubscriptionInfo;)I",
        ),
        Rule::new(
            r#"invoke-(?:virtual|interface|static)(?:/range)?\s+\{([^}]+)\}\s*,\s*Landroid/telephony/SubscriptionInfo;->getMnc\(\)I"#,
            "invoke-static {${1}}, Ldev/fotok/bridge/FoTokMock;->getSubscriptionMnc(Landroid/telephony/SubscriptionInfo;)I",
        ),
        Rule::new(
            r#"invoke-(?:virtual|interface|static)(?:/range)?\s+\{([^}]+)\}\s*,\s*Landroid/telephony/SubscriptionInfo;->getMccString\(\)Ljava/lang/String;"#,
            "invoke-static {${1}}, Ldev/fotok/bridge/FoTokMock;->getSubscriptionMccString(Landroid/telephony/SubscriptionInfo;)Ljava/lang/String;",
        ),
        Rule::new(
            r#"invoke-(?:virtual|interface|static)(?:/range)?\s+\{([^}]+)\}\s*,\s*Landroid/telephony/SubscriptionInfo;->getMncString\(\)Ljava/lang/String;"#,
            "invoke-static {${1}}, Ldev/fotok/bridge/FoTokMock;->getSubscriptionMncString(Landroid/telephony/SubscriptionInfo;)Ljava/lang/String;",
        ),
        Rule::new(
            r#"invoke-(?:virtual|interface|static)(?:/range)?\s+\{([^}]+)\}\s*,\s*Landroid/telephony/SubscriptionInfo;->getCarrierName\(\)Ljava/lang/CharSequence;"#,
            "invoke-static {${1}}, Ldev/fotok/bridge/FoTokMock;->getSubscriptionCarrierName(Landroid/telephony/SubscriptionInfo;)Ljava/lang/CharSequence;",
        ),
        Rule::new(
            r#"invoke-(?:virtual|interface|static)(?:/range)?\s+\{([^}]+)\}\s*,\s*Landroid/telephony/SubscriptionInfo;->getDisplayName\(\)Ljava/lang/CharSequence;"#,
            "invoke-static {${1}}, Ldev/fotok/bridge/FoTokMock;->getSubscriptionDisplayName(Landroid/telephony/SubscriptionInfo;)Ljava/lang/CharSequence;",
        ),
        Rule::new(
            r#"(?s)\.method public getDownloadAddr\(\)Lcom/ss/android/ugc/aweme/base/model/UrlModel;\s*\.registers\s+2\s+iget-object\s+v0,\s+p0,\s+Lcom/ss/android/ugc/aweme/feed/model/Video;->downloadAddr:Lcom/ss/android/ugc/aweme/base/model/UrlModel;\s+return-object\s+v0\s+\.end method"#,
            ".method public getDownloadAddr()Lcom/ss/android/ugc/aweme/base/model/UrlModel;\n    .registers 2\n\n    iget-object v0, p0, Lcom/ss/android/ugc/aweme/feed/model/Video;->downloadNoWatermarkAddr:Lcom/ss/android/ugc/aweme/base/model/UrlModel;\n\n    if-eqz v0, :cond_fotok_play_h264\n\n    return-object v0\n\n    :cond_fotok_play_h264\n    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/feed/model/Video;->getPlayAddrH264()Lcom/ss/android/ugc/aweme/feed/model/VideoUrlModel;\n\n    move-result-object v0\n\n    if-eqz v0, :cond_fotok_play\n\n    return-object v0\n\n    :cond_fotok_play\n    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/feed/model/Video;->getPlayAddr()Lcom/ss/android/ugc/aweme/feed/model/VideoUrlModel;\n\n    move-result-object v0\n\n    if-eqz v0, :cond_fotok_download\n\n    return-object v0\n\n    :cond_fotok_download\n    iget-object v0, p0, Lcom/ss/android/ugc/aweme/feed/model/Video;->downloadAddr:Lcom/ss/android/ugc/aweme/base/model/UrlModel;\n\n    return-object v0\n.end method",
        ),
        Rule::new(
            r#"(?s)\.method public getDownloadAddr\(\)Lcom/ss/android/ugc/aweme/base/model/UrlModel;\s*\.registers\s+2\s+iget-object\s+v0,\s+p0,\s+Lcom/bytedance/ies/ugc/aweme/rich/model/feed/model/Video;->downloadAddr:Lcom/ss/android/ugc/aweme/base/model/UrlModel;\s+return-object\s+v0\s+\.end method"#,
            ".method public getDownloadAddr()Lcom/ss/android/ugc/aweme/base/model/UrlModel;\n    .registers 2\n\n    iget-object v0, p0, Lcom/bytedance/ies/ugc/aweme/rich/model/feed/model/Video;->downloadNoWatermarkAddr:Lcom/ss/android/ugc/aweme/base/model/UrlModel;\n\n    if-eqz v0, :cond_fotok_play_h264\n\n    return-object v0\n\n    :cond_fotok_play_h264\n    invoke-virtual {p0}, Lcom/bytedance/ies/ugc/aweme/rich/model/feed/model/Video;->getPlayAddrH264()Lcom/bytedance/ies/ugc/aweme/rich/model/feed/model/VideoUrlModel;\n\n    move-result-object v0\n\n    if-eqz v0, :cond_fotok_play\n\n    return-object v0\n\n    :cond_fotok_play\n    invoke-virtual {p0}, Lcom/bytedance/ies/ugc/aweme/rich/model/feed/model/Video;->getPlayAddr()Lcom/bytedance/ies/ugc/aweme/rich/model/feed/model/VideoUrlModel;\n\n    move-result-object v0\n\n    if-eqz v0, :cond_fotok_download\n\n    return-object v0\n\n    :cond_fotok_download\n    iget-object v0, p0, Lcom/bytedance/ies/ugc/aweme/rich/model/feed/model/Video;->downloadAddr:Lcom/ss/android/ugc/aweme/base/model/UrlModel;\n\n    return-object v0\n.end method",
        ),
        Rule::new(
            r#"(?s)\.method public getDownloadNoWatermarkAddr\(\)Lcom/ss/android/ugc/aweme/base/model/UrlModel;\s*\.registers\s+2\s+iget-object\s+v0,\s+p0,\s+Lcom/ss/android/ugc/aweme/feed/model/Video;->downloadNoWatermarkAddr:Lcom/ss/android/ugc/aweme/base/model/UrlModel;\s+return-object\s+v0\s+\.end method"#,
            ".method public getDownloadNoWatermarkAddr()Lcom/ss/android/ugc/aweme/base/model/UrlModel;\n    .registers 2\n\n    iget-object v0, p0, Lcom/ss/android/ugc/aweme/feed/model/Video;->downloadNoWatermarkAddr:Lcom/ss/android/ugc/aweme/base/model/UrlModel;\n\n    if-eqz v0, :cond_fotok_play_h264\n\n    return-object v0\n\n    :cond_fotok_play_h264\n    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/feed/model/Video;->getPlayAddrH264()Lcom/ss/android/ugc/aweme/feed/model/VideoUrlModel;\n\n    move-result-object v0\n\n    if-eqz v0, :cond_fotok_play\n\n    return-object v0\n\n    :cond_fotok_play\n    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/feed/model/Video;->getPlayAddr()Lcom/ss/android/ugc/aweme/feed/model/VideoUrlModel;\n\n    move-result-object v0\n\n    if-eqz v0, :cond_fotok_download\n\n    return-object v0\n\n    :cond_fotok_download\n    iget-object v0, p0, Lcom/ss/android/ugc/aweme/feed/model/Video;->downloadAddr:Lcom/ss/android/ugc/aweme/base/model/UrlModel;\n\n    return-object v0\n.end method",
        ),
        Rule::new(
            r#"(?s)\.method public getDownloadNoWatermarkAddr\(\)Lcom/ss/android/ugc/aweme/base/model/UrlModel;\s*\.registers\s+2\s+iget-object\s+v0,\s+p0,\s+Lcom/bytedance/ies/ugc/aweme/rich/model/feed/model/Video;->downloadNoWatermarkAddr:Lcom/ss/android/ugc/aweme/base/model/UrlModel;\s+return-object\s+v0\s+\.end method"#,
            ".method public getDownloadNoWatermarkAddr()Lcom/ss/android/ugc/aweme/base/model/UrlModel;\n    .registers 2\n\n    iget-object v0, p0, Lcom/bytedance/ies/ugc/aweme/rich/model/feed/model/Video;->downloadNoWatermarkAddr:Lcom/ss/android/ugc/aweme/base/model/UrlModel;\n\n    if-eqz v0, :cond_fotok_play_h264\n\n    return-object v0\n\n    :cond_fotok_play_h264\n    invoke-virtual {p0}, Lcom/bytedance/ies/ugc/aweme/rich/model/feed/model/Video;->getPlayAddrH264()Lcom/bytedance/ies/ugc/aweme/rich/model/feed/model/VideoUrlModel;\n\n    move-result-object v0\n\n    if-eqz v0, :cond_fotok_play\n\n    return-object v0\n\n    :cond_fotok_play\n    invoke-virtual {p0}, Lcom/bytedance/ies/ugc/aweme/rich/model/feed/model/Video;->getPlayAddr()Lcom/bytedance/ies/ugc/aweme/rich/model/feed/model/VideoUrlModel;\n\n    move-result-object v0\n\n    if-eqz v0, :cond_fotok_download\n\n    return-object v0\n\n    :cond_fotok_download\n    iget-object v0, p0, Lcom/bytedance/ies/ugc/aweme/rich/model/feed/model/Video;->downloadAddr:Lcom/ss/android/ugc/aweme/base/model/UrlModel;\n\n    return-object v0\n.end method",
        ),
        Rule::new(
            r#"(?s)(\.method public (?:final )?LJFF\(LX/[^;]+;\)Lcom/ss/android/ugc/aweme/share/base/download/configuration/protocol/WaterMarkAbilityProtocol;)\s*\.registers\s+\d+.*?\.end method"#,
            "${1}\n    .locals 1\n\n    const/4 v0, 0x0\n\n    return-object v0\n.end method",
        ),
        Rule::new(
            r#"(?s)\.method public getDownloadWithoutWatermark\(\)Z\s*\.registers\s+2\s+iget-boolean\s+v0,\s+p0,\s+Lcom/ss/android/ugc/aweme/feed/model/Aweme;->downloadWithoutWatermark:Z\s+return\s+v0\s+\.end method"#,
            ".method public getDownloadWithoutWatermark()Z\n    .registers 2\n    const/4 v0, 0x1\n    return v0\n.end method",
        ),
        Rule::new(
            r#"(?s)\.method public enableSaveOwnVideoWithoutWatermask\(\)Z\s*\.registers\s+\d+.*?\.end method"#,
            ".method public enableSaveOwnVideoWithoutWatermask()Z\n    .registers 2\n    const/4 v0, 0x1\n    return v0\n.end method",
        ),
        Rule::new(
            r#"(?s)\.method public addAiChatWatermarkWhenDownload\(Lcom/ss/android/ugc/aweme/feed/model/Aweme;I\)Z\s*\.registers\s+\d+.*?\.end method"#,
            ".method public addAiChatWatermarkWhenDownload(Lcom/ss/android/ugc/aweme/feed/model/Aweme;I)Z\n    .locals 1\n\n    const/4 v0, 0x0\n\n    return v0\n.end method",
        ),
        Rule::new(
            r#"(?s)\.method public addAiLiveWatermarkWhenDownload\(Lcom/ss/android/ugc/aweme/feed/model/Aweme;\)Z\s*\.registers\s+\d+.*?\.end method"#,
            ".method public addAiLiveWatermarkWhenDownload(Lcom/ss/android/ugc/aweme/feed/model/Aweme;)Z\n    .locals 1\n\n    const/4 v0, 0x0\n\n    return v0\n.end method",
        ),
        Rule::new(
            r#"(?s)\.method public forceWatermarkWhenDownloadAIGC\(Lcom/ss/android/ugc/aweme/feed/model/Aweme;\)Z\s*\.registers\s+\d+.*?\.end method"#,
            ".method public forceWatermarkWhenDownloadAIGC(Lcom/ss/android/ugc/aweme/feed/model/Aweme;)Z\n    .locals 1\n\n    const/4 v0, 0x0\n\n    return v0\n.end method",
        ),
        Rule::new(
            r#"(?s)\.method public final isAIImageComment\(\)Z\s*\.registers\s+\d+.*?\.end method"#,
            ".method public final isAIImageComment()Z\n    .locals 1\n\n    const/4 v0, 0x0\n\n    return v0\n.end method",
        ),
        Rule::new(
            r#"(?s)\.method public final isAIImage\(\)Z\s*\.registers\s+\d+.*?\.end method"#,
            ".method public final isAIImage()Z\n    .locals 1\n\n    const/4 v0, 0x0\n\n    return v0\n.end method",
        ),
        Rule::new(
            r#"(?s)\.method public final getSource\(\)I\s*\.registers\s+\d+\s+iget\s+v0,\s+p0,\s+Lcom/ss/android/ugc/aweme/comment/model/CommentImageStruct;->source:I\s+return\s+v0\s+\.end method"#,
            ".method public final getSource()I\n    .locals 1\n\n    const/4 v0, 0x0\n\n    return v0\n.end method",
        ),
        Rule::new(
            r#"(?s)\.method public final getSource\(\)I\s*\.registers\s+\d+\s+iget\s+v0,\s+p0,\s+Lcom/ss/android/ugc/aweme/comment/model/CommentImageModel;->source:I\s+return\s+v0\s+\.end method"#,
            ".method public final getSource()I\n    .locals 1\n\n    const/4 v0, 0x0\n\n    return v0\n.end method",
        ),
        Rule::new(
            r#"iget-object\s+([vp]\d+),\s+([vp]\d+),\s+Lcom/ss/android/ugc/aweme/feed/model/PhotoModeImageUrlModel;->ownerWatermarkImage:Lcom/ss/android/ugc/aweme/base/model/UrlModel;"#,
            "iget-object ${1}, ${2}, Lcom/ss/android/ugc/aweme/feed/model/PhotoModeImageUrlModel;->displayImageNoWatermark:Lcom/ss/android/ugc/aweme/base/model/UrlModel;",
        ),
        Rule::new(
            r#"iget-object\s+([vp]\d+),\s+([vp]\d+),\s+Lcom/ss/android/ugc/aweme/feed/model/PhotoModeImageUrlModel;->userWatermarkImage:Lcom/ss/android/ugc/aweme/base/model/UrlModel;"#,
            "iget-object ${1}, ${2}, Lcom/ss/android/ugc/aweme/feed/model/PhotoModeImageUrlModel;->displayImageNoWatermark:Lcom/ss/android/ugc/aweme/base/model/UrlModel;",
        ),
        Rule::new(
            r#"(?s)\.method public (?:final )?getOwnerWatermarkImage\(\)Lcom/ss/android/ugc/aweme/base/model/UrlModel;\s*\.registers\s+\d+.*?\.end method"#,
            ".method public final getOwnerWatermarkImage()Lcom/ss/android/ugc/aweme/base/model/UrlModel;\n    .registers 2\n    iget-object v0, p0, Lcom/ss/android/ugc/aweme/feed/model/PhotoModeImageUrlModel;->displayImageNoWatermark:Lcom/ss/android/ugc/aweme/base/model/UrlModel;\n    if-eqz v0, :cond_5\n    return-object v0\n    :cond_5\n    iget-object v0, p0, Lcom/ss/android/ugc/aweme/feed/model/PhotoModeImageUrlModel;->ownerWatermarkImage:Lcom/ss/android/ugc/aweme/base/model/UrlModel;\n    return-object v0\n.end method",
        ),
        Rule::new(
            r#"(?s)\.method public (?:final )?getUserWatermarkImage\(\)Lcom/ss/android/ugc/aweme/base/model/UrlModel;\s*\.registers\s+\d+.*?\.end method"#,
            ".method public final getUserWatermarkImage()Lcom/ss/android/ugc/aweme/base/model/UrlModel;\n    .registers 2\n    iget-object v0, p0, Lcom/ss/android/ugc/aweme/feed/model/PhotoModeImageUrlModel;->displayImageNoWatermark:Lcom/ss/android/ugc/aweme/base/model/UrlModel;\n    if-eqz v0, :cond_5\n    return-object v0\n    :cond_5\n    iget-object v0, p0, Lcom/ss/android/ugc/aweme/feed/model/PhotoModeImageUrlModel;->userWatermarkImage:Lcom/ss/android/ugc/aweme/base/model/UrlModel;\n    return-object v0\n.end method",
        ),
        Rule::new(
            r#"(?s)(\.method public (?:final )?addWaterMarkToImage\(.*?\)V)\s*\.registers\s+\d+.*?\.end method"#,
            "${1}\n    .registers 7\n    invoke-static {p2, p3}, Lcom/ss/android/vesdk/VEFileUtils;->copyFile(Ljava/lang/String;Ljava/lang/String;)Z\n    return-void\n.end method",
        ),
        Rule::new(
            r#"(?s)(\.method public (?:final )?addAITextImageWaterMarkToImage\(Ljava/lang/String;Ljava/lang/String;\)V)\s*\.registers\s+\d+.*?\.end method"#,
            "${1}\n    .registers 3\n    invoke-static {p1, p2}, Lcom/ss/android/vesdk/VEFileUtils;->copyFile(Ljava/lang/String;Ljava/lang/String;)Z\n    return-void\n.end method",
        ),
        Rule::new(
            r#"(?s)(\.method public (?:final )?addAiChatWaterMarkToImage\(Ljava/lang/String;Ljava/lang/String;\)V)\s*\.registers\s+\d+.*?\.end method"#,
            "${1}\n    .registers 3\n    invoke-static {p1, p2}, Lcom/ss/android/vesdk/VEFileUtils;->copyFile(Ljava/lang/String;Ljava/lang/String;)Z\n    return-void\n.end method",
        ),
        Rule::new(
            r#"(?s)\.method public final declared-synchronized waterMark\(Lcom/ss/android/ugc/aweme/services/watermark/WaterMarkBuilder;\)V\s*\.registers\s+\d+.*?\.end method"#,
            ".method public final declared-synchronized waterMark(Lcom/ss/android/ugc/aweme/services/watermark/WaterMarkBuilder;)V\n    .registers 4\n\n    monitor-enter p0\n\n    :try_start_fotok_watermark\n    if-eqz p1, :cond_fotok_watermark_done\n\n    iget-object v0, p1, Lcom/ss/android/ugc/aweme/services/watermark/WaterMarkBuilder;->inputPath:Ljava/lang/String;\n\n    iget-object v1, p1, Lcom/ss/android/ugc/aweme/services/watermark/WaterMarkBuilder;->outPath:Ljava/lang/String;\n\n    if-eqz v1, :cond_fotok_watermark_listener\n\n    if-eqz v0, :cond_fotok_watermark_use_out\n\n    invoke-static {v0, v1}, Lcom/ss/android/vesdk/VEFileUtils;->copyFile(Ljava/lang/String;Ljava/lang/String;)Z\n\n    :cond_fotok_watermark_use_out\n    move-object v0, v1\n\n    :cond_fotok_watermark_listener\n    iget-object v1, p1, Lcom/ss/android/ugc/aweme/services/watermark/WaterMarkBuilder;->listener:Lcom/ss/android/ugc/aweme/services/watermark/WaterMarkListener;\n\n    if-eqz v1, :cond_fotok_watermark_done\n\n    invoke-interface {v1, v0}, Lcom/ss/android/ugc/aweme/services/watermark/WaterMarkListener;->onSuccess(Ljava/lang/String;)V\n\n    :cond_fotok_watermark_done\n    :try_end_fotok_watermark\n    .catchall {:try_start_fotok_watermark .. :try_end_fotok_watermark} :catchall_fotok_watermark\n\n    monitor-exit p0\n\n    return-void\n\n    :catchall_fotok_watermark\n    move-exception v0\n\n    monitor-exit p0\n\n    throw v0\n.end method",
        ),
        Rule::new(
            r#"(?s)(\.method public final waterMark\(Lcom/ss/android/ugc/aweme/services/watermark/WaterMarkBuilder;\)V)\s*\.registers\s+\d+.*?\.end method"#,
            "${1}\n    .registers 3\n\n    if-eqz p1, :cond_fotok_watermark_done\n\n    iget-object v0, p1, Lcom/ss/android/ugc/aweme/services/watermark/WaterMarkBuilder;->inputPath:Ljava/lang/String;\n\n    iget-object v1, p1, Lcom/ss/android/ugc/aweme/services/watermark/WaterMarkBuilder;->outPath:Ljava/lang/String;\n\n    if-eqz v1, :cond_fotok_watermark_listener\n\n    if-eqz v0, :cond_fotok_watermark_use_out\n\n    invoke-static {v0, v1}, Lcom/ss/android/vesdk/VEFileUtils;->copyFile(Ljava/lang/String;Ljava/lang/String;)Z\n\n    :cond_fotok_watermark_use_out\n    move-object v0, v1\n\n    :cond_fotok_watermark_listener\n    iget-object v1, p1, Lcom/ss/android/ugc/aweme/services/watermark/WaterMarkBuilder;->listener:Lcom/ss/android/ugc/aweme/services/watermark/WaterMarkListener;\n\n    if-eqz v1, :cond_fotok_watermark_done\n\n    invoke-interface {v1, v0}, Lcom/ss/android/ugc/aweme/services/watermark/WaterMarkListener;->onSuccess(Ljava/lang/String;)V\n\n    :cond_fotok_watermark_done\n    return-void\n.end method",
        ),
        Rule::new(
            r#"(?s)\.method public setAddEndMark\(Z\)Lcom/ss/android/ugc/aweme/services/watermark/WaterMarkBuilder;\s*\.registers\s+\d+.*?\.end method"#,
            ".method public setAddEndMark(Z)Lcom/ss/android/ugc/aweme/services/watermark/WaterMarkBuilder;\n    .registers 2\n\n    const/4 p1, 0x0\n\n    iput-boolean p1, p0, Lcom/ss/android/ugc/aweme/services/watermark/WaterMarkBuilder;->addEndMark:Z\n\n    return-object p0\n.end method",
        ),
        Rule::new(
            r#"(?s)\.method public setAddInterMark\(Z\)Lcom/ss/android/ugc/aweme/services/watermark/WaterMarkBuilder;\s*\.registers\s+\d+.*?\.end method"#,
            ".method public setAddInterMark(Z)Lcom/ss/android/ugc/aweme/services/watermark/WaterMarkBuilder;\n    .registers 2\n\n    const/4 p1, 0x0\n\n    iput-boolean p1, p0, Lcom/ss/android/ugc/aweme/services/watermark/WaterMarkBuilder;->addInterMark:Z\n\n    return-object p0\n.end method",
        ),
        Rule::new(
            r#"(?s)\.method public setAiChatWatermark\(Z\)Lcom/ss/android/ugc/aweme/services/watermark/WaterMarkBuilder;\s*\.registers\s+\d+.*?\.end method"#,
            ".method public setAiChatWatermark(Z)Lcom/ss/android/ugc/aweme/services/watermark/WaterMarkBuilder;\n    .registers 2\n\n    const/4 p1, 0x0\n\n    iput-boolean p1, p0, Lcom/ss/android/ugc/aweme/services/watermark/WaterMarkBuilder;->isAddAiChatWatermark:Z\n\n    return-object p0\n.end method",
        ),
    ]
}

#[cfg(test)]
mod tests {
    use super::apply_regex_rules;

    #[test]
    fn region_rules_preserve_device_and_explicit_time_zones() {
        let zones = r#"invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;
move-result-object v0
invoke-virtual {v0}, Ljava/util/TimeZone;->getID()Ljava/lang/String;
const-string v1, "UTC"
invoke-static {v1}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;
move-result-object v1
invoke-virtual/range {v1 .. v1}, Ljava/util/TimeZone;->getID()Ljava/lang/String;"#;
        let input = format!(
            "{zones}\ninvoke-static {{}}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;"
        );
        let (patched, replacements) = apply_regex_rules(&input);

        assert_eq!(replacements, 1);
        assert!(patched.starts_with(zones));
        assert!(patched.ends_with("FoTokMock;->getDefaultLocale()Ljava/util/Locale;"));
    }

    #[test]
    fn image_assignments_are_redirected_to_the_icon_pack_bridge() {
        let input = r#"invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
invoke-virtual/range {v2 .. v3}, Lcom/bytedance/tux/icon/TuxIconView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
invoke-virtual {p0, v4}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V
invoke-virtual/range {v5 .. v6}, Landroid/widget/ImageButton;->setImageResource(I)V
invoke-super {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
invoke-virtual {v0, v1}, Lcom/example/PhotoView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V"#;

        let (patched, replacements) = apply_regex_rules(input);

        assert_eq!(replacements, 4);
        assert!(patched.contains(
            "invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokIconPackAsset;->setImageDrawable(Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;)V"
        ));
        assert!(patched.contains(
            "invoke-static/range {v2 .. v3}, Ldev/fotok/bridge/FoTokIconPackAsset;->setImageDrawable(Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;)V"
        ));
        assert!(patched.contains(
            "invoke-static {p0, v4}, Ldev/fotok/bridge/FoTokIconPackAsset;->setImageResource(Landroid/widget/ImageView;I)V"
        ));
        assert!(patched.contains(
            "invoke-static/range {v5 .. v6}, Ldev/fotok/bridge/FoTokIconPackAsset;->setImageResource(Landroid/widget/ImageView;I)V"
        ));
        assert!(
            patched.contains("invoke-super {v0, v1}, Landroid/widget/ImageView;->setImageDrawable")
        );
        assert!(patched.contains(
            "Lcom/example/PhotoView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V"
        ));
    }
}
