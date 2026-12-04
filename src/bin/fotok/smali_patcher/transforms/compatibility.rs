use std::{collections::BTreeMap, sync::LazyLock};

use crate::smali_patcher::bridge::class_names::ClassNames;

static CLASSES: LazyLock<BTreeMap<String, String>> = LazyLock::new(|| {
    serde_json::from_str(include_str!("../../../../../compat/48.0.4/hooks.json")).unwrap()
});
static NAMES: LazyLock<(ClassNames, ClassNames)> = LazyLock::new(|| {
    let mut backward: BTreeMap<String, String> = CLASSES
        .iter()
        .map(|(old, new)| (new.clone(), old.clone()))
        .collect();
    for old in CLASSES.keys() {
        if !backward.contains_key(old) {
            backward.insert(old.clone(), format!("Lfotok/compat/{}", &old[1..]));
        }
    }
    let forward = backward
        .iter()
        .map(|(new, old)| (old.clone(), new.clone()))
        .collect();
    (ClassNames::new(&backward), ClassNames::new(&forward))
});

pub(super) fn uses_legacy(name: &str) -> bool {
    crate::class_profile::tiktok_version() == "48.0.4"
        && !name.starts_with("tint ")
        && !matches!(
            name,
            "install privacy guards"
                | "show all chat bubbles"
                | "filter notification likes"
                | "add sticker download action"
                | "remember playback speed"
                | "add profile UID action"
                | "add chat UID title"
        )
}

pub(super) fn normalize(content: &str) -> String {
    members(&NAMES.0.render(content))
}

pub(super) fn restore(content: &str) -> String {
    NAMES.1.render(&members(content)).into_owned()
}

fn members(content: &str) -> String {
    let mut result = content.to_owned();
    let class = content
        .lines()
        .find(|line| line.starts_with(".class "))
        .and_then(|line| line.split_whitespace().last())
        .unwrap_or_default();
    for (owner, old, new) in [
        ("LX/19ln;", "LIZLLL()LX/0TWr;", "LJLJJL()Lnx7/a;"),
        (
            "Lcom/ss/android/ugc/aweme/im/customize/wallpaper/vm/WallpaperSettingsViewModel;",
            "w83(ZLX/03Vg;)Ljava/lang/Object;",
            "ba3(ZLX/03Vg;)Ljava/lang/Object;",
        ),
        ("LX/0IIu;", "LJII()I", "LJFF()I"),
        ("LX/0IIu;", "LJIIIIZZ()I", "LJIIJJI()I"),
        (
            "LX/0IIu;",
            "LJIILJJIL(Landroid/content/Context;Lcom/ss/android/ugc/aweme/share/base/model/BaseSharePackage;)V",
            "LJJIJL(Landroid/content/Context;Lcom/ss/android/ugc/aweme/share/base/model/BaseSharePackage;)V",
        ),
        (
            "LX/0IIu;",
            "LJIJI(Landroid/widget/TextView;)V",
            "LJJJ(Landroid/widget/TextView;)V",
        ),
        ("LX/0IDD;", "LJJ()V", "LJIJJ()V"),
        ("LX/0IDD;", "LJJJJLL()V", "LJJJJJ()V"),
        (
            "LX/0Bcu;",
            "LIZJ(Z)Ljava/util/List;",
            "LIZIZ(Z)Ljava/util/List;",
        ),
        (
            "LX/1Dnz;",
            "LJI()Ljava/util/List;",
            "LJIILLIIL()Ljava/util/List;",
        ),
        (
            "Lcom/ss/android/ugc/aweme/im/chatlist/impl/ui/viewholder/chatlistvo/ChatListSingleChatVH;",
            "e8(LX/0BcL;I)V",
            "M7(LX/0BcL;I)V",
        ),
        (
            "Lcom/ss/android/ugc/aweme/im/sdk/chat/ui/viewholder/RecallMessageReusedUISlotAssem;",
            "ur(LX/0BVO;Ljava/lang/String;)V",
            "Er(LX/0BVO;Ljava/lang/String;)V",
        ),
        (
            "Lcom/ss/android/ugc/aweme/im/sdk/chat/ui/viewholder/RecallMessageReusedUISlotAssem;",
            "wr(LX/0BVO;ZZ)V",
            "Ir(LX/0BVO;ZZ)V",
        ),
        (
            "LX/17TG;",
            "LIZJ(LX/17Bg;)Ljava/util/List;",
            "LIZIZ(LX/17Bg;)Ljava/util/List;",
        ),
        (
            "Lcom/ss/android/ugc/aweme/im/sdk/chat/ui/adapter/MessageListLongPressAssem;",
            "EF1(LX/1Dpp;)V",
            "oZ2(LX/1Dpp;)V",
        ),
    ] {
        let swap = |text: String, from: String, to: String| {
            text.replace(&from, "__FOTOK_MEMBER__")
                .replace(&to, &from)
                .replace("__FOTOK_MEMBER__", &to)
        };
        result = swap(result, format!("{owner}->{old}"), format!("{owner}->{new}"));
        if class == owner {
            result = swap(result, format!(" {old}\n"), format!(" {new}\n"));
        }
    }
    result
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn current_and_reused_class_names_round_trip_without_collisions() {
        let source = ".class public final LX/0Izt;\n.super Ljava/lang/Object;\n.field public foreign:LX/0IIu;\n.method public final LJIIJJI()I\n    .registers 2\n    const/4 v0, 0x0\n    return v0\n.end method\n";
        let normalized = normalize(source);
        assert!(normalized.contains(".class public final LX/0IIu;"));
        assert!(!normalized.contains("foreign:LX/0IIu;"));
        assert!(normalized.contains(".method public final LJIIIIZZ()I"));
        assert_eq!(restore(&normalized), source);
        let patched = normalized.replace(
            "return v0",
            "invoke-static {v0}, Ldev/fotok/bridge/Probe;->record(I)V\n    return v0",
        );
        let restored = restore(&patched);
        assert!(restored.contains("foreign:LX/0IIu;"));
        assert!(!restored.contains("Lfotok/compat/"));
        assert!(restored.contains(".method public final LJIIJJI()I"));
        assert!(restored.contains("Probe;->record(I)V"));
    }
}
