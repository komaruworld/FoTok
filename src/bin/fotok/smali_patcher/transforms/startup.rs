use crate::smali_patcher::transforms::TransformResult;
use regex::Regex;

pub(in crate::smali_patcher) fn patch_fotok_rss_scheduler_start(
    content: &str,
) -> TransformResult<'_> {
    if !content.contains(".super Landroid/app/Application;")
        || !content.contains("attachBaseContext(Landroid/content/Context;)V")
    {
        return Ok((content.into(), 0));
    }

    let mut insertion = String::new();
    if !content.contains("FoTokViewInspector;->registerApplication(Landroid/app/Application;)V") {
        insertion.push_str(
            "    invoke-static/range {p0 .. p0}, Ldev/fotok/bridge/FoTokViewInspector;->registerApplication(Landroid/app/Application;)V\n\n",
        );
    }
    if !content.contains("FoTokRssScheduler;->start(Landroid/content/Context;)V") {
        insertion.push_str(
            "    invoke-static/range {p1 .. p1}, Ldev/fotok/bridge/FoTokRssScheduler;->start(Landroid/content/Context;)V\n\n",
        );
    }
    if !content.contains("FoTokStreakScheduler;->start(Landroid/content/Context;)V") {
        insertion.push_str(
            "    invoke-static/range {p1 .. p1}, Ldev/fotok/bridge/FoTokStreakScheduler;->start(Landroid/content/Context;)V\n\n",
        );
    }

    if insertion.is_empty() {
        return Ok((content.into(), 0));
    }

    let method_pattern = Regex::new(
        r#"(?s)(?P<method>\.method\s+[^\n]*attachBaseContext\(Landroid/content/Context;\)V\s+\.registers\s+\d+.*?\.end method)"#,
    )?;
    let Some(method_match) = method_pattern.find(content) else {
        return Ok((content.into(), 0));
    };
    let method = method_match.as_str();
    if !method.contains("Landroid/app/Application;->attachBaseContext(Landroid/content/Context;)V")
    {
        return Ok((content.into(), 0));
    }

    let return_pattern = Regex::new(r#"(?m)(?P<indent>\s*)return-void"#)?;
    let Some(return_captures) = return_pattern.captures(method) else {
        return Ok((content.into(), 0));
    };
    let return_match = return_captures.get(0).expect("return capture");
    let indent = return_captures
        .name("indent")
        .expect("indent capture")
        .as_str();

    let insertion = format!("{}{}{}", indent, insertion, return_match.as_str());

    let mut patched_method = String::with_capacity(method.len() + insertion.len());
    patched_method.push_str(&method[..return_match.start()]);
    patched_method.push_str(&insertion);
    patched_method.push_str(&method[return_match.end()..]);

    let mut patched = String::with_capacity(content.len() + insertion.len());
    patched.push_str(&content[..method_match.start()]);
    patched.push_str(&patched_method);
    patched.push_str(&content[method_match.end()..]);

    let replacements = if insertion.contains("FoTokViewInspector;->registerApplication(") {
        1
    } else {
        0
    } + if insertion.contains("FoTokRssScheduler;->start(") {
        1
    } else {
        0
    } + if insertion.contains("FoTokStreakScheduler;->start(") {
        1
    } else {
        0
    };

    Ok((patched.into(), replacements))
}
