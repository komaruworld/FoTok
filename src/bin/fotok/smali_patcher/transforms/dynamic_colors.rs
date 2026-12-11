use super::{TransformResult, external_links::method_entry_offset};
use crate::wallpaper::ROLES;
use anyhow::{Context, ensure};
use regex::Regex;
use std::fmt::Write;

const BRIDGE: &str = "Ldev/fotok/bridge/FoTokDynamicColors;";
const STYLE: &str = "Ldev/fotok/bridge/FoTokPaletteStyles;";
const FUNCTION: &str = "Lkotlin/jvm/functions/Function0;";
const MUSIC_DETAIL: &str = "Lcom/ss/android/ugc/aweme/music/v2/MusicDetailFragment;";

pub(super) fn patch_fotok_dynamic_colors(content: &str) -> TransformResult<'_> {
    let owner = content
        .lines()
        .next()
        .and_then(|line| line.split_whitespace().last());
    let (resolver, factory, colors) = match crate::class_profile::tiktok_version() {
        "47.1.3" => ("LX/04lC;", "LX/05sv;", "LX/05tR;"),
        "48.0.4" => ("LX/02xc;", "LX/0BQw;", "LX/0BTJ;"),
        _ => return Ok((content.into(), 0)),
    };
    if content.contains(BRIDGE) || content.contains("->fotokPalette(") {
        return Ok((content.into(), 0));
    }
    if owner == Some(MUSIC_DETAIL) {
        return patch_music_detail_background(content);
    }
    let (holder, suppliers) = match factory {
        "LX/05sv;" => ("LX/01X0;", ["LX/05t8;", "LX/05tK;", "LX/05tL;", "LX/05tM;"]),
        _ => ("LX/01WZ;", ["LX/0BTf;", "LX/0BTC;", "LX/0BT9;", "LX/0BTD;"]),
    };
    if owner == Some(holder) {
        return patch_default_palette_cache(content, holder, suppliers);
    }
    if let Some(owner @ ("LX/05z8;" | "LX/06vK;")) = owner
        && content.contains("changeBackground isDark: ")
    {
        return patch_bottom_tab_colors(content, owner);
    }
    if owner == Some(resolver) {
        let header =
            ".method public static final LIZJ(ILandroid/content/Context;)Ljava/lang/Integer;";
        let start = content.find(header).context("missing Tux color lookup")?;
        let end = start
            + content[start..]
                .find(".end method")
                .context("unfinished Tux lookup")?;
        let body = &content[start..end];
        let anchor = "    return-object v0";
        ensure!(
            body.matches(anchor).count() == 1
                && body.contains("check-cast v0, Ljava/lang/Integer;"),
            "unexpected Tux color result"
        );
        let mut patched = content.to_owned();
        patched.insert_str(start + body.find(anchor).unwrap(), &format!(
            "    invoke-static {{p0, v0, p1}}, {BRIDGE}->resolve(ILjava/lang/Integer;Landroid/content/Context;)Ljava/lang/Integer;\n    move-result-object v0\n"
        ));
        return Ok((patched.into(), 1));
    }
    if owner != Some(factory) {
        return Ok((content.into(), 0));
    }

    // Only alter newly constructed palettes. A factory can have several stock return paths.
    let methods = Regex::new(&format!(
        r"(?ms)^\.method public static final \w+\(\){}\n.*?^\.end method",
        regex::escape(colors)
    ))?;
    let allocated = Regex::new(&format!(
        r"(?m)^    new-instance (v\d+), {}$",
        regex::escape(colors)
    ))?;
    let mut patched = String::new();
    let mut cursor = 0;
    let mut count = 0;
    for method in methods.find_iter(content) {
        let body = method.as_str();
        let registers = allocated
            .captures(body)
            .context("missing fresh Compose palette")?;
        let reg = &registers[1];
        let anchor = format!("    return-object {reg}");
        ensure!(body.contains(&anchor), "missing Compose palette return");
        patched.push_str(&content[cursor..method.start()]);
        patched.push_str(&body.replace(&anchor, &format!(
            "    invoke-static/range {{{reg} .. {reg}}}, {factory}->fotokWallpaperColors({colors})V\n\n{anchor}"
        )));
        cursor = method.end();
        count += 1;
    }
    ensure!(
        count == 4,
        "expected four light/dark Compose palettes, found {count}"
    );
    patched.push_str(&content[cursor..]);
    writeln!(
        patched,
        "\n.method private static fotokWallpaperColors({colors})V\n    .locals 4"
    )?;
    writeln!(
        patched,
        "    sget-object v0, {BRIDGE}->resources:Landroid/content/res/Resources;\n    if-nez v0, :enabled\n    return-void\n    :enabled"
    )?;
    writeln!(
        patched,
        "    invoke-virtual {{p0}}, {colors}->LIZ()Z\n    move-result v1"
    )?;
    for role in ROLES.iter().filter(|role| role.field != "-") {
        let field = format!("{colors}->{}:J", role.field);
        ensure!(content.contains(&field), "unknown Compose field {field}");
        writeln!(
            patched,
            "    const v0, {:#x}\n    iget-wide v2, p0, {field}\n    invoke-static {{v0, v1, v2, v3}}, {BRIDGE}->compose(IZJ)J\n    move-result-wide v2\n    iput-wide v2, p0, {field}",
            role.attr
        )?;
    }
    patched.push_str("    return-void\n.end method\n");
    Ok((patched.into(), count))
}

fn patch_music_detail_background(content: &str) -> TransformResult<'_> {
    let header = ".method public final onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V";
    let start = content
        .find(header)
        .context("missing music detail onViewCreated")?;
    let (method, _) = content[start..]
        .split_once(".end method")
        .context("unfinished music detail onViewCreated")?;
    let entry = start + method_entry_offset(method, "music detail onViewCreated")?;
    let mut patched = content.to_owned();
    patched.insert_str(entry, &format!(
        "    invoke-static/range {{p1 .. p1}}, {BRIDGE}->applyMusicDetailBackground(Landroid/view/View;)V\n\n"
    ));
    Ok((patched.into(), 1))
}

fn patch_default_palette_cache<'a>(
    content: &'a str,
    holder: &str,
    suppliers: [&str; 4],
) -> TransformResult<'a> {
    let fields = "# direct methods\n";
    let constructor = "    invoke-direct {p0}, Ljava/lang/Object;-><init>()V\n";
    let getter = ".method private final getCurrent()Ljava/lang/Object;\n    .registers 2\n";
    let getter_code = format!("    iget-object v0, p0, {holder}->current$delegate:");
    for anchor in [fields, constructor, getter, getter_code.as_str()] {
        ensure!(
            content.matches(anchor).count() == 1,
            "unexpected Compose default holder"
        );
    }

    let mut supplier_check = String::new();
    for supplier in suppliers {
        writeln!(
            supplier_check,
            "    instance-of v0, p1, {supplier}\n    if-nez v0, :fotok_palette"
        )?;
    }
    let mut patched = content
        .replace(fields, &format!(
            ".field private fotokSupplier:{FUNCTION}\n.field private fotokStyle:{STYLE}\n.field private fotokValue:Ljava/lang/Object;\n\n{fields}"
        ))
        .replace(constructor, &format!(
            "{constructor}\n{supplier_check}    goto :fotok_stock_lazy\n\n    :fotok_palette\n    iput-object p1, p0, {holder}->fotokSupplier:{FUNCTION}\n\n    :fotok_stock_lazy\n"
        ))
        .replace(&getter_code, &format!(
            "    iget-object v0, p0, {holder}->fotokSupplier:{FUNCTION}\n    if-eqz v0, :fotok_stock_value\n    invoke-direct {{p0, v0}}, {holder}->fotokPalette({FUNCTION})Ljava/lang/Object;\n    move-result-object v0\n    return-object v0\n\n    :fotok_stock_value\n{getter_code}"
        ));
    // Keep the CompositionLocal keys stable and refresh only their default palettes.
    // Resources is shared across style changes. Each published palette has its own identity.
    writeln!(
        patched,
        "
.method private declared-synchronized fotokPalette({FUNCTION})Ljava/lang/Object;
    .locals 3

    :fotok_read_theme
    sget-object v0, {STYLE}->current:{STYLE}
    iget-object v1, p0, {holder}->fotokStyle:{STYLE}
    if-ne v0, v1, :fotok_refresh

    iget-object v2, p0, {holder}->fotokValue:Ljava/lang/Object;
    if-nez v2, :fotok_return

    :fotok_refresh
    invoke-interface {{p1}}, {FUNCTION}->invoke()Ljava/lang/Object;
    move-result-object v2
    sget-object v1, {STYLE}->current:{STYLE}
    if-ne v0, v1, :fotok_read_theme
    iput-object v0, p0, {holder}->fotokStyle:{STYLE}
    iput-object v2, p0, {holder}->fotokValue:Ljava/lang/Object;

    :fotok_return
    return-object v2
.end method"
    )?;
    Ok((patched.into(), 1))
}

fn patch_bottom_tab_colors<'a>(content: &'a str, owner: &str) -> TransformResult<'a> {
    let mut patched = content.to_owned();
    let (update, setter) = if owner == "LX/05z8;" {
        (
            "LJ",
            "    invoke-virtual {p0, p1}, LX/05z8;->LJJLIIIJJIZ(I)V",
        )
    } else {
        ("LIZ", "    invoke-virtual {v0, p1}, LX/06vR;->LIZ(I)V")
    };
    for (signature, register, anchor, after) in [
        (
            format!("{update}(ILjava/lang/Float;)V"),
            "p1",
            setter,
            false,
        ),
        (
            "LJIIJ(Z)V".to_owned(),
            "v4",
            "    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I\n\n    move-result v4\n",
            true,
        ),
    ] {
        let start = patched
            .find(&format!(".method public final {signature}"))
            .context("missing bottom tab background setter")?;
        let end = start
            + patched[start..]
                .find(".end method")
                .context("unfinished bottom tab background setter")?;
        let body = &patched[start..end];
        ensure!(
            body.matches(anchor).count() == 1,
            "unexpected bottom tab background setter"
        );
        let insertion = start + body.find(anchor).unwrap() + if after { anchor.len() } else { 0 };
        patched.insert_str(insertion, &format!(
            "\n    invoke-static {{{register}}}, {owner}->fotokBottomTabColor(I)I\n\n    move-result {register}\n"
        ));
    }
    let attr = if owner == "LX/05z8;" {
        "0x7f0603a3"
    } else {
        "0x7f0603a0"
    };
    writeln!(
        patched,
        "
.method private static fotokBottomTabColor(I)I
    .locals 3

    # Keep transparent overlays and tab-specific colors supplied by TikTok.
    invoke-static {{p0}}, Landroid/graphics/Color;->alpha(I)I
    move-result v0
    const/16 v1, 0xff
    if-ne v0, v1, :original
    invoke-static {{p0}}, Landroid/graphics/Color;->red(I)I
    move-result v0
    invoke-static {{p0}}, Landroid/graphics/Color;->green(I)I
    move-result v1
    if-ne v0, v1, :original
    invoke-static {{p0}}, Landroid/graphics/Color;->blue(I)I
    move-result v1
    if-ne v0, v1, :original

    const/16 v1, 0x80
    const/4 v2, 0x0
    if-lt v0, v1, :surface
    const/4 v2, 0x1
    :surface
    const v0, {attr}
    invoke-static {{v0, v2, p0}}, {BRIDGE}->color(IZI)I
    move-result p0
    :original
    return p0
.end method"
    )?;
    Ok((patched.into(), 2))
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn music_detail_background_uses_the_fragment_view_once() {
        let source = format!(
            ".class public final {MUSIC_DETAIL}
.method public final onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .registers 20
    move-object/from16 v7, p1
    return-void
.end method"
        );
        let (patched, count) = patch_fotok_dynamic_colors(&source).unwrap();
        assert_eq!(count, 1);
        assert!(patched.contains(&format!(
            "invoke-static/range {{p1 .. p1}}, {BRIDGE}->applyMusicDetailBackground(Landroid/view/View;)V\n\n    move-object/from16 v7, p1"
        )));
        assert_eq!(patch_fotok_dynamic_colors(&patched).unwrap().1, 0);

        let other = source.replace(MUSIC_DETAIL, "Lother/Fragment;");
        assert_eq!(patch_fotok_dynamic_colors(&other).unwrap().1, 0);
    }
}
