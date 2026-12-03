use std::fs;
use std::path::PathBuf;

fn project_root() -> PathBuf {
    PathBuf::from(env!("CARGO_MANIFEST_DIR"))
}

#[test]
fn rss_message_uses_integer_server_status() {
    let protocol = fs::read_to_string(
        project_root().join("android/smali/dev/fotok/bridge/rss/FoTokRssFakeMsgProtocol.smali"),
    )
    .expect("read RSS fake message protocol");

    assert!(
        protocol.contains(
            "invoke-virtual {v2, p1}, LX/0BVO;->setMsgStatus(I)V\n\n    \
             const/4 p1, 0x0\n\n    \
             invoke-virtual {v2, p1}, LX/0BVO;->setSvrStatus(I)V"
        ),
        "RSS messages must pass an integer zero to setSvrStatus"
    );
    assert!(
        !protocol.contains("invoke-virtual {v2, v4}, LX/0BVO;->setSvrStatus(I)V"),
        "the rich-text list register cannot be used as an integer server status"
    );
}

#[test]
fn rss_message_carries_its_sender_identity() {
    let bridge_root = project_root().join("android/smali/dev/fotok/bridge");
    let protocol = fs::read_to_string(bridge_root.join("rss/FoTokRssFakeMsgProtocol.smali"))
        .expect("read RSS fake message protocol");
    let person = fs::read_to_string(bridge_root.join("rss/FoTokRssPerson.smali"))
        .expect("read RSS person bridge");

    assert!(protocol.contains("FoTokRssPerson;->displayName"));
    assert!(protocol.contains("FoTokRssPerson;->messageAvatarUrl"));
    assert!(
        protocol
            .contains("LX/1IOx;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V")
    );
    assert!(protocol.contains("LX/0BVO;->setSenderInfo(LX/1IOx;)V"));
    assert!(person.contains(
        ".method public static messageAvatarUrl(Landroid/content/Context;)Ljava/lang/String;"
    ));
    assert!(person.contains("FoTokRssPerson;->materializedAvatarUrl"));
}
