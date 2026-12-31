use std::process::Command as ProcessCommand;

use anyhow::{Context, Result, bail};

use crate::args::{Cli, Command, Format};
use crate::dex::dex_patcher::{PatchDexInvokesRequest, patch_dex_invokes};
use crate::dex::dex_planner::{PlanApkDexRequest, plan_apk_dex, read_plan};
use crate::output;
use crate::packages::apk_inspector::ApkInspector;
use crate::packages::apk_packager::{
    EmbedSoRequest, EntryFileReplacement, PatchLauncherIconApkRequest, PatchManifestApkRequest,
    ReplaceApkEntriesRequest, embed_so, patch_launcher_icon_apk, patch_manifest_apk,
    replace_apk_entries,
};
use crate::packages::apk_signer::{SignApkRequest, sign_apk};
use crate::packages::build_verifier::{VerifyBuildRequest, verify_build};
use crate::packages::zip_packager::{PackDirectoryRequest, pack_directory};
use fotok::RegionProfile;

pub fn run(cli: Cli) -> Result<()> {
    match cli.command {
        Command::OtaCreate { base, target, out } => fotok::ota_patch::create(&base, &target, &out),
        Command::OtaApply { base, patch, out } => fotok::ota_patch::apply(&base, &patch, &out),
        Command::DisassembleDex { dex, out } => crate::dex::smali::disassemble(&dex, &out),
        Command::AssembleSmali {
            dir,
            out,
            overflow_dir,
        } => crate::dex::smali::assemble_directory(&dir, &out, overflow_dir.as_deref()),
        Command::MatchClasses {
            old,
            new,
            smali,
            profile,
            unoc_report,
            to_version,
            require_complete,
        } => {
            let mut descriptors = crate::dex::dex_patcher::class_index::dependencies(&smali)?;
            if let Some(profile) = profile {
                descriptors.include_profile(&profile, to_version.as_deref())?;
            }
            let report = crate::dex::dex_patcher::class_index::compare(
                &old,
                &new,
                &descriptors,
                unoc_report.as_deref(),
            )?;
            println!("{}", serde_json::to_string_pretty(&report)?);
            let matched = report
                .values()
                .filter(|finding| finding.target.is_some())
                .count();
            eprintln!("{matched}/{} FoTok class references mapped", report.len());
            if require_complete && matched != report.len() {
                bail!("incomplete FoTok class mapping");
            }
            Ok(())
        }
        Command::Build { args } => run_build(args),
        Command::Profile { format } => print_profile(format),
        Command::Inspect { path, format } => {
            let report = ApkInspector::new(path).inspect()?;
            output::print_inspection(&report, format)
        }
        Command::EmbedSo {
            apk,
            so,
            abi,
            out,
            lib_name,
        } => {
            let result = embed_so(EmbedSoRequest {
                apk,
                so,
                abi_dir: abi.as_apk_dir().to_string(),
                out,
                lib_name,
            })?;
            println!("wrote {}", result.output_apk.display());
            println!("entry {}", result.apk_entry);
            println!("note: APK signatures are invalidated; run zipalign/apksigner before install");
            Ok(())
        }
        Command::Patch {
            dir,
            external_bridge_dex,
            summary_file,
            dynamic_feature,
            obfuscate_fotok_functions,
            fotok_obfuscation_seed,
        } => {
            let obfuscation_seed =
                resolve_fotok_obfuscation_seed(obfuscate_fotok_functions, fotok_obfuscation_seed);
            let options = crate::smali_patcher::PatchOptions {
                external_bridge_dex,
                summary_file,
                dynamic_feature,
            };
            if let Some(seed) = obfuscation_seed {
                crate::smali_patcher::patch_dir_with_options_and_obfuscation(&dir, options, &seed)?;
            } else {
                crate::smali_patcher::patch_dir_with_options(&dir, options)?;
            }
            println!("Successfully patched smali files in {}", dir.display());
            Ok(())
        }
        Command::WriteBridgeSmali {
            dir,
            obfuscate_fotok_functions,
            fotok_obfuscation_seed,
        } => {
            let obfuscation_seed =
                resolve_fotok_obfuscation_seed(obfuscate_fotok_functions, fotok_obfuscation_seed);
            crate::smali_patcher::write_bridge_smali_with_seed(&dir, obfuscation_seed.as_deref())?;
            println!("wrote FoTok bridge smali files to {}", dir.display());
            Ok(())
        }
        Command::PatchManifest {
            manifest,
            out,
            activity_name,
            provider_name,
            provider_authority,
        } => {
            let manifest_bytes = std::fs::read(&manifest)
                .with_context(|| format!("read binary manifest {}", manifest.display()))?;
            let patched = crate::packages::manifest_patcher::patch_manifest_components(
                &manifest_bytes,
                &activity_name,
                &provider_name,
                &provider_authority,
            )?;
            std::fs::write(&out, patched)
                .with_context(|| format!("write binary manifest {}", out.display()))?;
            println!("wrote {}", out.display());
            Ok(())
        }
        Command::PatchManifestApk {
            apk,
            out,
            activity_name,
            provider_name,
            provider_authority,
        } => {
            let result = patch_manifest_apk(PatchManifestApkRequest {
                apk,
                out,
                activity_name,
                provider_name,
                provider_authority,
            })?;
            println!("wrote {}", result.output_apk.display());
            println!("entry AndroidManifest.xml");
            println!("note: APK signatures are invalidated; run zipalign/apksigner before install");
            Ok(())
        }
        Command::PatchLauncherIconApk { apk, out } => {
            let result = patch_launcher_icon_apk(PatchLauncherIconApkRequest {
                apk,
                out: out.clone(),
            })?;
            println!("wrote {}", result.output_apk.display());
            println!("entries resources.arsc and FoTok launcher icons");
            println!("note: APK signatures are invalidated; run zipalign/apksigner before install");
            Ok(())
        }
        Command::ReplaceApkEntries {
            apk,
            out,
            entries,
            stored_entries,
        } => {
            let replacements = parse_entry_replacements(entries, false)?
                .into_iter()
                .chain(parse_entry_replacements(stored_entries, true)?)
                .collect();
            replace_apk_entries(ReplaceApkEntriesRequest {
                apk,
                out: out.clone(),
                entries: replacements,
            })?;
            println!("wrote {}", out.display());
            println!("note: APK signatures are invalidated; run zipalign/apksigner before install");
            Ok(())
        }
        Command::PackZipDir { dir, out } => {
            let output = pack_directory(PackDirectoryRequest { dir, out })?;
            println!("wrote {}", output.display());
            Ok(())
        }
        Command::PlanApkDex { apk, out } => {
            let plan = plan_apk_dex(PlanApkDexRequest {
                apk,
                out: out.clone(),
            })?;
            let planned_count = plan
                .dex_entries
                .iter()
                .filter(|entry| entry.planned)
                .count();
            println!("wrote {}", out.display());
            println!(
                "planned {planned_count}/{} dex entries",
                plan.dex_entries.len()
            );
            Ok(())
        }
        Command::ListPlannedDex { plan, all } => {
            let plan = read_plan(&plan)?;
            for entry in plan.dex_entries.iter().filter(|entry| all || entry.planned) {
                println!("{}", entry.entry);
            }
            Ok(())
        }
        Command::PatchDexInvokes {
            dex,
            out,
            report,
            dry_run,
            require_complete,
            seed_references,
        } => {
            let result = patch_dex_invokes(PatchDexInvokesRequest {
                dex,
                out: out.clone(),
                report,
                dry_run,
                require_complete,
                seed_references,
            })?;
            println!("wrote {}", out.display());
            println!(
                "region invoke targets: {}, patchable: {}, patched: {}",
                result.target_invokes, result.patchable_invokes, result.patched_invokes
            );
            Ok(())
        }
        Command::SignApk {
            apk,
            out,
            tmp_dir,
            zipalign_bin,
            apksigner_bin,
            keystore,
            key_alias,
            storepass,
            keypass,
            min_sdk,
            verify_min_sdk,
            v1_signing_enabled,
            keep_original_v1_signature,
        } => {
            let output = sign_apk(SignApkRequest {
                apk,
                out,
                tmp_dir,
                zipalign_bin,
                apksigner_bin,
                keystore,
                key_alias,
                storepass,
                keypass,
                min_sdk,
                verify_min_sdk,
                v1_signing_enabled,
                keep_original_v1_signature,
            })?;
            println!("wrote {}", output.display());
            Ok(())
        }
        Command::VerifyBuild {
            package,
            source,
            package_name,
            abi,
        } => {
            let report = verify_build(VerifyBuildRequest {
                package,
                package_name,
                abi_dir: abi.clone(),
            })?;
            if let Some(source) = source {
                crate::packages::build_verifier::verify_source(
                    &source,
                    &report.package,
                    &abi,
                    &report.bridge_dex_entry,
                    report.base_apk_entry.as_deref(),
                    std::env::var("FOTOK_OBFUSCATION_SEED")
                        .ok()
                        .filter(|seed| !seed.is_empty())
                        .as_deref(),
                )?;
            }
            println!("verified {}", report.package.display());
            if let Some(base_apk_entry) = report.base_apk_entry {
                println!("base APK: {base_apk_entry}");
            }
            println!("DEX entries: {}", report.dex_count);
            println!("bridge DEX: {}", report.bridge_dex_entry);
            println!("menu list hook DEX: {}", report.menu_list_dex_entry);
            println!("menu click hook DEX: {}", report.menu_click_dex_entry);
            println!(
                "settings icon bridge DEX: {}",
                report.settings_icon_bridge_dex_entry
            );
            println!(
                "settings icon state hook DEX: {}",
                report.settings_icon_state_hook_dex_entry
            );
            println!(
                "settings icon resolver hook DEX: {}",
                report.settings_icon_resolver_hook_dex_entry
            );
            println!(
                "comment sticker quick-save hook DEX: {}",
                report.comment_sticker_quick_save_dex_entry
            );
            println!(
                "sticker download bridge DEX: {}",
                report.sticker_download_bridge_dex_entry
            );
            println!(
                "comment sticker download hook DEX: {}",
                report.sticker_download_hook_dex_entry
            );
            println!(
                "media download bridge DEX: {}",
                report.media_download_bridge_dex_entry
            );
            println!(
                "media download hook DEX: {}",
                report.media_download_hook_dex_entry
            );
            println!(
                "comment filter hook DEXes: {}",
                report.comment_filter_dex_entries.join(", ")
            );
            println!("copy UID bridge DEX: {}", report.copy_uid_bridge_dex_entry);
            println!(
                "profile copy UID hook DEX: {}",
                report.copy_uid_profile_hook_dex_entry
            );
            println!(
                "copy UID title/tag hook DEX: {}",
                report.copy_uid_title_hook_dex_entry
            );
            println!(
                "streak bind/auto-send hook DEX: {}",
                report.streak_session_bind_dex_entry
            );
            println!(
                "migrated-feature bridge DEX: {}",
                report.migrated_bridge_dex_entry
            );
            println!(
                "RSS fake-message registry hook DEX: {}",
                report.rss_registry_dex_entry
            );
            println!(
                "RSS visible-message merge hook DEX: {}",
                report.rss_visible_messages_dex_entry
            );
            println!(
                "RSS fallback-conversation hook DEXes: {}",
                report.rss_fallback_conversation_dex_entries.join(", ")
            );
            println!(
                "RSS session-list hook DEXes: {}",
                report.rss_session_list_dex_entries.join(", ")
            );
            println!(
                "RSS session-snapshot hook DEXes: {}",
                report.rss_session_snapshot_dex_entries.join(", ")
            );
            println!(
                "RSS session-wrapper hook DEX: {}",
                report.rss_session_wrapper_dex_entry
            );
            println!("RSS inbox-row hook DEX: {}", report.rss_inbox_row_dex_entry);
            println!(
                "current-message JSON capture hook DEXes: {}",
                report.message_json_capture_dex_entries.join(", ")
            );
            println!(
                "sticker-moderation hook DEX: {}",
                report.sticker_moderation_dex_entry
            );
            println!(
                "current-accent bridge DEX: {}",
                report.accent_bridge_dex_entry
            );
            println!(
                "native Compose version-footer hook DEX: {}",
                report.compose_version_footer_hook_dex_entry
            );
            println!(
                "current like-drawable pair hook DEX: {}",
                report.accent_drawable_pair_dex_entry
            );
            println!(
                "current like-Lottie hook DEX: {}",
                report.accent_lottie_dex_entry
            );
            println!(
                "current main-comment accent hook DEX: {}",
                report.accent_main_comment_dex_entry
            );
            println!(
                "current compact-comment accent hook DEX: {}",
                report.accent_compact_comment_dex_entry
            );
            println!(
                "current photo-comment accent hook DEX: {}",
                report.accent_photo_comment_dex_entry
            );
            if let Some(entry) = report.accent_photo_comment_v2_dex_entry {
                println!("current photo-comment V2 accent hook DEX: {entry}");
            }
            println!(
                "current WebSocket send hook DEX: {}",
                report.ws_send_hook_dex_entry
            );
            println!("native library: {}", report.native_library_entry);
            Ok(())
        }
        Command::JniSnippets => {
            output::print_jni_snippets();
            Ok(())
        }
    }
}

fn parse_entry_replacements(
    values: Vec<String>,
    stored: bool,
) -> Result<Vec<EntryFileReplacement>> {
    values
        .into_iter()
        .map(|value| {
            let (entry_name, file) = value
                .split_once('=')
                .with_context(|| format!("entry replacement must use ENTRY=FILE: {value}"))?;
            Ok(EntryFileReplacement {
                entry_name: entry_name.to_string(),
                file: file.into(),
                stored,
                unix_permissions: if stored { Some(0o755) } else { None },
            })
        })
        .collect()
}

fn resolve_fotok_obfuscation_seed(enabled: bool, seed: Option<String>) -> Option<String> {
    enabled
        .then(|| seed.unwrap_or_else(|| crate::smali_patcher::DEFAULT_OBFUSCATION_SEED.to_string()))
}

fn run_build(args: Vec<String>) -> Result<()> {
    let project_root = crate::project::root()?;
    let build_script = project_root.join("scripts").join("build.sh");
    let current_exe = std::env::current_exe().context("resolve current executable path")?;

    let mut command = ProcessCommand::new(&build_script);
    if let Some(path) = std::env::var_os("FOTOK_CLASS_PROFILE") {
        command.env("FOTOK_CLASS_PROFILE", std::fs::canonicalize(path)?);
    }
    let status = command
        .current_dir(project_root)
        .env("FOTOK_PATCHER_BIN", current_exe)
        .args(args)
        .status()
        .with_context(|| format!("run {}", build_script.display()))?;

    if !status.success() {
        bail!("build script exited with {status}");
    }
    Ok(())
}

fn print_profile(format: Format) -> Result<()> {
    let profile = RegionProfile::ua();
    match format {
        Format::Text => {
            println!("country_iso={}", profile.country_iso);
            println!("sim_country_iso={}", profile.sim_country_iso);
            println!("network_country_iso={}", profile.network_country_iso);
            println!("sim_operator={}", profile.sim_operator);
            println!("network_operator={}", profile.network_operator);
            println!("locale={}", profile.locale);
            println!("time_zone={}", profile.time_zone);
        }
        Format::Json => println!("{}", serde_json::to_string(&profile)?),
        Format::PrettyJson => println!("{}", serde_json::to_string_pretty(&profile)?),
    }
    Ok(())
}
