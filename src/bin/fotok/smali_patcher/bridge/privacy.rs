use std::borrow::Cow;
use std::collections::BTreeMap;

// Class migration alone cannot update obfuscated member names. These contracts
// are applied before rendering class descriptors.
pub(super) fn render<'a>(
    name: &str,
    content: &'a str,
    classes: &BTreeMap<String, String>,
) -> Cow<'a, str> {
    if !matches!(
        name,
        "FoTokPrivacyToggleClick.smali" | "FoTokPrivacyReciprocal.smali"
    ) {
        return Cow::Borrowed(content);
    }
    let active_status = match classes.get("LX/0CI8;").map(String::as_str) {
        Some("LX/0GeJ;") => "LJIIL",
        Some("LX/0HhN;") => "LJIIJJI",
        _ => return Cow::Borrowed(content),
    };
    let rendered = content
        .replace(
            "Lcom/ss/android/ugc/aweme/im/saas/api/activestatus/IMSaasActiveStatusApi;->LJI()LX/0CI8;",
            &format!("Lcom/ss/android/ugc/aweme/im/saas/api/activestatus/IMSaasActiveStatusApi;->{active_status}()LX/0CI8;"),
        )
        .replace("LX/0CI8;->LJI()LX/0O9f;", "LX/0CI8;->LJIIIIZZ()LX/0O9f;")
        .replace(
            "LX/0CI8;->LJ(LX/0O9f;Lkotlin/jvm/functions/Function0;)V",
            "LX/0CI8;->LJFF(LX/0O9f;Lkotlin/jvm/functions/Function0;)V",
        )
        .replace(
            "Lcom/ss/android/ugc/aweme/im/saas/host/api/feature/privacy/PrivacySettingsFeature;->LJIJJLI()Ljava/lang/Boolean;",
            "Lcom/ss/android/ugc/aweme/im/saas/host/api/feature/privacy/PrivacySettingsFeature;->LJJII()Ljava/lang/Boolean;",
        );
    if active_status == "LJIIJJI" {
        return Cow::Owned(rendered.replace(
            "PrivacySettingsFeature;->LJIIIZ(Ljava/lang/String;I",
            "PrivacySettingsFeature;->LJIJJLI(Ljava/lang/String;I",
        ));
    }
    Cow::Owned(rendered)
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::smali_patcher::bridge::{BRIDGE_SMALI_FILES, class_names::ClassNames};

    #[test]
    fn privacy_v48_bridge_calls_match_stock_interfaces() {
        let classes = crate::class_profile::read(
            &std::path::Path::new(env!("CARGO_MANIFEST_DIR")).join("compat/48.0.4.json"),
        )
        .unwrap();
        let names = ClassNames::new(&classes.template_classes);
        let interfaces = [
            (
                "Lcom/ss/android/ugc/aweme/im/saas/api/activestatus/IMSaasActiveStatusApi;",
                "IMSaasActiveStatusApi",
            ),
            (
                "Lcom/ss/android/ugc/aweme/im/saas/host/api/feature/privacy/PrivacySettingsFeature;",
                "PrivacySettingsFeature",
            ),
            ("LX/0GeJ;", "0GeJ"),
        ];
        let mut checked = 0;
        for name in [
            "FoTokPrivacyToggleClick.smali",
            "FoTokPrivacyReciprocal.smali",
        ] {
            let source = BRIDGE_SMALI_FILES
                .iter()
                .find(|(file, _)| *file == name)
                .unwrap()
                .1;
            assert_eq!(render(name, source, &BTreeMap::new()), source);
            let adapted = render(name, source, &classes.template_classes);
            let rendered = names.render(&adapted);
            for (class, fixture) in interfaces {
                let stock = std::fs::read_to_string(
                    std::path::Path::new(env!("CARGO_MANIFEST_DIR"))
                        .join(format!("tests/fixtures/privacy/{fixture}_48_0_4.smali")),
                )
                .unwrap();
                for line in rendered
                    .lines()
                    .filter(|line| line.trim().starts_with("invoke-interface"))
                {
                    if let Some((_, signature)) = line.split_once(&format!("{class}->")) {
                        assert!(
                            stock.contains(&format!(".method public abstract {signature}\n")),
                            "{name}: {line}"
                        );
                        checked += 1;
                    }
                }
            }
        }
        assert_eq!(checked, 9);
    }
}
