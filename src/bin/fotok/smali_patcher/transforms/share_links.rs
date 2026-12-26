use super::{TransformResult, external_links::method_entry_offset, smali_class_descriptor};
use anyhow::{Context, Result, ensure};
use regex::Regex;

const BASE: &str = "Lcom/ss/android/ugc/aweme/share/base/model/BaseSharePackage;";
const POST: &str = "Lcom/ss/android/ugc/aweme/share/improve/pkg/AwemeSharePackage;";
const PACKAGE: &str = "Lcom/ss/android/ugc/aweme/sharer/model/SharePackage;";
const STRING: &str = "Ljava/lang/String;";
const DIRECT: &str = "Ldev/fotok/bridge/FoTokShareLinks;->direct(Ljava/lang/String;Lcom/ss/android/ugc/aweme/share/base/model/BaseSharePackage;)Ljava/lang/String;";
const FINISH: &str =
    "Ldev/fotok/bridge/FoTokShareLinks;->finish(Ljava/lang/String;)Ljava/lang/String;";
const PROFILE: &str = "Ldev/fotok/bridge/FoTokShareLinks;->profile(Lcom/ss/android/ugc/aweme/profile/model/User;)Ljava/lang/String;";
const ORIGINAL: &str = ":fotok_original_share";

pub(super) fn patch(content: &str) -> TransformResult<'_> {
    let version = crate::class_profile::tiktok_version();
    let newer = matches!(version, "48.0.4" | "48.4.2");
    let (profile, links) = match version {
        "48.4.2" => ("LX/1H1q;", "LX/0Qkr;"),
        "48.0.4" => ("LX/18Px;", "LX/0H1z;"),
        _ => ("LX/1713;", "LX/0IGb;"),
    };
    let owner = smali_class_descriptor(content);
    if owner == Some(POST) {
        return patch_post(content, newer);
    }
    if owner == Some(profile) {
        let signature =
            format!(" LIZ(Lcom/ss/android/ugc/aweme/profile/model/User;{STRING}){STRING}");
        let hook = format!("invoke-static {{p0}}, {PROFILE}\n    move-result-object v0");
        return guard_entry(content, &signature, &hook, "return-object v0");
    }
    if owner != Some(links) {
        return Ok((content.into(), 0));
    }
    let sync = format!(" LIZJ({STRING}{STRING}{STRING}I{BASE}){STRING}");
    let call = format!("invoke-static {{p0, p4}}, {DIRECT}\n    move-result-object v0");
    let result = guard_entry(content, &sync, &call, "return-object v0")?;
    let result = super::chain_patch(result, |text| {
        let (parameters, item, observable, just) = if version == "48.4.2" {
            (format!("I{BASE}{STRING}I"), "p4", "LX/06Hb;", "LX/1Gzx;")
        } else if newer {
            (format!("I{BASE}{STRING}I"), "p4", "LX/06js;", "LX/1Rzh;")
        } else {
            (format!("{BASE}I"), "p3", "LX/055Z;", "LX/1G4I;")
        };
        let signature = format!(" LJ({STRING}{STRING}{STRING}{parameters}){observable}");
        let call = format!("invoke-static {{p0, {item}}}, {DIRECT}\n    move-result-object v0");
        let emit = format!(
            "invoke-static {{v0}}, {observable}->LJIILIIL(Ljava/lang/Object;){just}\n    move-result-object v0\n    return-object v0"
        );
        guard_entry(text, &signature, &call, &emit)
    })?;
    super::chain_patch(result, |text| {
        let signature = format!(" LIZ(Landroid/os/Bundle;{STRING}){STRING}");
        let (start, method) = method_body(text, &signature)?;
        if method.contains(FINISH) {
            return Ok((text.into(), 0));
        }
        let returns = Regex::new(r"(?m)^([ \t]*)return-object ([vp]\d+)[ \t]*$")?;
        ensure!(returns.is_match(method), "missing decorated share URL");
        let replacement = format!(
            "${{1}}invoke-static/range {{$2 .. $2}}, {FINISH}\n    move-result-object $2\n    return-object $2"
        );
        let mut patched = text.to_owned();
        patched.replace_range(
            start..start + method.len(),
            &returns.replace_all(method, replacement),
        );
        Ok((patched.into(), 1))
    })
}

fn patch_post(content: &str, newer: bool) -> TransformResult<'_> {
    let updated = crate::class_profile::tiktok_version() == "48.4.2";
    let (channel, companion) = if updated {
        ("LX/0QHm;", "LX/1H6o;")
    } else if newer {
        ("LX/0Ivp;", "LX/0Isb;")
    } else {
        ("LX/0IEK;", "LX/0IAt;")
    };
    let callback = "Lkotlin/jvm/functions/Function2;";
    let name = if updated { "LJIIZILJ" } else { "LJIILLIIL" };
    let (start, method) = method_body(content, &format!(" {name}({channel}{callback})V"))?;
    if method.contains(DIRECT) {
        return Ok((content.into(), 0));
    }
    // Both apps compute the per-channel caption before consulting their cached short links.
    let caption = Regex::new(&format!(
        r"->LIZ\({channel}{STRING}{STRING}\){STRING}\s+(?:\.line \d+\s+)*move-result-object (v\d+)"
    ))?;
    let capture = caption.captures(method).context("missing share caption")?;
    let end = start + capture.get(0).unwrap().end();
    let extra = if newer { STRING } else { "" };
    let end_reg = if newer { "v6" } else { "v5" };
    let optional = if newer { "    const/4 v6, 0x0\n" } else { "" };
    let caption_reg = &capture[1];
    let package = if updated {
        ensure!(
            method[..end - start].contains("move-object/from16 v6, p0") && caption_reg == "v8",
            "unexpected share package registers"
        );
        "v6"
    } else {
        "p0"
    };
    let move_arg = if updated {
        "move-object/from16"
    } else {
        "move-object"
    };
    let hook = format!(
        "
    iget-object v0, {package}, {BASE}->url:{STRING}
    invoke-static {{v0, {package}}}, {DIRECT}
    move-result-object v0
    if-eqz v0, {ORIGINAL}
    move-object/from16 v3, {caption_reg}
    iget-object v1, {package}, {BASE}->itemType:{STRING}
    {move_arg} v2, p1
    {move_arg} v4, p0
    {move_arg} v5, p2
{optional}    invoke-static/range {{v0 .. {end_reg}}}, {companion}->LIZ({STRING}{STRING}{channel}{STRING}{PACKAGE}{callback}{extra})V
    return-void
    {ORIGINAL}
"
    );
    let mut patched = content.to_owned();
    patched.insert_str(end, &hook);
    Ok((patched.into(), 1))
}

fn method_body<'a>(content: &'a str, signature: &str) -> Result<(usize, &'a str)> {
    let header = content
        .lines()
        .find(|line| line.starts_with(".method ") && line.ends_with(signature))
        .with_context(|| format!("missing share method {signature}"))?;
    let start = content.find(header).unwrap();
    let (body, _) = content[start..]
        .split_once(".end method")
        .context("unterminated share method")?;
    Ok((start, body))
}

fn guard_entry<'a>(
    content: &'a str,
    signature: &str,
    call: &str,
    success: &str,
) -> TransformResult<'a> {
    let (start, method) = method_body(content, signature)?;
    if method.contains(ORIGINAL) {
        return Ok((content.into(), 0));
    }
    let entry = start + method_entry_offset(method, signature)?;
    let mut patched = content.to_owned();
    patched.insert_str(
        entry,
        &format!("    {call}\n    if-eqz v0, {ORIGINAL}\n    {success}\n    {ORIGINAL}\n"),
    );
    Ok((patched.into(), 1))
}
