use material_colors::{
    color::Argb,
    dynamic_color::{DynamicScheme, Variant},
};

// Android resource suffixes 0, 10, 50, 100, 200, ... 1000 in HCT tones.
const TONES: [i32; 13] = [100, 99, 95, 90, 80, 70, 60, 50, 40, 30, 20, 10, 0];
const COLOR_COUNT: usize = TONES.len() * 5;

pub(crate) fn colors(seed: u32, style: &str) -> Option<[i32; COLOR_COUNT]> {
    let variant = match style {
        "tonal_spot" => Variant::TonalSpot,
        "fruit_salad" => Variant::FruitSalad,
        "monochrome" => Variant::Monochrome,
        "neutral" => Variant::Neutral,
        "vibrant" => Variant::Vibrant,
        "expressive" => Variant::Expressive,
        "rainbow" => Variant::Rainbow,
        "fidelity" => Variant::Fidelity,
        "content" => Variant::Content,
        _ => return None,
    };
    let scheme =
        DynamicScheme::by_variant(Argb::from_u32(seed | 0xff00_0000), &variant, false, None);
    let palettes = [
        scheme.neutral_palette,
        scheme.neutral_variant_palette,
        scheme.primary_palette,
        scheme.secondary_palette,
        scheme.tertiary_palette,
    ];

    let mut colors = [0; COLOR_COUNT];
    for (family, palette) in colors.chunks_exact_mut(TONES.len()).zip(palettes) {
        for (color, tone) in family.iter_mut().zip(TONES) {
            let Argb {
                red, green, blue, ..
            } = palette.tone(tone);
            *color = i32::from_be_bytes([255, red, green, blue]);
        }
    }
    Some(colors)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn palette_styles_match_material_color_utilities_reference() {
        // @material/material-color-utilities 0.3.0, blue source, tone 40.
        for (style, expected) in [
            (
                "tonal_spot",
                [0xff5f5e64, 0xff5e5d67, 0xff555992, 0xff5c5d72, 0xff78536b],
            ),
            (
                "fruit_salad",
                [0xff5e5d69, 0xff5c5d72, 0xff006688, 0xff196584, 0xff555992],
            ),
        ] {
            let colors = colors(0xff00_00ff, style).unwrap();
            for (family, expected) in colors.chunks_exact(TONES.len()).zip(expected) {
                assert_eq!(family[8] as u32, expected, "{style}");
            }
        }
    }

    #[test]
    fn palette_styles_all_variants_match_android_tone_order() {
        for style in [
            "tonal_spot",
            "fruit_salad",
            "monochrome",
            "neutral",
            "vibrant",
            "expressive",
            "rainbow",
            "fidelity",
            "content",
        ] {
            let colors = colors(0xff00_00ff, style).unwrap();
            for family in colors.chunks_exact(TONES.len()) {
                assert_eq!(family.first(), Some(&-1), "{style}");
                assert_eq!(family.last(), Some(&(0xff00_0000_u32 as i32)), "{style}");
                for (&color, tone) in family.iter().zip(TONES) {
                    let color = Argb::from_u32(color as u32);
                    assert_eq!(color.alpha, 255, "{style}");
                    assert!((color.as_lstar() - f64::from(tone)).abs() < 1.0, "{style}");
                    if style == "monochrome" {
                        assert_eq!(color.red, color.green);
                        assert_eq!(color.green, color.blue);
                    }
                }
            }
        }
    }

    #[test]
    fn palette_styles_rejects_non_variant_ids() {
        for style in ["", "system", "TonalSpot", "unknown"] {
            assert!(colors(0xff00_00ff, style).is_none());
        }
    }
}
