use crate::smali_patcher::transforms::TransformResult;
use anyhow::bail;

const OFFLINE_COUNT_CLASS: &str = ".class public final LX/09zC;";
const OFFLINE_COUNT_METHOD: &str = ".method public static LJFF()Ljava/util/List;";
const OFFLINE_COUNT_MARKER: &str = "# FOTOK_OFFLINE_LIMIT_COUNTS";
const OFFLINE_COUNT_CALL: &str = concat!(
    "Ldev/fotok/bridge/FoTokOfflineLimits;->extendCounts(",
    "Ljava/util/List;)Ljava/util/List;"
);
const OFFLINE_ENUM_CLASS: &str = ".class public final enum LX/0dh8;";
const OFFLINE_ENUM_MARKER: &str = "# FOTOK_OFFLINE_LIMIT_ENUMS";
const OFFLINE_ENUM_ARRAY_STORE: &str = "    sput-object v1, LX/0dh8;->LLJJIJIL:[LX/0dh8;";
const OFFLINE_ENUM_CUSTOM_STORAGE_CALL: &str =
    "    invoke-static {}, Ldev/fotok/bridge/FoTokOfflineLimits;->customStorageMb()I";
const OFFLINE_ENUM_CUSTOM_NAME: &str = "FOTOK_CUSTOM_OFFLINE_LIMIT";
const OFFLINE_ENUM_CLINIT_HEADER: &str =
    ".method public static constructor <clinit>()V\n    .registers 33";
const OFFLINE_ENUM_ARRAY_INIT: &str = "    const/16 v0, 0x8\n\n    new-array v1, v0, [LX/0dh8;";
const OFFLINE_ENUM_PREVIOUS_FIXED_NAMES: [&str; 4] = [
    "FOTOK_DOWNLOAD_1000_VIDEOS",
    "FOTOK_DOWNLOAD_2000_VIDEOS",
    "FOTOK_DOWNLOAD_5000_VIDEOS",
    "FOTOK_DOWNLOAD_10000_VIDEOS",
];
const OFFLINE_ENUM_FIXED_NAMES: [&str; 8] = [
    "FOTOK_DOWNLOAD_1000_VIDEOS",
    "FOTOK_DOWNLOAD_2000_VIDEOS",
    "FOTOK_DOWNLOAD_5000_VIDEOS",
    "FOTOK_DOWNLOAD_10000_VIDEOS",
    "FOTOK_DOWNLOAD_20000_VIDEOS",
    "FOTOK_DOWNLOAD_30000_VIDEOS",
    "FOTOK_DOWNLOAD_40000_VIDEOS",
    "FOTOK_DOWNLOAD_50000_VIDEOS",
];

const OFFLINE_ENUM_INSERTION: &str = r#"    # FOTOK_OFFLINE_LIMIT_ENUMS
    const/16 v2, 0x10

    new-array v2, v2, [LX/0dh8;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v5, 0x8

    invoke-static {v1, v3, v2, v4, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object v1, v2

    new-instance v2, LX/0dh8;

    const-string v3, "FOTOK_DOWNLOAD_1000_VIDEOS"

    const/16 v4, 0x8

    const/16 v5, 0x3e8

    const/16 v6, 0x1f4

    const/16 v7, 0xc80

    invoke-direct/range {v2 .. v7}, LX/0dh8;-><init>(Ljava/lang/String;IIII)V

    aput-object v2, v1, v4

    new-instance v2, LX/0dh8;

    const-string v3, "FOTOK_DOWNLOAD_2000_VIDEOS"

    const/16 v4, 0x9

    const/16 v5, 0x7d0

    const/16 v6, 0x3e8

    const/16 v7, 0x1a6f

    invoke-direct/range {v2 .. v7}, LX/0dh8;-><init>(Ljava/lang/String;IIII)V

    aput-object v2, v1, v4

    new-instance v2, LX/0dh8;

    const-string v3, "FOTOK_DOWNLOAD_5000_VIDEOS"

    const/16 v4, 0xa

    const/16 v5, 0x1388

    const/16 v6, 0x9c4

    const/16 v7, 0x417f

    invoke-direct/range {v2 .. v7}, LX/0dh8;-><init>(Ljava/lang/String;IIII)V

    aput-object v2, v1, v4

    new-instance v2, LX/0dh8;

    const-string v3, "FOTOK_DOWNLOAD_10000_VIDEOS"

    const/16 v4, 0xb

    const/16 v5, 0x2710

    const/16 v6, 0x1388

    const v7, 0x8278

    invoke-direct/range {v2 .. v7}, LX/0dh8;-><init>(Ljava/lang/String;IIII)V

    aput-object v2, v1, v4

    new-instance v2, LX/0dh8;

    const-string v3, "FOTOK_DOWNLOAD_20000_VIDEOS"

    const/16 v4, 0xc

    const/16 v5, 0x4e20

    const/16 v6, 0x2710

    const v7, 0x1046b

    invoke-direct/range {v2 .. v7}, LX/0dh8;-><init>(Ljava/lang/String;IIII)V

    aput-object v2, v1, v4

    new-instance v2, LX/0dh8;

    const-string v3, "FOTOK_DOWNLOAD_30000_VIDEOS"

    const/16 v4, 0xd

    const/16 v5, 0x7530

    const/16 v6, 0x3a98

    const v7, 0x186a0

    invoke-direct/range {v2 .. v7}, LX/0dh8;-><init>(Ljava/lang/String;IIII)V

    aput-object v2, v1, v4

    new-instance v2, LX/0dh8;

    const-string v3, "FOTOK_DOWNLOAD_40000_VIDEOS"

    const/16 v4, 0xe

    const v5, 0x9c40

    const/16 v6, 0x4e20

    const v7, 0x208d6

    invoke-direct/range {v2 .. v7}, LX/0dh8;-><init>(Ljava/lang/String;IIII)V

    aput-object v2, v1, v4

    new-instance v2, LX/0dh8;

    const-string v3, "FOTOK_DOWNLOAD_50000_VIDEOS"

    const/16 v4, 0xf

    const v5, 0xc350

    const/16 v6, 0x61a8

    const v7, 0x28b0b

    invoke-direct/range {v2 .. v7}, LX/0dh8;-><init>(Ljava/lang/String;IIII)V

    aput-object v2, v1, v4
"#;

pub(in crate::smali_patcher) fn patch_fotok_offline_limits(content: &str) -> TransformResult<'_> {
    if content.contains(OFFLINE_COUNT_CLASS) {
        return patch_offline_count_list(content);
    }
    if content.contains(OFFLINE_ENUM_CLASS) {
        return patch_offline_enum(content);
    }
    Ok((content.into(), 0))
}

fn patch_offline_count_list(content: &str) -> TransformResult<'_> {
    let existing_calls = content.matches(OFFLINE_COUNT_CALL).count();
    let marker_count = content.matches(OFFLINE_COUNT_MARKER).count();
    if existing_calls == 3 && marker_count <= 3 {
        return Ok((content.into(), 0));
    }
    if existing_calls != 0 || marker_count != 0 {
        bail!(
            "offline count list contains {existing_calls} bridge calls and {marker_count} markers"
        );
    }

    let method_start = content
        .find(OFFLINE_COUNT_METHOD)
        .ok_or_else(|| anyhow::anyhow!("offline count class is missing LJFF()"))?;
    let relative_end = content[method_start..]
        .find(".end method")
        .ok_or_else(|| anyhow::anyhow!("offline count LJFF() has no end marker"))?;
    let method_end = method_start + relative_end + ".end method".len();
    let method = &content[method_start..method_end];
    let return_count = method.matches("    return-object v0").count();
    if return_count != 3 {
        bail!("offline count LJFF() has {return_count} return sites, expected 3");
    }

    let replacement = format!(
        concat!(
            "    {}\n\n",
            "    invoke-static {{v0}}, {}\n\n",
            "    move-result-object v0\n\n",
            "    return-object v0"
        ),
        OFFLINE_COUNT_MARKER, OFFLINE_COUNT_CALL
    );
    let patched_method = method.replace("    return-object v0", &replacement);
    let mut patched = String::with_capacity(content.len() + replacement.len() * return_count);
    patched.push_str(&content[..method_start]);
    patched.push_str(&patched_method);
    patched.push_str(&content[method_end..]);
    Ok((patched.into(), return_count))
}

fn patch_offline_enum(content: &str) -> TransformResult<'_> {
    let marker_count = content.matches(OFFLINE_ENUM_MARKER).count();
    let fixed_name_count = OFFLINE_ENUM_FIXED_NAMES
        .iter()
        .filter(|name| content.matches(**name).count() == 1)
        .count();
    let custom_name_count = content.matches(OFFLINE_ENUM_CUSTOM_NAME).count();
    if fixed_name_count == OFFLINE_ENUM_FIXED_NAMES.len()
        && custom_name_count == 0
        && marker_count <= 1
    {
        return Ok((content.into(), 0));
    }
    let previous_fixed_name_count = OFFLINE_ENUM_PREVIOUS_FIXED_NAMES
        .iter()
        .filter(|name| content.matches(**name).count() == 1)
        .count();
    let has_supported_custom_patch = custom_name_count == 1
        && previous_fixed_name_count == OFFLINE_ENUM_PREVIOUS_FIXED_NAMES.len()
        && (fixed_name_count == OFFLINE_ENUM_PREVIOUS_FIXED_NAMES.len()
            || fixed_name_count == OFFLINE_ENUM_FIXED_NAMES.len());
    if has_supported_custom_patch {
        return migrate_custom_offline_enum(content, marker_count);
    }
    if fixed_name_count != 0 || custom_name_count != 0 {
        bail!(
            "offline enum contains {fixed_name_count} of {} fixed FoTok entries and {custom_name_count} custom entries",
            OFFLINE_ENUM_FIXED_NAMES.len()
        );
    }
    if marker_count != 0 {
        bail!("offline enum contains {marker_count} FoTok markers, expected none");
    }

    let array_store = if crate::class_profile::tiktok_version() == "48.4.2" {
        "    sput-object v1, LX/0dh8;->LLJJJJJIL:[LX/0dh8;"
    } else {
        OFFLINE_ENUM_ARRAY_STORE
    };
    let array_store_count = content.matches(array_store).count();
    if array_store_count != 1 {
        bail!("offline enum contains {array_store_count} backing-array stores, expected exactly 1");
    }
    if !content.contains(".method public constructor <init>(Ljava/lang/String;IIII)V") {
        bail!("offline enum is missing its expected constructor");
    }
    if !content.contains(OFFLINE_ENUM_CLINIT_HEADER) {
        bail!("offline enum is missing the expected 33-register class initializer");
    }
    if content.matches(OFFLINE_ENUM_ARRAY_INIT).count() != 1 {
        bail!("offline enum is missing the expected eight-entry backing-array allocation");
    }
    let original_array_stores = content[..content.find(array_store).expect("array store")]
        .lines()
        .filter(|line| line.trim_start().starts_with("aput-object ") && line.contains(", v1,"))
        .count();
    if original_array_stores != 8 {
        bail!("offline enum has {original_array_stores} original entries, expected exactly 8");
    }

    let replacement = format!("{OFFLINE_ENUM_INSERTION}\n{array_store}");
    Ok((content.replacen(array_store, &replacement, 1).into(), 1))
}

fn migrate_custom_offline_enum(content: &str, marker_count: usize) -> TransformResult<'_> {
    if marker_count > 1 {
        bail!("custom offline enum contains {marker_count} FoTok markers");
    }
    if content.matches(OFFLINE_ENUM_CUSTOM_STORAGE_CALL).count() != 1 {
        bail!("custom offline enum must contain exactly one custom-storage call");
    }
    if content.matches(OFFLINE_ENUM_ARRAY_STORE).count() != 1 {
        bail!("custom offline enum must contain exactly one backing-array store");
    }

    let insertion_marker = if marker_count == 1 {
        OFFLINE_ENUM_MARKER
    } else {
        OFFLINE_ENUM_CUSTOM_STORAGE_CALL
    };
    let marker_position = content
        .find(insertion_marker)
        .expect("validated custom insertion marker");
    let insertion_start = content[..marker_position]
        .rfind('\n')
        .map_or(0, |position| position + 1);
    let insertion_end = content
        .find(OFFLINE_ENUM_ARRAY_STORE)
        .expect("validated custom backing-array store");
    if insertion_start >= insertion_end {
        bail!("custom offline enum insertion is after its backing-array store");
    }

    let mut migrated = String::with_capacity(content.len() + OFFLINE_ENUM_INSERTION.len());
    migrated.push_str(&content[..insertion_start]);
    migrated.push_str(OFFLINE_ENUM_INSERTION);
    migrated.push('\n');
    migrated.push_str(&content[insertion_end..]);
    Ok((migrated.into(), 1))
}

#[cfg(test)]
mod tests {
    use super::*;

    const COUNT_SMALI: &str = r#".class public final LX/09zC;
.super Ljava/lang/Object;

.method public static LJFF()Ljava/util/List;
    .registers 1

    if-eqz v0, :alternate

    sget-object v0, LX/09zC;->LJ:Ljava/util/List;

    return-object v0

    :alternate
    if-eqz v0, :third

    sget-object v0, LX/09zC;->LJFF:Ljava/util/List;

    return-object v0

    :third
    sget-object v0, LX/09zC;->LJI:Ljava/util/List;

    return-object v0
.end method
"#;

    const ENUM_SMALI: &str = r#".class public final enum LX/0dh8;
.super Ljava/lang/Enum;

.method public static constructor <clinit>()V
    .registers 33

    const/16 v0, 0x8

    new-array v1, v0, [LX/0dh8;

    aput-object v2, v1, v0
    aput-object v2, v1, v0
    aput-object v2, v1, v0
    aput-object v2, v1, v0
    aput-object v2, v1, v0
    aput-object v2, v1, v0
    aput-object v2, v1, v0
    aput-object v2, v1, v0

    sput-object v1, LX/0dh8;->LLJJIJIL:[LX/0dh8;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IIII)V
    .registers 6

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method
"#;

    #[test]
    fn count_list_routes_both_stock_variants_through_bridge() {
        let (patched, replacements) =
            patch_fotok_offline_limits(COUNT_SMALI).expect("patch offline counts");

        assert_eq!(replacements, 3);
        assert_eq!(patched.matches(OFFLINE_COUNT_MARKER).count(), 3);
        assert_eq!(patched.matches(OFFLINE_COUNT_CALL).count(), 3);

        let (second, second_replacements) =
            patch_fotok_offline_limits(&patched).expect("patch counts twice");
        assert_eq!(second_replacements, 0);
        assert_eq!(second, patched);

        let without_markers = patched.replace(&format!("    {OFFLINE_COUNT_MARKER}\n\n"), "");
        let (repackaged, repackaged_replacements) =
            patch_fotok_offline_limits(&without_markers).expect("patch repackaged counts");
        assert_eq!(repackaged_replacements, 0);
        assert_eq!(repackaged, without_markers);
    }

    #[test]
    fn enum_adds_eight_fixed_values_before_entries_snapshot() {
        let (patched, replacements) =
            patch_fotok_offline_limits(ENUM_SMALI).expect("patch offline enum");

        assert_eq!(replacements, 1);
        for name in OFFLINE_ENUM_FIXED_NAMES {
            assert_eq!(patched.matches(name).count(), 1);
        }
        assert!(patched.contains("FOTOK_DOWNLOAD_50000_VIDEOS"));
        assert!(patched.contains("const v5, 0xc350"));
        assert!(patched.contains("const/16 v2, 0x10"));
        assert!(!patched.contains(OFFLINE_ENUM_CUSTOM_NAME));
        assert!(!patched.contains(OFFLINE_ENUM_CUSTOM_STORAGE_CALL));
        assert!(
            patched.find(OFFLINE_ENUM_MARKER).expect("enum marker")
                < patched
                    .find(OFFLINE_ENUM_ARRAY_STORE)
                    .expect("enum backing-array store")
        );

        let (second, second_replacements) =
            patch_fotok_offline_limits(&patched).expect("patch enum twice");
        assert_eq!(second_replacements, 0);
        assert_eq!(second, patched);

        let without_marker = patched.replace(&format!("    {OFFLINE_ENUM_MARKER}\n"), "");
        let (repackaged, repackaged_replacements) =
            patch_fotok_offline_limits(&without_marker).expect("patch repackaged enum");
        assert_eq!(repackaged_replacements, 0);
        assert_eq!(repackaged, without_marker);
    }

    #[test]
    fn enum_removes_custom_value_from_both_previous_patches() {
        for fixed_names in [
            OFFLINE_ENUM_PREVIOUS_FIXED_NAMES.as_slice(),
            OFFLINE_ENUM_FIXED_NAMES.as_slice(),
        ] {
            for include_marker in [true, false] {
                let marker = if include_marker {
                    format!("    {OFFLINE_ENUM_MARKER}\n")
                } else {
                    String::new()
                };
                let fixed_entries = fixed_names
                    .iter()
                    .map(|name| format!("    const-string v3, \"{name}\"\n"))
                    .collect::<String>();
                let custom_insertion = format!(
                    concat!(
                        "{}",
                        "{}\n\n",
                        "{}",
                        "    const-string v3, \"{}\"\n",
                        "    :fotok_offline_enum_done\n"
                    ),
                    marker,
                    OFFLINE_ENUM_CUSTOM_STORAGE_CALL,
                    fixed_entries,
                    OFFLINE_ENUM_CUSTOM_NAME
                );
                let custom = ENUM_SMALI.replacen(
                    OFFLINE_ENUM_ARRAY_STORE,
                    &format!("{custom_insertion}\n{OFFLINE_ENUM_ARRAY_STORE}"),
                    1,
                );

                let (migrated, replacements) =
                    patch_fotok_offline_limits(&custom).expect("remove custom offline enum");

                assert_eq!(replacements, 1);
                for name in OFFLINE_ENUM_FIXED_NAMES {
                    assert_eq!(migrated.matches(name).count(), 1);
                }
                assert_eq!(migrated.matches(OFFLINE_ENUM_MARKER).count(), 1);
                assert!(!migrated.contains(OFFLINE_ENUM_CUSTOM_NAME));
                assert!(!migrated.contains(OFFLINE_ENUM_CUSTOM_STORAGE_CALL));

                let (second, second_replacements) =
                    patch_fotok_offline_limits(&migrated).expect("patch migrated enum twice");
                assert_eq!(second_replacements, 0);
                assert_eq!(second, migrated);
            }
        }
    }
}
