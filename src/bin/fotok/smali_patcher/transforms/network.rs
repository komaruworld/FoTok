use crate::smali_patcher::transforms::TransformResult;
use regex::{Captures, Regex};

pub(in crate::smali_patcher) fn patch_fotok_http_logger(content: &str) -> TransformResult<'_> {
    if !content.contains(".class public Lorg/chromium/CronetClient;")
        || content.contains("FoTokHttpLogger;->wrap(Ljava/net/HttpURLConnection;)")
    {
        return Ok((content.into(), 0));
    }

    let method_pattern = Regex::new(
        r#"(?s)\.method public openConnection\(Landroid/content/Context;Ljava/lang/String;ZLjava/lang/String;L[^;]+;Lcom/bytedance/frameworks/baselib/network/http/cronet/ICronetAppProvider;\)Ljava/net/HttpURLConnection;.*?\.end method"#,
    )?;
    let return_pattern =
        Regex::new(r#"(?m)^(?P<indent>\s*)return-object (?P<register>[vp]\d+)\s*$"#)?;
    let mut replacements = 0usize;

    let patched = method_pattern
        .replace_all(content, |captures: &Captures<'_>| {
            let method = captures.get(0).expect("openConnection method").as_str();
            return_pattern
                .replace_all(method, |return_captures: &Captures<'_>| {
                    replacements += 1;
                    let indent = return_captures.name("indent").expect("indent").as_str();
                    let register = return_captures
                        .name("register")
                        .expect("return register")
                        .as_str();
                    format!(
                        "{indent}invoke-static {{{register}}}, Ldev/fotok/bridge/FoTokHttpLogger;->wrap(Ljava/net/HttpURLConnection;)Ljava/net/HttpURLConnection;\n\n{indent}move-result-object {register}\n\n{indent}return-object {register}"
                    )
                })
                .into_owned()
        })
        .into_owned();

    if replacements == 0 {
        return Ok((content.into(), 0));
    }

    Ok((patched.into(), replacements))
}

pub(in crate::smali_patcher) fn patch_fotok_ws_logger(content: &str) -> TransformResult<'_> {
    if content.contains("FoTokWsLogger;->logSend")
        || !content.contains(".class public final LX/03Pz;")
        || !content.contains(
            ".method public final LIZ(Lcom/bytedance/common/wschannel/model/WsChannelMsg;)V",
        )
        || !content.contains(
            "iput v0, p1, Lcom/bytedance/common/wschannel/model/WsChannelMsg;->channelId:I",
        )
    {
        return Ok((content.into(), 0));
    }

    let method_pattern = Regex::new(
        r#"(?s)(?P<method>\.method public final LIZ\(Lcom/bytedance/common/wschannel/model/WsChannelMsg;\)V\s+\.registers 6.*?\.end method)"#,
    )?;
    let Some(method_match) = method_pattern.find(content) else {
        return Ok((content.into(), 0));
    };
    let method = method_match.as_str();
    let channel_id_store =
        "    iput v0, p1, Lcom/bytedance/common/wschannel/model/WsChannelMsg;->channelId:I";
    if method.matches(channel_id_store).count() != 1 {
        return Ok((content.into(), 0));
    }

    let patched_method = method.replacen(
        channel_id_store,
        concat!(
            "    iput v0, p1, Lcom/bytedance/common/wschannel/model/WsChannelMsg;->channelId:I\n\n",
            "    invoke-static {p1}, Ldev/fotok/bridge/FoTokWsLogger;->logSend(Lcom/bytedance/common/wschannel/model/WsChannelMsg;)V"
        ),
        1,
    );
    let mut patched = String::with_capacity(content.len() + 160);
    patched.push_str(&content[..method_match.start()]);
    patched.push_str(&patched_method);
    patched.push_str(&content[method_match.end()..]);

    Ok((patched.into(), 1))
}
