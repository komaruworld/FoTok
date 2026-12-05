use super::TransformResult;
use anyhow::ensure;

const OWNER: &str = "Lcom/ss/android/ugc/aweme/im/sdk/chat/ui/text/content/TextTranslateAssem;";

pub(super) fn patch_message_time(content: &str) -> TransformResult<'_> {
    let renderer = match crate::class_profile::tiktok_version() {
        "47.1.3" => "LX/1NQa;",
        "48.0.4" => "LX/0H82;",
        _ => return Ok((content.into(), 0)),
    };
    if content
        .lines()
        .next()
        .is_some_and(|line| line.ends_with(renderer))
    {
        return patch_time_draw(content);
    }
    if !content
        .lines()
        .next()
        .is_some_and(|line| line.ends_with(OWNER))
        || content.contains("fotokMessageTime(")
    {
        return Ok((content.into(), 0));
    }

    // At the common layout point the stock renderer has finished attaching rich-text spans.
    let (text, host, row, field, model, item, message, getter) =
        if content.contains("->LLLLIILL:Ljava/lang/CharSequence;") {
            (
                "v15", "v1", "v2", "LLLLIILL", "LX/0oL2;", "LX/0oL5;", "LX/0o29;", "LLJIJIL",
            )
        } else {
            (
                "v0", "v2", "v3", "LLLFFI", "LX/0OFz;", "LX/0OEr;", "LX/0OEw;", "LJIILIIL",
            )
        };
    let store =
        format!("    iput-object {text}, {host}, {OWNER}->{field}:Ljava/lang/CharSequence;");
    ensure!(
        content.matches(&store).count() == 1,
        "unexpected chat text layout"
    );
    let message_field = format!("{message}->LIZ:");
    let descriptor = content
        .lines()
        .find_map(|line| line.split_once(&message_field).map(|(_, ty)| ty.trim()))
        .filter(|ty| ty.starts_with('L') && ty.ends_with(';'))
        .ok_or_else(|| anyhow::anyhow!("missing chat message field"))?;
    let span = "Landroid/text/SpannableString;";
    let signature = format!("fotokMessageTime({span}{model}){span}");
    let hook = format!(
        "    invoke-static {{{text}, {row}}}, {OWNER}->{signature}\n    move-result-object {text}\n\n{store}"
    );
    let mut patched = content.replace(&store, &hook);
    patched.push_str(&format!(
        r#"
.method private static {signature}
    .locals 2
    if-eqz p1, :original
    invoke-interface {{p1}}, {model}->{getter}(){item}
    move-result-object v0
    iget-object v0, v0, {item}->LIZ:{message}
    iget-object v0, v0, {message_field}{descriptor}
    if-eqz v0, :original
    invoke-virtual {{v0}}, {descriptor}->getCreatedAt()J
    move-result-wide v0
    invoke-static {{p0, v0, v1}}, Ldev/fotok/bridge/FoTokMessageTime;->append({span}J){span}
    move-result-object p0
    :original
    return-object p0
.end method
"#
    ));
    Ok((patched.into(), 1))
}

fn patch_time_draw(content: &str) -> TransformResult<'_> {
    const HEADER: &str = ".method public final onDraw(Landroid/graphics/Canvas;)V";
    const STOCK: &str =
        "invoke-virtual {v2, p1}, Landroid/text/Layout;->draw(Landroid/graphics/Canvas;)V";
    const DRAW: &str = "invoke-static {p0, p1, v2}, Ldev/fotok/bridge/FoTokMessageTimeLayout;->draw(Landroid/view/View;Landroid/graphics/Canvas;Landroid/text/Layout;)V";
    let Some((before, tail)) = content.split_once(HEADER) else {
        anyhow::bail!("missing chat text renderer onDraw");
    };
    let (body, after) = tail
        .split_once(".end method")
        .ok_or_else(|| anyhow::anyhow!("unfinished chat text renderer onDraw"))?;
    if body.contains(DRAW) {
        return Ok((content.into(), 0));
    }
    ensure!(
        body.matches(STOCK).count() == 1
            && body.contains("Landroid/graphics/Canvas;->translate(FF)V"),
        "unexpected chat text draw"
    );
    Ok((
        format!(
            "{before}{HEADER}{}.end method{after}",
            body.replace(STOCK, DRAW)
        )
        .into(),
        1,
    ))
}

#[cfg(test)]
mod tests {
    use super::patch_time_draw;

    #[test]
    fn hooks_only_the_chat_draw_method_once() {
        let draw =
            "    invoke-virtual {v2, p1}, Landroid/text/Layout;->draw(Landroid/graphics/Canvas;)V";
        let source = format!(
            ".method public final onDraw(Landroid/graphics/Canvas;)V\n    invoke-virtual {{p1, v0, v1}}, Landroid/graphics/Canvas;->translate(FF)V\n{draw}\n.end method\n.method private drawPreview(Landroid/graphics/Canvas;)V\n{draw}\n.end method\n"
        );
        let (patched, count) = patch_time_draw(&source).unwrap();
        assert_eq!(count, 1);
        assert_eq!(patched.matches("FoTokMessageTimeLayout;->draw").count(), 1);
        assert!(patched.ends_with(&format!("{draw}\n.end method\n")));
        let (again, count) = patch_time_draw(&patched).unwrap();
        assert_eq!(count, 0);
        assert_eq!(again, patched);
    }
}
