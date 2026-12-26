use std::{borrow::Cow, collections::BTreeMap, sync::LazyLock};

use aho_corasick::AhoCorasick;

use crate::smali_patcher::bridge::class_names::ClassNames;

static CLASSES: LazyLock<BTreeMap<String, String>> = LazyLock::new(|| {
    if crate::class_profile::tiktok_version() == "48.4.2" {
        return crate::class_profile::hook_classes().clone();
    }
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
    matches!(crate::class_profile::tiktok_version(), "48.0.4" | "48.4.2")
        && !(name == "format comment timestamps"
            && crate::class_profile::tiktok_version() == "48.4.2")
        && !name.starts_with("tint ")
        && !matches!(
            name,
            "install privacy guards"
                | "use direct share links"
                | "show all chat bubbles"
                | "filter notification likes"
                | "add sticker download action"
                | "remember playback speed"
                | "add profile UID action"
                | "add chat UID title"
                | "apply Android wallpaper colors"
        )
}

pub(super) fn normalize(content: &str) -> String {
    members(NAMES.0.render(content)).into_owned()
}

pub(super) fn restore(content: &str) -> String {
    NAMES
        .1
        .render(&members(Cow::Borrowed(content)))
        .into_owned()
}

const MEMBER_NAMES: &[(&str, &str, &str)] = &[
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
];

struct MemberSwaps {
    matcher: AhoCorasick,
    names: Vec<String>,
}

impl MemberSwaps {
    fn new(names: Vec<String>) -> Self {
        let matcher = AhoCorasick::new(&names).expect("valid member names");
        Self { matcher, names }
    }

    fn apply<'a>(&self, source: Cow<'a, str>) -> Cow<'a, str> {
        let mut output = String::new();
        let mut copied = 0;
        for found in self.matcher.find_iter(source.as_ref()) {
            output.push_str(&source[copied..found.start()]);
            // Old and new spellings are adjacent in the pattern table.
            output.push_str(&self.names[found.pattern().as_usize() ^ 1]);
            copied = found.end();
        }
        if copied == 0 {
            return source;
        }
        output.push_str(&source[copied..]);
        Cow::Owned(output)
    }
}

fn member_names() -> &'static [(&'static str, &'static str, &'static str)] {
    if crate::class_profile::tiktok_version() == "48.4.2" {
        return &[
            (
                "LX/0Bcu;",
                "LIZJ(Z)Ljava/util/List;",
                "Z5(Z)Ljava/util/List;",
            ),
            (
                "LX/1Dnz;",
                "LJI()Ljava/util/List;",
                "LJIILJJIL()Ljava/util/List;",
            ),
            (
                "Lcom/ss/android/ugc/aweme/im/chatlist/impl/ui/viewholder/chatlistvo/ChatListSingleChatVH;",
                "e8(LX/0BcL;I)V",
                "w8(LX/0BcL;I)V",
            ),
            (
                "Lcom/ss/android/ugc/aweme/im/core/chatlist/impl/engine/ChatListEngine;",
                "LJJIZ(LX/0Bcu;Ljava/util/Collection;Ljava/lang/String;ZZ)V",
                "LJJIJIIJI(LX/0Bcu;Ljava/util/Collection;Ljava/lang/String;ZZ)V",
            ),
            (
                "Lcom/ss/android/ugc/aweme/im/customize/wallpaper/vm/WallpaperSettingsViewModel;",
                "w83(ZLX/03Vg;)Ljava/lang/Object;",
                "Cb3(ZLX/03Vg;)Ljava/lang/Object;",
            ),
            ("LX/0IIu;", "LJIIIIZZ()I", "LJIIJJI()I"),
            (
                "LX/0IIu;",
                "LJIJI(Landroid/widget/TextView;)V",
                "LJJIL(Landroid/widget/TextView;)V",
            ),
            ("LX/0IDD;", "LJJ()V", "LJIJJLI()V"),
            ("LX/0IDD;", "LJJJJLL()V", "LJJJJJL()V"),
        ];
    }
    MEMBER_NAMES
}

static REFERENCES: LazyLock<MemberSwaps> = LazyLock::new(|| {
    MemberSwaps::new(
        member_names()
            .iter()
            .flat_map(|(owner, old, new)| [format!("{owner}->{old}"), format!("{owner}->{new}")])
            .collect(),
    )
});

static DECLARATIONS: LazyLock<BTreeMap<&str, MemberSwaps>> = LazyLock::new(|| {
    let mut by_owner = BTreeMap::<_, Vec<_>>::new();
    for &(owner, old, new) in member_names() {
        by_owner
            .entry(owner)
            .or_default()
            .extend([format!(" {old}\n"), format!(" {new}\n")]);
    }
    by_owner
        .into_iter()
        .map(|(owner, names)| (owner, MemberSwaps::new(names)))
        .collect()
});

fn members(content: Cow<'_, str>) -> Cow<'_, str> {
    let declarations = content
        .lines()
        .find(|line| line.starts_with(".class "))
        .and_then(|line| line.split_whitespace().last())
        .and_then(|owner| DECLARATIONS.get(owner));
    let result = REFERENCES.apply(content);
    if let Some(swaps) = declarations {
        return swaps.apply(result);
    }
    result
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn member_swaps_exchange_both_names_only_in_their_owner() {
        let body = ".class public LX/0IIu;\n.method public LJII()I\n.method public LJFF()I\nLX/0IIu;->LJII()I LX/0IIu;->LJFF()I";
        let expected = ".class public LX/0IIu;\n.method public LJFF()I\n.method public LJII()I\nLX/0IIu;->LJFF()I LX/0IIu;->LJII()I";
        assert_eq!(members(body.into()), expected);
        assert_eq!(members(expected.into()), body);
        let unrelated = ".class public LX/Other;\n.method public LJII()I\n";
        assert!(matches!(members(unrelated.into()), Cow::Borrowed(_)));
    }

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
