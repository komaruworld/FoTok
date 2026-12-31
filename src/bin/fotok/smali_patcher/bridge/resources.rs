use anyhow::{Result, ensure};

// Each row holds the literal from the shared smali template and its value in
// TikTok 48.0.4 and 48.4.2. Scope replacements to the templates that use them.
type ResourceId = (&'static str, &'static str, &'static str);

const DOWNLOAD_ICON: ResourceId = ("0x7f0101c8", "0x7f0101c9", "0x7f0101c1");
const COPY_ICON: ResourceId = ("0x7f01068c", "0x7f0106ae", "0x7f0106ba");
const MUSIC_ICON: ResourceId = ("0x7f010945", "0x7f0109bf", "0x7f0109e7");
// Stock popup rows use UIText1 for both the label and the icon.
const STICKER_POPUP_TEXT: ResourceId = ("0x7f0603ce", "0x7f0603f4", "0x7f0603f7");

// The stock unread counter gets its background from bgColorRed and its text
// color from the default constructor of X/0F1G (48.0.4) or X/0FfR (48.4.2).
const UNREAD_BACKGROUND: ResourceId = ("0x7f06039b", "0x7f0603bb", "0x7f0603be");
const UNREAD_TEXT: ResourceId = ("0x7f060385", "0x7f06039f", "0x7f0603a2");

const STICKER_SHEET: &[ResourceId] = &[
    ("0x7f0a71c1", "0x7f0a71c1", "0x7f0a6ec4"), // Save button
    ("0x7f0d035f", "0x7f0d035f", "0x7f0d0346"), // Sheet layout
];

// Match the action row and inline variants of the comment cell. The legacy
// branch in FoTokCommentTimeLayout is specific to 47.1.3.
const COMMENT_TIME_LAYOUT: &[ResourceId] = &[
    ("0x7f0a19b9", "0x7f0a19b9", "0x7f0a18fb"), // Action row
    ("0x7f0a3b67", "0x7f0a3b67", "0x7f0a39cc"), // Inline pin
    ("0x7f0a961f", "0x7f0a961f", "0x7f0a91be"), // Inline translation
    ("0x7f0a3587", "0x7f0a3587", "0x7f0a33fc"), // Content end
    ("0x7f0a21f3", "0x7f0a21f3", "0x7f0a2108"), // Reactions
    ("0x7f0a4736", "0x7f0a4736", "0x7f0a451e"), // Author reaction
    ("0x7f0a4652", "0x7f0a4652", "0x7f0a4442"), // Author reaction stub
    ("0x7f0a3329", "0x7f0a3329", "0x7f0a319f"), // Comment reaction row
];

pub(super) fn render(name: &str, mut content: String, version: &str) -> Result<String> {
    let resources: &[ResourceId] = match name {
        "FoTokStickerDownloadMenu.smali" => &[DOWNLOAD_ICON],
        "FoTokStickerDownloadPopup.smali" => &[DOWNLOAD_ICON, STICKER_POPUP_TEXT],
        "FoTokStickerSheetDownload.smali" => STICKER_SHEET,
        "FoTokMediaLongPressMenu.smali" => &[DOWNLOAD_ICON, MUSIC_ICON],
        "FoTokNativeJsonActions.smali" => &[DOWNLOAD_ICON, COPY_ICON],
        "FoTokCommentTimeLayout.smali" => COMMENT_TIME_LAYOUT,
        "FoTokRssInboxBridge.smali" => &[UNREAD_BACKGROUND, UNREAD_TEXT],
        "FoTokRssUnreadState.smali" => &[("0x7f060398", UNREAD_BACKGROUND.1, UNREAD_BACKGROUND.2)],
        _ => return Ok(content),
    };
    for &(template, id_4804, id_4842) in resources {
        let target = match version {
            "48.0.4" => id_4804,
            "48.4.2" => id_4842,
            _ => return Ok(content),
        };
        ensure!(
            content.contains(template),
            "{name} is missing resource {template}"
        );
        if template != target {
            content = content.replace(template, target);
        }
    }
    Ok(content)
}
