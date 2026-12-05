use crate::smali_patcher::transforms::TransformResult;
use anyhow::{Context, bail};
use regex::Regex;

pub(in crate::smali_patcher) fn patch_fotok_profile_navigation(
    content: &str,
) -> TransformResult<'_> {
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
    let field = if crate::class_profile::tiktok_version() == "48.0.4" {
        "LLJJJJJIL"
    } else {
        "LLJLILLLLZIIL"
    };
    let insertion = concat!(
        "\n\n    iget-boolean v0, p2, ",
        "Lcom/ss/android/ugc/profile/platform/base/component/BaseContainerComponent;->LLJLILLLLZIIL:Z\n\n",
        "    invoke-static {p1, v0}, Ldev/fotok/bridge/FoTokProfileNavigation;->",
        "restoreEditor(Lcom/ss/android/ugc/profile/platform/base/data/ProfileComponents;Z)V"
    );
    let insertion = insertion.replace("LLJLILLLLZIIL", field);
    let replacement = method
        .as_str()
        .replace(SUPER_CALL, &format!("{SUPER_CALL}{insertion}"));
    let mut patched = content.to_string();
    patched.replace_range(method.range(), &replacement);
    Ok((patched.into(), 1))
}
