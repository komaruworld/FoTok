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
fn bridge_implements_current_rss_and_settings_contracts() {
    let root = Path::new(env!("CARGO_MANIFEST_DIR"));
    let work = tempfile::tempdir().unwrap();
    let result = Command::new(env!("CARGO_BIN_EXE_fotok"))
        .env("FOTOK_CLASS_PROFILE", root.join("compat/48.0.4.json"))
        .args(["write-bridge-smali", "--dir"])
        .arg(work.path())
        .output()
        .unwrap();
    assert!(
        result.status.success(),
        "{}",
        String::from_utf8_lossy(&result.stderr)
    );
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
