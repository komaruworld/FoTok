use crate::smali_patcher::transforms::TransformResult;
use anyhow::{Context, bail};
use regex::Regex;

const INFO_V2: &str = concat!(
    ".class public final Lcom/ss/android/ugc/profile/platform/business/header/business/",
    "info/assemble/ProfileHeaderInfoComponentV2;"
);
const ACCOUNT: &str = concat!(
    ".class public final Lcom/ss/android/ugc/profile/platform/business/header/business/",
    "info/business/userinfo/container/ProfileHeaderAccountInfoComponent;"
);
const REGISTER: &str = concat!(
    "Lcom/ss/android/ugc/profile/platform/base/component/BaseContainerComponent;",
    "->kr(Ljava/lang/String;LX/02qj;Landroid/view/View;IZ)V"
);

pub(super) fn patch_profile_stats(content: &str) -> TransformResult<'_> {
    if !matches!(crate::class_profile::tiktok_version(), "48.0.4" | "48.4.2") {
        return Ok((content.into(), 0));
    }
    register_profile_stats(content)
}

fn register_profile_stats(content: &str) -> TransformResult<'_> {
    // TikTok dispatches by componentId within each parent. A direct row needs
    // IHeaderInfoAbility, while a nested row needs IHeaderAccountInfoAbility.
    let (parent, registers, component, index) = if content.starts_with(INFO_V2) {
        (
            "user_basic_info",
            7,
            "ProfileHeaderRelationInfoComponent",
            "0x1",
        )
    } else if content.starts_with(ACCOUNT) {
        (
            "user_account_base_item",
            8,
            "ProfileHeaderRelationInfoComponentV2",
            "-0x1",
        )
    } else {
        return Ok((content.into(), 0));
    };
    let (header, reflect, register) = if crate::class_profile::tiktok_version() == "48.4.2" {
        (
            ".method public final Rt()V\n",
            "LX/035k;->LIZ(Ljava/lang/Class;)LX/0383;",
            "Lcom/ss/android/ugc/profile/platform/base/component/BaseContainerComponent;->Vt(Ljava/lang/String;LX/0383;Landroid/view/View;IZ)V",
        )
    } else {
        (
            ".method public final hr()V\n",
            "LX/02qc;->LIZ(Ljava/lang/Class;)LX/02qj;",
            REGISTER,
        )
    };
    let method = content
        .split_once(header)
        .and_then(|(_, tail)| tail.split_once(".end method"))
        .map(|(body, _)| body)
        .context("missing profile component registration method")?;
    let registration = format!(
        r#"    const-string v1, "user_relation_info"
    const-class v0, Lcom/ss/android/ugc/profile/platform/business/header/business/info/business/relationinfo/container/{component};
    invoke-static {{v0}}, {reflect}
    move-result-object v2
    const/4 v3, 0x0
    const/4 v4, {index}
    const/4 v5, 0x0
    move-object v0, p0
    invoke-virtual/range {{v0 .. v5}}, {register}

"#
    );
    let (before, _) = method
        .split_once("    return-void\n")
        .context("missing profile registration return")?;
    let patched = before.ends_with(&registration);
    if !method.starts_with(&format!("    .registers {registers}\n"))
        || !before.contains(&format!("\"{parent}\""))
        || !before.trim_end().ends_with(register)
        || method.matches("return-void").count() != 1
        || method.matches("\"user_relation_info\"").count() != usize::from(patched)
    {
        bail!("unexpected registration for {parent}");
    }
    if patched {
        return Ok((content.into(), 0));
    }
    let mut result = content.to_owned();
    let offset = content
        .find(method)
        .context("missing profile method body")?
        + before.len();
    result.insert_str(offset, &registration);
    Ok((result.into(), 1))
}

pub(in crate::smali_patcher) fn patch_fotok_profile_navigation(
    content: &str,
) -> TransformResult<'_> {
    patch_navigation_for_version(content, crate::class_profile::tiktok_version())
}

fn patch_navigation_for_version<'a>(content: &'a str, version: &str) -> TransformResult<'a> {
    if !content.starts_with(".class public final LX/0OSs;\n") {
        return Ok((content.into(), 0));
    }
    const BRIDGE: &str = "Ldev/fotok/bridge/FoTokProfileNavigation;->restoreEditor";
    if content.contains(BRIDGE) {
        return Ok((content.into(), 0));
    }
    let method_pattern = Regex::new(concat!(
        r"(?ms)^\.method public constructor <init>\(",
        r"Lcom/ss/android/ugc/profile/platform/base/data/ProfileComponents;",
        r"Lcom/ss/android/ugc/profile/platform/business/navbar/assemble/ProfileNavBarRootComponent;",
        r"\)V\n.*?^\.end method$"
    ))?;
    let method = method_pattern
        .find(content)
        .context("profile navigation constructor missing")?;
    const SUPER_CALL: &str = "    invoke-direct {p0, v0}, LX/02nj;-><init>(I)V";
    if !method.as_str().contains("    .registers 4\n")
        || method.as_str().matches(SUPER_CALL).count() != 1
    {
        bail!("unexpected profile navigation constructor register shape");
    }
    let field = match version {
        "48.4.2" => "LLJL",
        "48.0.4" => "LLJJJJJIL",
        _ => "LLJLILLLLZIIL",
    };
    let insertion = format!(
        "\n\n    iget-boolean v0, p2, Lcom/ss/android/ugc/profile/platform/base/component/BaseContainerComponent;->{field}:Z\n\n    invoke-static {{p1, v0}}, {BRIDGE}(Lcom/ss/android/ugc/profile/platform/base/data/ProfileComponents;Z)V"
    );
    let replacement = method
        .as_str()
        .replace(SUPER_CALL, &format!("{SUPER_CALL}{insertion}"));
    let mut patched = content.to_string();
    patched.replace_range(method.range(), &replacement);
    Ok((patched.into(), 1))
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn profile_navigation_uses_the_boolean_owner_field_for_each_version() {
        let callback = ".class public final LX/0OSs;\n.method public constructor <init>(Lcom/ss/android/ugc/profile/platform/base/data/ProfileComponents;Lcom/ss/android/ugc/profile/platform/business/navbar/assemble/ProfileNavBarRootComponent;)V\n    .registers 4\n    invoke-direct {p0, v0}, LX/02nj;-><init>(I)V\n    return-void\n.end method\n";
        for (version, field) in [
            ("47.1.3", "LLJLILLLLZIIL"),
            ("48.0.4", "LLJJJJJIL"),
            ("48.4.2", "LLJL"),
        ] {
            let (patched, count) = patch_navigation_for_version(callback, version).unwrap();
            assert_eq!(count, 1);
            assert!(patched.contains(&format!("BaseContainerComponent;->{field}:Z\n")));
            assert_eq!(
                patch_navigation_for_version(&patched, version).unwrap().1,
                0
            );
        }
    }

    #[test]
    fn register_only_the_missing_native_relation_component_for_each_parent() {
        for (host, registers, key, expected, index) in [
            (
                INFO_V2,
                7,
                "user_basic_info",
                "ProfileHeaderRelationInfoComponent;",
                "0x1",
            ),
            (
                ACCOUNT,
                8,
                "user_account_base_item",
                "ProfileHeaderRelationInfoComponentV2;",
                "-0x1",
            ),
        ] {
            let input = format!(
                "{host}\n.method public final hr()V\n    .registers {registers}\n    const-string v1, \"{key}\"\n    invoke-virtual/range {{v0 .. v5}}, {REGISTER}\n\n    return-void\n.end method\n"
            );
            let (patched, count) = register_profile_stats(&input).unwrap();
            assert_eq!(count, 1);
            assert_eq!(patched.matches(REGISTER).count(), 2);
            assert!(patched.contains(expected));
            assert!(patched.contains(&format!("const/4 v4, {index}")));
            assert!(!patched.contains("->components:"));
            assert_eq!(register_profile_stats(&patched).unwrap().1, 0);
            assert!(register_profile_stats(&patched.replace(expected, "Wrong;")).is_err());
            assert!(register_profile_stats(&input.replace(".registers", ".locals")).is_err());
            assert!(register_profile_stats(&input.replace(REGISTER, "other")).is_err());
            assert_eq!(
                register_profile_stats(&input.replace(host, "Lother;"))
                    .unwrap()
                    .1,
                0
            );
        }
    }
}
