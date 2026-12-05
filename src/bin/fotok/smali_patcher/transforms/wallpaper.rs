use crate::smali_patcher::transforms::TransformResult;
use anyhow::{Context, Result, bail};
use regex::Regex;

const LOG_MARKER: &str = "# FOTOK_WALLPAPER_PERMISSION_LOG";

pub(in crate::smali_patcher) fn patch_fotok_wallpaper_diagnostics(
    content: &str,
) -> TransformResult<'_> {
    let (signature, minimum_registers, repository) = if content.contains(
        "Lcom/ss/android/ugc/aweme/api/WallpaperCheckPermissionResponse;->canUploadCustomWallpaper:Z",
    ) && content.contains("checkAlbumPermission convId=")
    {
        (
            ".method public final LIZ(Ljava/lang/String;LX/03Vg;)Ljava/lang/Object;",
            11,
            true,
        )
    } else if content.contains(concat!(
        ".class public final Lcom/ss/android/ugc/aweme/im/customize/",
        "wallpaper/vm/WallpaperSettingsViewModel;"
    )) && content.contains("checkAlbumPermission.fail msg=")
    {
        (
            ".method public final w83(ZLX/03Vg;)Ljava/lang/Object;",
            5,
            false,
        )
    } else {
        return Ok((content.into(), 0));
    };

    let pattern = Regex::new(&format!(
        "(?ms)^{}\\r?\\n.*?^\\.end method$",
        regex::escape(signature)
    ))?;
    let methods = pattern.find_iter(content).collect::<Vec<_>>();
    if methods.len() != 1 {
        bail!("wallpaper permission diagnostics require one target method");
    }
    let method_match = methods[0];
    let method = method_match.as_str();
    if method.contains(LOG_MARKER) {
        return Ok((content.into(), 0));
    }
    let registers = Regex::new(r"(?m)^    \.registers (\d+)\r?$")?;
    let register_count = registers
        .captures(method)
        .context("wallpaper permission method has no register directive")?[1]
        .parse::<usize>()?;
    if register_count < minimum_registers {
        bail!("wallpaper permission diagnostics would overwrite parameter registers");
    }

    let patched_method = if repository {
        patch_permission_verdict(method)?
    } else {
        patch_permission_failure(method)?
    };
    let mut patched = content.to_string();
    patched.replace_range(method_match.range(), &patched_method);
    Ok((patched.into(), 1))
}

fn patch_permission_verdict(method: &str) -> Result<String> {
    const VERDICT_RETURN: &str = "    return-object v7";
    const MISSING_CHAT_RETURN: &str = "    return-object v1";
    if method.matches(VERDICT_RETURN).count() != 1
        || method.matches(MISSING_CHAT_RETURN).count() != 1
        || !method.contains("no shortId -> Denied(GENERIC)")
    {
        bail!("wallpaper album permission repository has an unexpected verdict shape");
    }
    // The verdict contains the reason and optional server message, without chat IDs.
    let verdict_log = format!(
        "    {LOG_MARKER}\n\
         \n    const-string v0, \"FoTokWallpaper\"\n\
         \n    invoke-virtual {{v7}}, Ljava/lang/Object;->toString()Ljava/lang/String;\n\
         \n    move-result-object v1\n\
         \n    invoke-static {{v0, v1}}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I\n\
         \n{VERDICT_RETURN}"
    );
    let missing_chat_log = format!(
        "    const-string v0, \"FoTokWallpaper\"\n\
         \n    const-string v2, \"Album permission: missing conversation short ID\"\n\
         \n    invoke-static {{v0, v2}}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I\n\
         \n{MISSING_CHAT_RETURN}"
    );
    Ok(method
        .replace(VERDICT_RETURN, &verdict_log)
        .replace(MISSING_CHAT_RETURN, &missing_chat_log))
}

fn patch_permission_failure(method: &str) -> Result<String> {
    const FAILURE_BUILDER: &str = concat!(
        "    invoke-static {}, LX/02mq;->LIZ()Ljava/lang/StringBuilder;\n\n",
        "    move-result-object v1\n\n",
        "    const-string v0, \"checkAlbumPermission.fail msg=\""
    );
    if method.matches(FAILURE_BUILDER).count() != 1 {
        bail!("wallpaper album permission failure has an unexpected exception shape");
    }
    let failure_log = format!(
        "    {LOG_MARKER}\n\
         \n    const-string v0, \"FoTokWallpaper\"\n\
         \n    invoke-virtual {{v2}}, Ljava/lang/Object;->getClass()Ljava/lang/Class;\n\
         \n    move-result-object v1\n\
         \n    invoke-virtual {{v1}}, Ljava/lang/Class;->getName()Ljava/lang/String;\n\
         \n    move-result-object v1\n\
         \n    invoke-static {{v0, v1}}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I\n\
         \n{FAILURE_BUILDER}"
    );
    Ok(method.replace(FAILURE_BUILDER, &failure_log))
}
