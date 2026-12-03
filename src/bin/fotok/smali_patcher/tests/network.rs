use super::*;

#[test]
fn patch_fotok_ws_logger_logs_4623_wschannel_send_messages() {
    let smali = r#".class public final LX/03Pz;
.super Ljava/lang/Object;

.method public final LIZ(Lcom/bytedance/common/wschannel/model/WsChannelMsg;)V
    .registers 6

    const v0, 0x12e844

    iput v0, p1, Lcom/bytedance/common/wschannel/model/WsChannelMsg;->channelId:I

    sget-object v1, LX/03Pz;->LJIIJJI:LX/0nGb;

    return-void
.end method
"#;

    let (patched, replacements) = patch_fotok_ws_logger(smali).expect("patch 46.2.3 WS logger");

    assert_eq!(replacements, 1);
    assert!(patched.contains(
            "invoke-static {p1}, Ldev/fotok/bridge/FoTokWsLogger;->logSend(Lcom/bytedance/common/wschannel/model/WsChannelMsg;)V"
        ));
    let store_index = patched
        .find("WsChannelMsg;->channelId:I")
        .expect("current channel ID store");
    let hook_index = patched
        .find("FoTokWsLogger;->logSend")
        .expect("current WS logger hook");
    let send_index = patched
        .find("LX/03Pz;->LJIIJJI:LX/0nGb;")
        .expect("current WS sender lookup");
    assert!(store_index < hook_index);
    assert!(hook_index < send_index);

    let (patched_again, second_replacements) =
        patch_fotok_ws_logger(&patched).expect("patch WS logger twice");

    assert_eq!(second_replacements, 0);
    assert_eq!(patched_again, patched);
}

#[test]
fn patch_fotok_ws_logger_skips_legacy_owner_aliases() {
    for legacy_owner in ["LX/0w7l;", "LX/180o;"] {
        let smali = format!(
            r#".class public final {legacy_owner}
.super Ljava/lang/Object;

.method public final LIZ(Lcom/bytedance/common/wschannel/model/WsChannelMsg;)V
    .registers 6

    const v0, 0x12e844

    iput v0, p1, Lcom/bytedance/common/wschannel/model/WsChannelMsg;->channelId:I

    return-void
.end method
"#
        );

        let (patched, replacements) =
            patch_fotok_ws_logger(&smali).expect("inspect legacy WS logger owner");

        assert_eq!(replacements, 0);
        assert_eq!(patched, smali);
    }
}
