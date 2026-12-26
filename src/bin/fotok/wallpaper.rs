use std::sync::LazyLock;

pub(crate) struct ColorRole {
    pub attr: u32,
    pub light: &'static str,
    pub dark: &'static str,
    pub field: &'static str,
}

// The attribute registry and the Compose palette use the same Tux role names.
pub(crate) static ROLES: LazyLock<Vec<ColorRole>> = LazyLock::new(|| {
    let (attr, field) = match crate::class_profile::tiktok_version() {
        "48.4.2" => (3, 7),
        "48.0.4" => (2, 7),
        _ => (1, 6),
    };
    let mut roles = Vec::new();
    for row in include_str!("../../../compat/wallpaper-colors.txt").lines() {
        if row.starts_with('#') || row.is_empty() {
            continue;
        }
        let columns: Vec<_> = row.split_ascii_whitespace().collect();
        assert_eq!(columns.len(), 8, "invalid wallpaper role: {row}");
        roles.push(ColorRole {
            attr: u32::from_str_radix(&columns[attr][2..], 16).unwrap(),
            light: columns[4],
            dark: columns[5],
            field: columns[field],
        });
    }
    roles.sort_by_key(|r| r.attr);
    roles
});

pub(crate) fn render_lookup(template: &str) -> String {
    let mut cases = String::new();
    let mut entries = String::new();
    let mut pairs = std::collections::BTreeSet::new();
    for r in ROLES.iter() {
        let label = format!(":{}_{}", r.light, r.dark);
        entries.push_str(&format!("        {:#x} -> {label}\n", r.attr));
        if pairs.insert((r.light, r.dark)) {
            cases.push_str(&format!(
                "    {label}\n    if-eqz p1, {label}_dark\n    sget v0, Landroid/R$color;->system_{}:I\n    return v0\n    {label}_dark\n    sget v0, Landroid/R$color;->system_{}:I\n    return v0\n",
                r.light, r.dark
            ));
        }
    }
    let page = match crate::class_profile::tiktok_version() {
        "48.4.2" => "0x7f0603a6",
        "48.0.4" => "0x7f0603a3",
        _ => "0x7f0603a0",
    };
    template
        .replace("# WALLPAPER_CASES", &cases)
        .replace("# WALLPAPER_ENTRIES", &entries)
        .replace("__FOTOK_PAGE_ATTR__", page)
}
