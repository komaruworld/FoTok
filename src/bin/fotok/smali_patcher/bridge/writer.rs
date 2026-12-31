use std::fs;
use std::path::Path;
use std::process::Command;

use anyhow::{Context, Result};

use super::catalog::{BRIDGE_SMALI_FILES, OBSOLETE_BRIDGE_SMALI_FILES};
use super::class_names::ClassNames;
use super::localization::render_language_smali;
use super::obfuscation::FotokFunctionObfuscator;

pub(in crate::smali_patcher) const TIKTOK_API_SMALI_FILE: &str = "FoTokTikTokApi.smali";

pub fn write_bridge_smali(smali_root: &Path) -> Result<()> {
    write_bridge_smali_with_seed(smali_root, None)
}

pub fn write_bridge_smali_with_seed(
    smali_root: &Path,
    obfuscation_seed: Option<&str>,
) -> Result<()> {
    let obfuscator = obfuscation_seed
        .map(FotokFunctionObfuscator::new)
        .transpose()?;
    let bridge_dir = smali_root.join("dev").join("fotok").join("bridge");
    let mut obfuscation_replacements = 0;
    fs::create_dir_all(&bridge_dir)?;
    for name in OBSOLETE_BRIDGE_SMALI_FILES {
        let path = bridge_dir.join(name);
        if path.try_exists()? {
            fs::remove_file(path)?;
        }
    }
    let project_root = crate::project::root()?;
    let version = smali_string_escape(&git_label(&project_root));
    let classes = ClassNames::new(&crate::class_profile::classes().template_classes);
    let library = smali_string_escape(&std::env::var("SO_NAME").unwrap_or_else(|_| "fotok".into()));
    let adapter_path =
        crate::class_profile::bridge_adapter_dir(&project_root).join(TIKTOK_API_SMALI_FILE);
    let adapter = fs::read_to_string(&adapter_path)
        .with_context(|| format!("read TikTok bridge adapter {}", adapter_path.display()))?;
    let sources = BRIDGE_SMALI_FILES
        .iter()
        .copied()
        .chain([(TIKTOK_API_SMALI_FILE, adapter.as_str())]);
    for (name, content) in sources {
        let is_4842 = crate::class_profile::tiktok_version() == "48.4.2";
        if is_4842 && matches!(name, "FoTokSessionExport.smali" | "FoTokTokenNotice.smali") {
            let path = bridge_dir.join(name);
            if path.try_exists()? {
                fs::remove_file(path)?;
            }
            continue;
        }
        let rendered = render_bridge_smali(name, content, &version, &library)?;
        let rendered = if is_4842 && name == "FoTokSmartUi.smali" {
            let start = rendered
                .find("    new-instance v6, Ldev/fotok/bridge/FoTokTokenNotice;")
                .context("missing session export row")?;
            let end = rendered[start..]
                .find("    new-instance v6, Ldev/fotok/bridge/FoTokSmartClick;")
                .context("missing diagnostics row after session export")?;
            let mut menu = rendered;
            menu.replace_range(start..start + end, "");
            menu
        } else {
            rendered
        };
        let rendered = if name == "FoTokSectionUi.smali"
            && crate::smali_patcher::transforms::feed_date::author_layout(
                crate::class_profile::tiktok_version(),
            )
            .is_none()
        {
            rendered.replace(
                "    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokFeedDate;->addRows(Landroid/app/Activity;Landroid/widget/LinearLayout;Z)V",
                "",
            )
        } else {
            rendered
        };
        let rendered = match (name, crate::class_profile::tiktok_version()) {
            ("FoTokRssFakeMsgProtocol.smali", "48.0.4") => rendered
                .replace(" j90()I", " wS()I")
                .replace(" TG1()I", " uD0()I")
                .replace(" vc1()", " Fb2()")
                .replace(" Cp1()", " uu0()")
                .replace(" fu2()", " OP2()")
                .replace(" xD()", " DB()")
                .replace(" Ad0()", " cH1()"),
            ("FoTokRssFakeMsgProtocol.smali", "48.4.2") => rendered
                .replace(" j90()I", " bS()I")
                .replace(" TG1()I", " eE0()I")
                .replace(" vc1()", " wc2()")
                .replace(" Cp1()", " Yu0()")
                .replace(" fu2()", " VQ2()")
                .replace(" xD()", " vB()")
                .replace(" Ad0()", " LG1()"),
            ("FoTokSettingsCellState.smali", "48.0.4" | "48.4.2") => rendered
                .replace(" LIZ()Ljava/lang/Integer;", " LIZLLL()Ljava/lang/Integer;")
                .replace(" LIZIZ()Ljava/lang/String;", " LIZ()Ljava/lang/String;")
                .replace(" LIZLLL()LX/05yG;", " LIZIZ()LX/05yG;"),
            _ => rendered,
        };
        let rendered = if let Some(obfuscator) = &obfuscator {
            let result = obfuscator.apply(&rendered);
            obfuscation_replacements += result.replacements;
            result.content
        } else {
            rendered
        };
        let rendered = super::privacy::render(
            name,
            &rendered,
            &crate::class_profile::classes().template_classes,
        );
        fs::write(bridge_dir.join(name), classes.render(&rendered).as_bytes())?;
    }
    if let Some(obfuscator) = obfuscator {
        println!(
            "Obfuscated {} internal FoTok methods ({} bridge rewrites).",
            obfuscator.renamed_method_count(),
            obfuscation_replacements
        );
    }
    Ok(())
}

pub(in crate::smali_patcher) fn copy_smali_overlay(
    source_root: &Path,
    target_smali_root: &Path,
) -> Result<usize> {
    let mut stack = vec![source_root.to_path_buf()];
    let mut copied_files = 0;

    while let Some(current_dir) = stack.pop() {
        for entry in fs::read_dir(&current_dir)
            .with_context(|| format!("read smali overlay dir {}", current_dir.display()))?
        {
            let entry = entry?;
            let source_path = entry.path();

            if source_path.is_dir() {
                stack.push(source_path);
                continue;
            }

            if source_path.extension().is_none_or(|ext| ext != "smali") {
                continue;
            }

            let relative_path = source_path
                .strip_prefix(source_root)
                .with_context(|| format!("resolve overlay path {}", source_path.display()))?;
            let target_path = target_smali_root.join(relative_path);

            if let Some(parent_dir) = target_path.parent() {
                fs::create_dir_all(parent_dir).with_context(|| {
                    format!("create smali overlay target dir {}", parent_dir.display())
                })?;
            }

            fs::copy(&source_path, &target_path).with_context(|| {
                format!(
                    "copy smali overlay {} to {}",
                    source_path.display(),
                    target_path.display()
                )
            })?;
            copied_files += 1;
        }
    }

    Ok(copied_files)
}

fn render_bridge_smali(name: &str, content: &str, version: &str, library: &str) -> Result<String> {
    let rendered = content
        .replace("__FOTOK_GIT_LABEL__", version)
        .replace("__FOTOK_SO_NAME__", library);
    if name == "FoTokLanguage.smali" {
        return render_language_smali(&rendered);
    }
    if name == "FoTokDynamicColors.smali" {
        return Ok(crate::wallpaper::render_lookup(&rendered));
    }
    let tiktok_version = crate::class_profile::tiktok_version();
    let rendered = super::resources::render(name, rendered, tiktok_version)?;
    if tiktok_version == "48.4.2" {
        return Ok(render_members_4842(name, rendered));
    }
    Ok(rendered)
}

// Member references still use the template descriptors at this stage.
fn render_members_4842(name: &str, content: String) -> String {
    if name == "FoTokProfileNavigation.smali" {
        return content
            .replace(
                "Lcom/google/gson/n;->LJJII(Ljava/lang/String;Ljava/lang/String;)V",
                "Lcom/google/gson/n;->LJJIIJ(Ljava/lang/String;Ljava/lang/String;)V",
            )
            .replace(
                "Lcom/google/gson/n;->LJJ(Ljava/lang/String;Lcom/google/gson/k;)V",
                "Lcom/google/gson/n;->LJJIFFI(Ljava/lang/String;Lcom/google/gson/k;)V",
            );
    }
    let (old, new) = match name {
        "FoTokRssInboxUiBridge.smali" => {
            ("LX/0Bcu;->LJIIIZ()LX/0C7E;", "LX/0Bcu;->LIZIZ()LX/0C7E;")
        }
        "FoTokRssInboxBridge.smali" => ("LX/0Bcu;->LJIIJ:LX/0BaX;", "LX/0Bcu;->LIZ:LX/0BaX;"),
        "FoTokMediaLongPressAction.smali" => (
            "LX/0yRb;->LLJJIJI:Lcom/ss/android/ugc/aweme/feed/model/Aweme;",
            "LX/0yRb;->LLJJJIL:Lcom/ss/android/ugc/aweme/feed/model/Aweme;",
        ),
        "FoTokStickerSheetDownload.smali" => ("LX/0CrK;->LLLIIIIL:I", "LX/0CrK;->LLLIIL:I"),
        "FoTokMediaDownloader.smali" => (
            "TuxActionSheet;->LLJZ:Ljava/lang/CharSequence;",
            "TuxActionSheet;->LLLFF:Ljava/lang/CharSequence;",
        ),
        _ => return content,
    };
    content.replace(old, new)
}

fn git_label(project_root: &Path) -> String {
    let git_dir = project_root.join(".git");
    let commit =
        git_output(&git_dir, &["rev-parse", "--short", "HEAD"]).unwrap_or_else(|| "unknown".into());
    let explicit_label = std::env::var("FOTOK_GIT_LABEL")
        .ok()
        .map(|label| label.trim().to_string())
        .filter(|label| !label.is_empty());
    let release_tag = git_output(
        &git_dir,
        &["describe", "--exact-match", "--tags", "--abbrev=0", "HEAD"],
    );

    format_git_label(&commit, explicit_label.as_deref(), release_tag.as_deref())
}

fn format_git_label(
    commit: &str,
    explicit_label: Option<&str>,
    release_tag: Option<&str>,
) -> String {
    let label = explicit_label.or(release_tag).unwrap_or("Dev");
    format!("{label} ({commit})")
}

fn git_output(git_dir: &Path, args: &[&str]) -> Option<String> {
    let output = Command::new("git")
        .arg("--git-dir")
        .arg(git_dir)
        .args(args)
        .output()
        .ok()?;
    if !output.status.success() {
        return None;
    }
    Some(String::from_utf8_lossy(&output.stdout).trim().to_string())
}

fn smali_string_escape(value: &str) -> String {
    value
        .replace('\\', "\\\\")
        .replace('"', "\\\"")
        .replace('\n', "\\n")
        .replace('\r', "\\r")
}

#[cfg(test)]
mod tests {
    use super::format_git_label;

    #[test]
    fn profile_navigation_renders_4842_editor_members() {
        let template = include_str!(
            "../../../../../android/smali/dev/fotok/bridge/profiles/FoTokProfileNavigation.smali"
        );
        let rendered = super::render_members_4842("FoTokProfileNavigation.smali", template.into());
        assert!(
            rendered.contains("Lcom/google/gson/n;->LJJIIJ(Ljava/lang/String;Ljava/lang/String;)V")
        );
        assert!(
            rendered
                .contains("Lcom/google/gson/n;->LJJIFFI(Ljava/lang/String;Lcom/google/gson/k;)V")
        );
    }

    #[test]
    fn release_build_label_uses_tag_and_commit() {
        assert_eq!(
            format_git_label("9efda82", None, Some("v1.0")),
            "v1.0 (9efda82)"
        );
    }

    #[test]
    fn development_build_label_keeps_commit() {
        assert_eq!(format_git_label("9efda82", None, None), "Dev (9efda82)");
    }
}
