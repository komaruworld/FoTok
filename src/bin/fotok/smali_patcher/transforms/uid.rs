use crate::smali_patcher::transforms::TransformResult;
use std::sync::LazyLock;

use regex::Regex;

use crate::class_profile::classes;

const CHAT_TEXT_ASSEM: &str =
    "Lcom/ss/android/ugc/aweme/im/sdk/chatdetail/refactor/assem/ChatTextAssem;";
const UID_ACTION: &str = "Ldev/fotok/bridge/FoTokCopyUidAction;";
static PROFILE_MENU: LazyLock<Regex> = LazyLock::new(|| {
    Regex::new(concat!(
        r"(?m)^    invoke-virtual \{v5, v8\}, Ljava/util/ArrayList;->addAll\(Ljava/util/Collection;\)Z\r?\n",
        r"\s*new-instance v1, (?P<group>L[^;\r\n]+;)\r?\n",
        r"\s*sget-object v0, (?P<layout>L[^;\r\n]+;)->VERTICAL_NEW:(?P<layout_type>L[^;\r\n]+;)\r?\n",
        r"\s*invoke-direct \{v1, v0, v5\}, (?P<constructor>L[^;\r\n]+;)-><init>\((?P<argument>L[^;\r\n]+;)Ljava/util/List;\)V",
    ))
    .expect("valid UID menu pattern")
});

static TITLE_LOOKUP: LazyLock<Regex> = LazyLock::new(|| {
    Regex::new(concat!(
        r"(?m)^    invoke-static \{v0\}, L[^;\r\n]+;->LJIIJJI\(I\)Ljava/lang/String;\r?\n",
        r"\s*move-result-object v1\r?\n",
        r"\s*(?P<length_check>    invoke-virtual \{v1\}, Ljava/lang/String;->length\(\)I)",
    ))
    .expect("valid UID title pattern")
});

static TAG_LOOKUP: LazyLock<Regex> = LazyLock::new(|| {
    Regex::new(concat!(
        r"(?mR)^(?P<accessor>    invoke-virtual \{v5\}, (?P<assem>L[^;\r\n]+;)->[^\s(]+\(\)(?P<result>L[^;\r\n]+;))\r?\n",
        r"\s*move-result-object v0\r?\n",
        r"\s*iget-object v4, v0, (?P<owner>L[^;\r\n]+;)->LJ:Ljava/lang/String;[ \t]*$",
    ))
    .expect("valid UID tag pattern")
});

pub(in crate::smali_patcher) fn patch_fotok_profile_uid_copy_action(
    content: &str,
) -> TransformResult<'_> {
    if content.contains(UID_ACTION) || !content.contains("->VERTICAL_NEW:") {
        return Ok((content.into(), 0));
    }
    let Some(class) = super::smali_class_descriptor(content) else {
        return Ok((content.into(), 0));
    };
    let mut groups = PROFILE_MENU.captures_iter(content).filter(|group| {
        group["group"] == group["constructor"]
            && group["layout"] == group["layout_type"]
            && group["layout"] == group["argument"]
    });
    let Some(group) = groups.next().filter(|_| groups.next().is_none()) else {
        return Ok((content.into(), 0));
    };
    let start = group.get(0).expect("vertical menu group").start();
    let method_start = content[..start].rfind("\n.method ").unwrap_or(0);
    let method = &content[method_start..start];
    let loads_user = ["LLJJIJI", "LLJJJIL"].iter().any(|field| {
        method.contains(&format!(
            "    iget-object v7, v4, {class}->{field}:Lcom/ss/android/ugc/aweme/im/contacts/api/model/IMUser;"
        ))
    });
    if !loads_user
        || !method.contains("invoke-virtual {v7}, Lcom/ss/android/ugc/aweme/im/common/model/BaseContact;->getUid()Ljava/lang/String;")
    {
        return Ok((content.into(), 0));
    }
    let insertion = content[start..].find('\n').expect("group line end") + start + 1;
    let mut patched = content.to_owned();
    patched.insert_str(
        insertion,
        concat!(
            "\n    new-instance v0, Ldev/fotok/bridge/FoTokCopyUidAction;\n\n",
            "    invoke-direct {v0, v7}, Ldev/fotok/bridge/FoTokCopyUidAction;-><init>(Lcom/ss/android/ugc/aweme/im/contacts/api/model/IMUser;)V\n\n",
            "    invoke-static {v5, v0}, Ldev/fotok/bridge/FoTokFeedFilter;->addIfAllowed(Ljava/util/List;Ljava/lang/Object;)Z\n",
        ),
    );

    Ok((patched.into(), 1))
}

pub(in crate::smali_patcher) fn patch_fotok_chat_detail_copy_uid_title(
    content: &str,
) -> TransformResult<'_> {
    if super::smali_class_descriptor(content) != Some(CHAT_TEXT_ASSEM)
        || !content.contains("->setTitle(Ljava/lang/CharSequence;)V")
    {
        return Ok((content.into(), 0));
    }
    let action = classes().resolve("LX/0nk1;");
    let mut tag_reads = TAG_LOOKUP.captures_iter(content).filter(|tag| {
        &tag["assem"] == CHAT_TEXT_ASSEM && &tag["result"] == action && &tag["owner"] == action
    });
    let Some(tag) = tag_reads.next().filter(|_| tag_reads.next().is_none()) else {
        return Ok((content.into(), 0));
    };
    let tag_accessor = &tag["accessor"];
    let tag_read = tag.get(0).expect("UID tag read");
    let method_start = content[..tag_read.start()].rfind("\n.method ").unwrap_or(0);
    let method_prefix = &content[method_start..tag_read.start()];

    let mut patched = content.to_owned();
    let mut replacements = 0;

    if !content.contains("FoTokCopyUidAction;->middleLabelFor(Ljava/lang/String;)") {
        let tag_injection = format!(
            "\n\n    invoke-static {{v4}}, {UID_ACTION}->middleLabelFor(Ljava/lang/String;)Ljava/lang/String;\n\n    move-result-object v4"
        );
        patched.insert_str(tag_read.end(), &tag_injection);
        replacements += 1;
    }
    let mut titles = TITLE_LOOKUP.captures_iter(method_prefix);
    if let Some(title) = titles.next().filter(|_| titles.next().is_none())
        && !content.contains("FoTokCopyUidAction;->titleFor(Ljava/lang/String;")
    {
        let length_check = title.name("length_check").expect("title length check");
        let title_injection = format!(
            "{tag_accessor}\n\n    move-result-object v0\n\n    iget-object v0, v0, {action}->LJ:Ljava/lang/String;\n\n    invoke-static {{v1, v0}}, {UID_ACTION}->titleFor(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;\n\n    move-result-object v1\n\n"
        );
        patched.insert_str(method_start + length_check.start(), &title_injection);
        replacements += 1;
    }

    Ok((patched.into(), replacements))
}
