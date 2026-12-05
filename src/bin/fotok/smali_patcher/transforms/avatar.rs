use crate::smali_patcher::transforms::TransformResult;
use anyhow::bail;
use regex::Regex;

pub(in crate::smali_patcher) fn patch_fotok_avatar_activity(content: &str) -> TransformResult<'_> {
    let target = ["EnlargeAvatarActivity", "EnlargeAvatarOptActivity"]
        .iter()
        .any(|name| {
            content.starts_with(&format!(
                ".class public final Lcom/ss/android/ugc/profile/business/ur/enlarge/{name};\n"
            ))
        });
    if !target {
        return Ok((content.into(), 0));
    }
    let pattern = Regex::new(
        r"(?ms)^\.method public final (onResume\(\)|onWindowFocusChanged\(Z\))V\n.*?^\.end method$",
    )?;
    let methods = pattern.find_iter(content).collect::<Vec<_>>();
    if methods.len() != 2 {
        bail!("avatar activity must expose resume and window-focus callbacks");
    }
    let mut patched = content.to_string();
    let mut replacements = 0;
    for method in methods.into_iter().rev() {
        if method.as_str().contains("FoTokAvatarDownload;->attach(") {
            continue;
        }
        if method.as_str().matches("    return-void").count() != 1 {
            bail!("unexpected avatar lifecycle return shape");
        }
        let focus = method.as_str().contains("onWindowFocusChanged(Z)V");
        let guard = if focus {
            "    if-eqz p1, :fotok_avatar_focus_done\n\n"
        } else {
            ""
        };
        let label = if focus {
            "    :fotok_avatar_focus_done\n"
        } else {
            ""
        };
        let insertion = format!(
            "{guard}    invoke-static/range {{p0 .. p0}}, \
             Ldev/fotok/bridge/FoTokAvatarDownload;->attach(Landroid/app/Activity;)V\n\n\
             {label}    return-void"
        );
        patched.replace_range(
            method.range(),
            &method.as_str().replace("    return-void", &insertion),
        );
        replacements += 1;
    }
    Ok((patched.into(), replacements))
}
