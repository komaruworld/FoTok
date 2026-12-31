use std::{fs, path::Path, process::Command};

#[test]
fn current_hosts_apply_feed_attachment_and_comment_editor_patches() {
    let work = tempfile::tempdir().unwrap();
    let sources = work.path().join("smali");
    fs::create_dir(&sources).unwrap();
    let hosts = [
        (
            "EffectRoot",
            ".class public final Lcom/ss/android/ugc/aweme/prop/fragment/StickerPropDetailRootFragment;\n.super Ljava/lang/Object;\n.method public final onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V\n    .registers 8\n    return-void\n.end method\n",
            "FoTokDynamicColors;->applyDetailBackground",
        ),
        (
            "EffectDetail",
            ".class public Lcom/ss/android/ugc/aweme/prop/fragment/StickerPropDetailFragment;\n.super Ljava/lang/Object;\n.method public final onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V\n    .registers 16\n    return-void\n.end method\n",
            "FoTokDynamicColors;->applyDetailBackground",
        ),
        (
            "Tako",
            ".class public final Lcom/ss/android/ugc/aweme/feed/assem/tikbot/TakoTrigger;\n.super Ljava/lang/Object;\n.method public final Dr(Lcom/ss/android/ugc/aweme/feed/model/VideoItemParams;)Z\n    .locals 1\n    const/4 v0, 0x1\n    return v0\n.end method\n",
            "FoTokFeedFilter;->shouldShowAiButton",
        ),
        (
            "Message",
            ".class public final LX/0mWK;\n.super Ljava/lang/Object;\n.method public static convert()V\n    .locals 15\n    iget-object v2, v5, Lcom/bytedance/im/core/proto/MessageBody;->media_info_list:Ljava/util/List;\n    invoke-static {v1, v0, v2}, LX/0mXK;->LIZIZ(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)Ljava/util/List;\n    move-result-object v0\n    invoke-virtual {v14, v0}, LX/0DJv;->setAttachments(Ljava/util/List;)V\n    return-void\n.end method\n",
            "invoke-static {v14, v2}, Ldev/fotok/bridge/FoTokMessageJson;->captureMediaInfo",
        ),
        (
            "Editor",
            ".class public final LX/1Lbe;\n.super Ljava/lang/Object;\n.method public static compile()V\n    .locals 4\n    const-string v0, \"CommentImageEditCompile@17c0.run$2$1\"\n    invoke-static {v3}, LX/1Lbf;->LIZ(Lkx7/b;)V\n    const-string v1, \"COMMENT_IMAGE_EDIT_FLATTEN\"\n    const-string v0, \"TEXT_BITMAP\"\n    :commit\n    invoke-virtual {v3}, Lkx7/b;->LJLJJL()Lnx7/a;\n    return-void\n.end method\n",
            "goto/16 :commit",
        ),
    ];
    for (name, source, _) in hosts {
        fs::write(sources.join(format!("{name}.smali")), source).unwrap();
    }
    let result = Command::new(env!("CARGO_BIN_EXE_fotok"))
        .env("FOTOK_CLASS_PROFILE", "compat/48.0.4.json")
        .args(["patch", "--external-bridge-dex", "--dir"])
        .arg(work.path())
        .output()
        .unwrap();
    assert!(
        result.status.success(),
        "{}",
        String::from_utf8_lossy(&result.stderr)
    );
    for (name, _, expected) in hosts {
        let source = fs::read_to_string(sources.join(format!("{name}.smali"))).unwrap();
        assert!(source.contains(expected), "{name} missing {expected}");
    }
}

#[test]
fn sticker_popup_preserves_the_stock_listener_register() {
    for (version, popup, listener) in [("48.0.4", "0L5J", "v7"), ("48.4.2", "0J7E", "v3")] {
        let work = tempfile::tempdir().unwrap();
        let sources = work.path().join("smali");
        fs::create_dir(&sources).unwrap();
        let path = sources.join("Popup.smali");
        let anchor = format!("    iput-object v1, v0, LX/{popup};->LJIIZILJ:Landroid/view/View;");
        let source = format!(
            r#".class public final LX/Popup;
.super Ljava/lang/Object;
.field public final LL:Lcom/ss/android/ugc/aweme/comment/model/CommentStickerStruct;
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 20
    const-string v0, "CommentImageComponent$onStickerLongPress$1$1$1"
    const/4 {listener}, 0x0
    if-eqz v5, :single
{anchor}
    invoke-virtual {{v4, {listener}, v5}}, LX/Builder;->LJIIIZ(Landroid/view/View$OnClickListener;Z)V
    return-object v1
    :single
{anchor}
    return-object v1
.end method
"#
        );
        fs::write(&path, source).unwrap();
        let result = Command::new(env!("CARGO_BIN_EXE_fotok"))
            .env("FOTOK_CLASS_PROFILE", format!("compat/{version}.json"))
            .args(["patch", "--external-bridge-dex", "--dir"])
            .arg(work.path())
            .output()
            .unwrap();
        assert!(
            result.status.success(),
            "{}",
            String::from_utf8_lossy(&result.stderr)
        );
        let patched = fs::read_to_string(path).unwrap();
        assert_eq!(
            patched.matches("FoTokStickerDownloadPopup;->wrap(").count(),
            2
        );
        assert!(
            !patched.contains(&format!("move-result-object {listener}")),
            "{version}"
        );
    }
}

#[test]
fn sticker_sheet_uses_the_save_button_and_layout_for_each_version() {
    for (version, save_button, layout) in [
        ("48.0.4", "0x7f0a71c1", "0x7f0d035f"),
        ("48.4.2", "0x7f0a6ec4", "0x7f0d0346"),
    ] {
        let work = write_bridge(version);
        let sheet = fs::read_to_string(
            work.path()
                .join("dev/fotok/bridge/FoTokStickerSheetDownload.smali"),
        )
        .unwrap();
        let (_, entry) = sheet
            .split_once(".method public static attachCommentSheet(")
            .unwrap();
        let (body, _) = entry.split_once(".end method").unwrap();
        assert!(
            body.contains(&format!("const v0, {save_button}")),
            "{version} save button"
        );
        assert!(body.contains(&format!("const v1, {layout}")), "{version}");
    }
}

#[test]
fn menu_icons_and_colors_match_the_target_apk() {
    for (version, download, copy, music, text, badge, count) in [
        (
            "48.0.4",
            "0x7f0101c9",
            "0x7f0106ae",
            "0x7f0109bf",
            "0x7f0603f4",
            "0x7f0603bb",
            "0x7f06039f",
        ),
        (
            "48.4.2",
            "0x7f0101c1",
            "0x7f0106ba",
            "0x7f0109e7",
            "0x7f0603f7",
            "0x7f0603be",
            "0x7f0603a2",
        ),
    ] {
        let work = write_bridge(version);
        let bridge = work.path().join("dev/fotok/bridge");
        for (name, resource, uses) in [
            ("FoTokStickerDownloadMenu", download, 1),
            ("FoTokStickerDownloadPopup", download, 1),
            ("FoTokStickerDownloadPopup", text, 2),
            ("FoTokNativeJsonActions", download, 3),
            ("FoTokNativeJsonActions", copy, 2),
            ("FoTokMediaLongPressMenu", download, 1),
            ("FoTokMediaLongPressMenu", music, 1),
            ("FoTokTikTokApi", copy, 1),
            ("FoTokRssInboxBridge", badge, 1),
            ("FoTokRssInboxBridge", count, 1),
            ("FoTokRssUnreadState", badge, 1),
            ("FoTokCopyUidAction", "Landroid/R$string;->copy:I", 1),
        ] {
            let source = fs::read_to_string(bridge.join(format!("{name}.smali"))).unwrap();
            assert_eq!(
                source.matches(resource).count(),
                uses,
                "{version} {name} {resource}"
            );
        }
    }
}

#[test]
fn comment_time_uses_current_action_row_and_inline_views() {
    for (version, views) in [
        (
            "48.0.4",
            [
                0x19b9, 0x3b67, 0x961f, 0x3587, 0x21f3, 0x4736, 0x4652, 0x3329,
            ],
        ),
        (
            "48.4.2",
            [
                0x18fb, 0x39cc, 0x91be, 0x33fc, 0x2108, 0x451e, 0x4442, 0x319f,
            ],
        ),
    ] {
        let work = write_bridge(version);
        let layout = fs::read_to_string(
            work.path()
                .join("dev/fotok/bridge/FoTokCommentTimeLayout.smali"),
        )
        .unwrap();
        let (_, listener) = layout
            .split_once(".method public onGlobalLayout()V")
            .unwrap();
        for view in views {
            let id = format!("0x7f0a{view:04x}");
            assert!(listener.contains(&id), "{version} missing view {id}");
        }
    }
}

fn write_bridge(version: &str) -> tempfile::TempDir {
    let root = Path::new(env!("CARGO_MANIFEST_DIR"));
    let work = tempfile::tempdir().unwrap();
    let result = Command::new(env!("CARGO_BIN_EXE_fotok"))
        .env(
            "FOTOK_CLASS_PROFILE",
            root.join(format!("compat/{version}.json")),
        )
        .args(["write-bridge-smali", "--dir"])
        .arg(work.path())
        .output()
        .unwrap();
    assert!(
        result.status.success(),
        "{version}: {}",
        String::from_utf8_lossy(&result.stderr)
    );
    work
}

#[test]
fn bridge_implements_current_rss_and_settings_contracts() {
    let root = Path::new(env!("CARGO_MANIFEST_DIR"));
    let work = write_bridge("48.0.4");
    for (bridge, contract) in [
        ("FoTokRssFakeMsgProtocol", "FakeMsgProtocol"),
        ("FoTokSettingsCellState", "SettingsCell"),
    ] {
        let source =
            fs::read_to_string(work.path().join(format!("dev/fotok/bridge/{bridge}.smali")))
                .unwrap();
        let interface =
            fs::read_to_string(root.join(format!("tests/fixtures/compat48/{contract}.smali")))
                .unwrap();
        for method in interface
            .lines()
            .filter_map(|line| line.strip_prefix(".method public abstract "))
        {
            assert!(
                source.contains(&format!(".method public {method}\n")),
                "{bridge} must implement {method}"
            );
        }
    }
}
