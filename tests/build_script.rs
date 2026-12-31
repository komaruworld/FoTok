use std::fs;
use std::process::Command;

fn function_body<'a>(script: &'a str, name: &str) -> &'a str {
    let start_marker = format!("{name}() {{");
    let start = script.find(&start_marker).expect("function start");
    let after_start = &script[start..];
    let end = after_start
        .find("\n}\n\n")
        .expect("function should end before next top-level item");
    &after_start[..end]
}

#[test]
fn package_apk_uses_rust_signer_with_v1_disabled_by_default() {
    let script = fs::read_to_string("scripts/build.sh").expect("read scripts/build.sh");
    let package_body = function_body(&script, "package_apk");
    let apktool_body = function_body(&script, "rebuild_apktool_project");

    assert!(
        apktool_body.contains(" b \"$project_dir\" -c -o "),
        "build script should rebuild apktool projects with apktool"
    );
    assert!(
        apktool_body.contains(" -c "),
        "apktool build should use copy-original mode"
    );
    assert!(
        script.contains(r#"SIGN_V1_ENABLED="${SIGN_V1_ENABLED:-0}""#)
            && script.contains("SIGN_VERIFY_MIN_SDK=24")
            && package_body.contains("sign-apk")
            && package_body.contains(r#"--verify-min-sdk "$SIGN_VERIFY_MIN_SDK""#),
        "build script should use the Rust signer and verify against V2-capable Android by default"
    );
    assert!(
        package_body.contains("sign_args+=(--v1-signing-enabled)"),
        "V1 signing should only be enabled when SIGN_V1_ENABLED=1"
    );
    assert!(
        script.contains(r#"KEEP_ORIGINAL_V1_SIGNATURE="${KEEP_ORIGINAL_V1_SIGNATURE:-0}""#)
            && script.contains("--keep-original-v1-signature)")
            && package_body.contains("sign_args+=(--keep-original-v1-signature)"),
        "the original V1 metadata flag should be forwarded to the Rust signer"
    );
    assert!(
        package_body.contains(r#""$FOTOK_PATCHER_BIN" "${sign_args[@]}""#),
        "signed APKs should be delegated to the Rust signer"
    );
    assert!(
        !package_body.contains("'META-INF/*'"),
        "original signature files should not be stripped before signing"
    );

    assert!(
        !package_body.contains("$APKSIGNER_BIN\" sign")
            && !package_body.contains("$APKSIGNER_BIN\" verify"),
        "package_apk should not hand-roll apksigner calls in bash"
    );
}

#[test]
fn arm64_only_build_removes_other_native_libraries_before_signing() {
    let script = fs::read_to_string("scripts/build.sh").expect("read scripts/build.sh");
    let package_body = function_body(&script, "package_apk");
    let strip_body = function_body(&script, "strip_non_arm64_native_libraries");
    let signing_fingerprint_body = function_body(&script, "compute_signing_fingerprint");

    assert!(script.contains("--arm64-only"));
    assert!(script.contains(r#"--arm64-only) ABI="arm64-v8a"; ARM64_ONLY=1"#));
    assert!(package_body.contains("strip_non_arm64_native_libraries"));
    assert!(strip_body.contains("lib/arm64-v8a/*"));
    assert!(strip_body.contains("lib/*/*"));
    assert!(strip_body.contains(r#""$ZIP_BIN" -q -d "$apk""#));
    assert!(signing_fingerprint_body.contains("arm64-only=%s"));
}

#[test]
fn dev_xapk_target_uses_full_patch_cache_and_current_apkeep() {
    let makefile = fs::read_to_string("Makefile").expect("read Makefile");

    assert!(
        makefile.contains("dev-xapk:"),
        "Makefile should expose a fast dev XAPK target"
    );
    assert!(
        makefile.contains("--dev-cache"),
        "dev XAPK target should enable the build cache"
    );
    assert!(
        makefile.contains("cargo run --locked --release -- build"),
        "dev XAPK target should use the cargo build entrypoint"
    );
    assert!(
        makefile.contains(r#"BUILD_LOW_PRIORITY="$${BUILD_LOW_PRIORITY:-1}""#),
        "dev XAPK target should lower build priority by default"
    );
    assert!(
        makefile.contains(r#"APKEEP_CHECK_UPDATE="$${APKEEP_CHECK_UPDATE:-1}""#)
            && !makefile.contains("--input-xapk-dir"),
        "dev XAPK target should let the build pipeline fetch the current full XAPK"
    );
    assert!(
        !makefile
            .lines()
            .find(|line| line.starts_with("\t") && line.contains("dev-cache"))
            .unwrap_or("")
            .contains("--fast-app-patch"),
        "dev XAPK must not use the reduced fast-app patch path"
    );
}

#[test]
fn fotok_function_obfuscation_is_seeded_and_scoped_to_bridge_code() {
    let script = fs::read_to_string("scripts/build.sh").expect("read scripts/build.sh");
    let bridge_body = function_body(&script, "build_bridge_dex");
    let patch_fingerprint_body = function_body(&script, "compute_patch_fingerprint");

    assert!(script.contains("--obfuscate-fotok-functions"));
    assert!(script.contains(r#"FOTOK_OBFUSCATE_FUNCTIONS="${FOTOK_OBFUSCATE_FUNCTIONS:-0}""#));
    assert!(script.contains("od -An -N32 -tx1 /dev/urandom"));
    assert!(bridge_body.contains("write-bridge-smali"));
    assert!(bridge_body.contains(r#""${FOTOK_OBFUSCATION_ARGS[@]}""#));
    assert!(patch_fingerprint_body.contains("fotok-obfuscate-functions="));
    assert!(patch_fingerprint_body.contains("fotok-obfuscation-seed="));
}

#[test]
fn completed_builds_verify_startup_and_menu_hooks() {
    let script = fs::read_to_string("scripts/build.sh").expect("read scripts/build.sh");
    let verify_body = function_body(&script, "verify_build_output");
    let process_input_body = function_body(&script, "process_input");
    let makefile = fs::read_to_string("Makefile").expect("read Makefile");

    assert!(
        script.contains(r#"VERIFY_BUILD_OUTPUT="${VERIFY_BUILD_OUTPUT:-1}""#),
        "final build verification should be enabled by default"
    );
    assert!(
        verify_body.contains("verify-build")
            && verify_body.contains("--package-name")
            && verify_body.contains("--abi"),
        "build verification should delegate APK/XAPK inspection to the Rust verifier"
    );
    assert!(
        process_input_body.contains("verify_build_output \"$OUT_APK\"")
            && process_input_body.contains("verify_build_output \"$out_xapk_path\""),
        "single APK and XAPK builds should both verify final FoTok hooks"
    );
    assert!(
        makefile.contains("verify-xapk:") && makefile.contains("verify-build --package"),
        "Makefile should expose standalone XAPK verification"
    );
}

#[test]
fn dynamic_features_are_processed_individually_in_order() {
    let output = Command::new("bash")
        .args([
            "-c",
            r#"
            source scripts/build.sh
            patch_dynamic_feature_dex() { [[ "$2" != */libdex_optional.so ]]; }
            replacements=()
            patch_dynamic_features input.apk "/tmp/path with spaces" replacements
            printf '%s\n' "${replacements[@]}"
        "#,
        ])
        .env("ABI", "arm64-v8a")
        .env(
            "DYNAMIC_FEATURE_DEX_MODULES",
            "df_im_bootfinish optional\nsecond",
        )
        .output()
        .unwrap();
    assert!(
        output.status.success(),
        "{}",
        String::from_utf8_lossy(&output.stderr)
    );
    assert_eq!(
        String::from_utf8(output.stdout)
            .unwrap()
            .lines()
            .collect::<Vec<_>>(),
        [
            "--entry",
            "lib/arm64-v8a/libdex_df_im_bootfinish.so=/tmp/path with spaces/libdex_df_im_bootfinish.so",
            "--entry",
            "lib/arm64-v8a/libdex_second.so=/tmp/path with spaces/libdex_second.so",
        ]
    );
}

#[test]
fn ci_dex_cache_reuses_only_matching_assembled_content() {
    let output = Command::new("bash")
        .args([
            "-c",
            r#"
            source scripts/build.sh
            test_dir="$(mktemp -d)"
            trap 'rm -rf -- "$test_dir"' EXIT
            FOTOK_CI_DEX_CACHE="$test_dir/cache"
            SMALI_BIN=fake
            mkdir -p "$FOTOK_CI_DEX_CACHE" "$test_dir/one" "$test_dir/two"
            printf 'same' > "$test_dir/one/class.smali"
            cp "$test_dir/one/class.smali" "$test_dir/two/class.smali"
            count=0
            assemble_smali() {
              count=$((count + 1))
              cp "$1/class.smali" "$2"
            }
            assemble_host_dex "$test_dir/one" "$test_dir/first.dex" profile1
            assemble_host_dex "$test_dir/two" "$test_dir/second.dex" profile1
            [[ "$count" == 1 ]]
            cmp "$test_dir/first.dex" "$test_dir/second.dex"
            assemble_host_dex "$test_dir/two" "$test_dir/third.dex" profile2
            printf 'different' > "$test_dir/two/class.smali"
            assemble_host_dex "$test_dir/two" "$test_dir/fourth.dex" profile1
            [[ "$count" == 3 ]]
            cmp "$test_dir/two/class.smali" "$test_dir/fourth.dex"
            for cached in "$FOTOK_CI_DEX_CACHE"/*/host.dex; do
              printf 'damaged' > "$cached"
            done
            assemble_host_dex "$test_dir/two" "$test_dir/fifth.dex" profile1
            [[ "$count" == 4 ]]
            cmp "$test_dir/two/class.smali" "$test_dir/fifth.dex"
        "#,
        ])
        .output()
        .unwrap();
    assert!(
        output.status.success(),
        "{}",
        String::from_utf8_lossy(&output.stderr)
    );
}

#[test]
fn failed_verification_preserves_previous_download() {
    let dir = tempfile::tempdir().unwrap();
    for (input, output) in [("INPUT_APK", "OUT_APK"), ("INPUT_XAPK", "OUT_XAPK")] {
        let destination = dir.path().join("previous package");
        fs::write(&destination, b"verified").unwrap();
        let result = Command::new("bash")
            .args([
                "-c",
                r#"
                source scripts/build.sh
                process_input() {
                  if [[ -n "$INPUT_APK" ]]; then
                    printf incomplete > "$OUT_APK"
                  else
                    printf incomplete > "$OUT_XAPK"
                  fi
                  return 1
                }
                publish_package
            "#,
            ])
            .env("TMP_ROOT", dir.path())
            .env("INPUT_APK", "")
            .env(input, "stock")
            .env(output, &destination)
            .output()
            .unwrap();
        assert_eq!(result.status.code(), Some(1));
        assert_eq!(fs::read(destination).unwrap(), b"verified");
    }
}

#[test]
fn fast_app_patch_plans_comment_sticker_quick_save_experiment() {
    let script = fs::read_to_string("scripts/build.sh").expect("read scripts/build.sh");
    let planner_body = function_body(&script, "needs_patching_dex");

    assert!(
        planner_body
            .contains("Lcom/ss/android/ugc/aweme/experiment/CommentStickerConsumptionSpecExp;")
            && planner_body.contains("stickerQuickSave"),
        "fast app patching should include the DEX that defines the comment-sticker quick-save gate"
    );
}

#[test]
fn fast_app_patch_plans_dm_sticker_renderer() {
    let script = fs::read_to_string("scripts/build.sh").expect("read scripts/build.sh");
    let planner_body = function_body(&script, "needs_patching_dex");

    assert!(
        planner_body.contains("typingRecommendStickerAnalytics"),
        "fast app patching should include the shared DM sticker renderer"
    );
}

#[test]
fn fast_app_patch_plans_comment_sticker_download_host() {
    let script = fs::read_to_string("scripts/build.sh").expect("read scripts/build.sh");
    let planner_body = function_body(&script, "needs_patching_dex");

    assert!(
        planner_body.contains("CommentLongPressFragment$loadLongPressItems$2")
            && planner_body.contains("unsave_sticker"),
        "fast app patching should include the native comment-sticker long-press host"
    );
}

#[test]
fn fast_app_patch_plans_comment_sticker_download_quick_popup_host() {
    let script = fs::read_to_string("scripts/build.sh").expect("read scripts/build.sh");
    let planner_body = function_body(&script, "needs_patching_dex");

    assert!(
        planner_body.contains("CommentImageComponent$onStickerLongPress$1$1$1"),
        "fast app patching should include the native comment-sticker quick-popup host"
    );
}

#[test]
fn fast_app_patch_plans_comment_photo_saver() {
    let script = fs::read_to_string("scripts/build.sh").expect("read scripts/build.sh");

    assert!(
        script.contains("\"[tiktok_logo]\""),
        "fast app patching should include the current comment-photo saver"
    );
}

#[test]
fn fast_app_patch_plans_screen_capture_detection_hosts() {
    let script = fs::read_to_string("scripts/build.sh").expect("read scripts/build.sh");
    let planner_body = function_body(&script, "needs_patching_dex");

    assert!(planner_body.contains("registerScreenCaptureCallback"));
    assert!(planner_body.contains("[onDisplayAdded]"));
}

#[test]
fn fast_app_patch_plans_long_press_speed_lock_hosts() {
    let script = fs::read_to_string("scripts/build.sh").expect("read scripts/build.sh");
    let planner_body = function_body(&script, "needs_patching_dex");

    assert!(planner_body.contains("long_press_speed_up_enable"));
    assert!(planner_body.contains("long_press_speed_up_lock"));
}

#[test]
fn fast_app_patch_plans_playback_speed_hosts() {
    let script = fs::read_to_string("scripts/build.sh").expect("read scripts/build.sh");
    let planner_body = function_body(&script, "needs_patching_dex");

    assert!(planner_body.contains("com/ss/android/ugc/aweme/feed/panel/BaseListFragmentPanel;"));
    assert!(planner_body.contains("com/ss/android/ugc/aweme/feed/controller/PlayerController;"));
    assert!(planner_body.contains("swipe_up_lock_persist"));
}

#[test]
fn fast_app_patch_plans_external_link_hosts() {
    let script = fs::read_to_string("scripts/build.sh").expect("read scripts/build.sh");
    let planner_body = function_body(&script, "needs_patching_dex");

    assert!(planner_body.contains("Context_startActivity_1"));
    assert!(planner_body.contains("external_website_security_pop_up_window_show"));
    assert!(planner_body.contains("SparkContextContainerId"));
}

#[test]
fn fast_app_patch_plans_fotok_settings_icon_hosts() {
    let script = fs::read_to_string("scripts/build.sh").expect("read scripts/build.sh");
    let planner_body = function_body(&script, "needs_patching_dex");

    assert!(planner_body.contains("OpenDebugCellState(eventSink="));
    assert!(planner_body.contains("com/bytedance/tux/drawable/TuxIconDrawable;"));
}

#[test]
fn dev_cache_keys_include_patch_inputs_and_signing() {
    let script = fs::read_to_string("scripts/build.sh").expect("read scripts/build.sh");
    let patch_fingerprint_body = function_body(&script, "compute_patch_fingerprint");
    let signing_fingerprint_body = function_body(&script, "compute_signing_fingerprint");
    let apk_key_body = function_body(&script, "cache_key_for_apk");
    let smali_key_body = function_body(&script, "cache_key_for_smali_dex");
    let disassemble_body = function_body(&script, "disassemble_dex_to_smali");
    let patched_dex_key_body = function_body(&script, "cache_key_for_patched_dex");
    let bridge_dex_key_body = function_body(&script, "cache_key_for_bridge_dex");
    let build_bridge_dex_body = function_body(&script, "build_bridge_dex");
    let build_bridge_dex_cached_body = function_body(&script, "build_bridge_dex_cached");
    let dex_plan_key_body = function_body(&script, "cache_key_for_dex_plan");
    let contains_lib_abi_body = function_body(&script, "contains_lib_abi");
    let process_input_body = function_body(&script, "process_input");
    let patch_apk_body = function_body(&script, "patch_apk");
    let patch_library_body = function_body(&script, "patch_library_only");
    let patch_manifest_body = function_body(&script, "patch_base_manifest");
    let process_xapk_body = function_body(&script, "process_xapk_apk");
    let early_patched_cache_pos = patch_apk_body
        .find("restore_cached_patched_dex")
        .expect("early patched DEX cache lookup");
    let disassembly_pos = patch_apk_body
        .find("disassemble_dex_to_smali")
        .expect("DEX disassembly call");

    assert!(
        script.contains("--dev-cache"),
        "build script should expose the dev cache flag"
    );
    assert!(
        script.contains("--input-xapk-dir"),
        "build script should accept unpacked XAPK directories"
    );
    assert!(
        patch_fingerprint_body.contains("$SO_SOURCE_DIR/src"),
        "cache key should include Rust patcher sources"
    );
    assert!(
        patch_fingerprint_body
            .contains(r#"sha256sum "${FOTOK_CLASS_PROFILE:-$DEFAULT_CLASS_PROFILE}""#),
        "cache key should include the contents of the active TikTok class profile"
    );
    assert!(
        patch_fingerprint_body.contains("$SO_SOURCE_DIR/android/smali"),
        "cache key should include smali templates"
    );
    assert!(
        patch_fingerprint_body.contains("$SO_SOURCE_DIR/locales"),
        "cache key should include localization catalogs"
    );
    assert!(
        patch_fingerprint_body.contains("$SO_SOURCE_DIR/android/overlays/smali"),
        "cache key should include smali overlays"
    );
    assert!(
        apk_key_body.contains(r#"if [[ "$action" == "code-full" || "$action" == "code-fast" || "$action" == "lib-only" ]]"#)
            && apk_key_body.contains("patch=%s"),
        "cached code and native splits must reflect the current feature patches"
    );
    assert!(
        apk_key_body.contains("hash_file \"$SO_FILE\""),
        "cache key should include libfotok.so for patched APKs"
    );
    assert!(
        smali_key_body.contains("kind=smali-dex")
            && smali_key_body.contains("hash_file \"$dex\"")
            && !smali_key_body.contains("PATCH_FINGERPRINT"),
        "smali disassembly cache should be keyed by dex/build inputs, not FoTok patch outputs"
    );
    assert!(
        disassemble_body.contains("restore_cached_smali")
            && disassemble_body.contains("store_cached_smali"),
        "dex disassembly should restore/store clean smali cache entries"
    );
    assert!(
        patched_dex_key_body.contains("kind=patched-dex")
            && patched_dex_key_body.contains("PATCH_FINGERPRINT")
            && patched_dex_key_body.contains("so-name=%s"),
        "patched dex cache should include patch inputs and load-library identity"
    );
    assert!(
        bridge_dex_key_body.contains("kind=bridge-dex")
            && bridge_dex_key_body.contains("PATCH_FINGERPRINT")
            && bridge_dex_key_body.contains("so-name=%s"),
        "standalone bridge dex cache should include bridge patch inputs and load-library identity"
    );
    assert!(
        build_bridge_dex_body.contains("BRIDGE_SMALI_JAVA_OPTS")
            && build_bridge_dex_body.contains("BRIDGE_SMALI_JOBS")
            && build_bridge_dex_body.contains("rm -rf \"$bridge_smali_dir\""),
        "standalone bridge dex assembly should use bridge-specific smali limits and clean up temporary smali"
    );
    assert!(
        build_bridge_dex_cached_body.contains("mktemp -p")
            && build_bridge_dex_cached_body.contains("rm -f \"$tmp_dex\""),
        "standalone bridge dex cache writes should use a unique temporary file and clean it up on failure"
    );
    assert!(
        dex_plan_key_body.contains("kind=dex-plan")
            && dex_plan_key_body.contains("PATCH_FINGERPRINT"),
        "dex planner cache should include APK identity and patch planner inputs"
    );
    assert!(
        signing_fingerprint_body.contains("SIGN_KEYSTORE")
            && signing_fingerprint_body.contains("SIGN_V1_ENABLED"),
        "cache key should include signing configuration"
    );
    assert!(
        !contains_lib_abi_body.contains("grep -q"),
        "native split detection should not use grep -q under pipefail"
    );
    assert!(
        patch_library_body.contains("replace-apk-entries")
            && patch_library_body.contains("patch_dynamic_features")
            && !patch_library_body.contains(r#""$UNZIP_BIN" -q"#),
        "library-only APK patching should stream through the Rust packer"
    );
    assert!(
        patch_manifest_body.contains("patch-manifest-apk")
            && patch_manifest_body.contains("--provider-authority")
            && !patch_manifest_body.contains("unzip -p")
            && !patch_manifest_body.contains("zip -q -d"),
        "manifest APK patching should replace the manifest and declare the FoTok startup provider through the Rust packer"
    );
    assert!(
        patch_apk_body.contains(r#"require_app_class="${3:-1}""#),
        "base APK patching should still identify base/single APKs for bridge dex injection"
    );
    assert!(
        patch_apk_body.contains("disassemble_dex_to_smali")
            && !patch_apk_body.contains(r#""$BAKSMALI_BIN" disassemble "$dex_file""#),
        "full code patching should use the clean smali disassembly cache"
    );
    assert!(
        early_patched_cache_pos < disassembly_pos
            && patch_apk_body.contains("dexes_to_replace+=(\"$dex_entry:$cached_rebuilt\")")
            && patch_apk_body.contains("continue"),
        "final patched DEX cache hits should bypass disassembly and whole-tree smali patching"
    );
    assert!(
        patch_apk_body.contains("replace-apk-entries")
            && patch_apk_body.contains("patch-launcher-icon-apk")
            && patch_apk_body.contains("ensure_dex_plan")
            && patch_apk_body.contains("list-planned-dex --plan")
            && patch_apk_body.contains("try_patch_dex_invokes_fast")
            && script.contains("--seed-references")
            && patch_apk_body.contains("Patching base manifest before signing")
            && script.contains("Base manifest already patched before signing")
            && script.contains("FOTOK_EXPERIMENTAL_DEX_SEED=1")
            && script.contains("Rust DEX patcher pre-patched region invokes")
            && !patch_apk_body.contains(
                r#"mv "$fast_dex" "$dex_file"
      dexes_to_replace"#
            )
            && !patch_apk_body.contains(
                r#"mv "$fast_dex" "$dex_file"
      continue"#
            )
            && patch_apk_body.contains(
                "Skipping smali patcher; no planned dex entries required smali disassembly"
            )
            && patch_apk_body.contains("restore_cached_patched_dex")
            && patch_apk_body.contains("--external-bridge-dex")
            && patch_apk_body.contains("--summary-file")
            && patch_apk_body.contains("patch planner found no changes")
            && patch_apk_body.contains("build_bridge_dex_cached")
            && !patch_apk_body.contains("bridge_pid")
            && !patch_apk_body.contains(r#"wait "$bridge_pid""#)
            && patch_apk_body.contains("next_classes_dex_entry")
            && !patch_apk_body.contains("patch_application_smali")
            && !patch_apk_body.contains("extract_app_class")
            && !patch_apk_body.contains(r#"if [[ "$dex_idx" -eq 1 ]]"#)
            && !patch_apk_body.contains(r#"for dex_entry in "${dex_entries[@]}"; do"#)
            && !patch_apk_body.contains(r#""$UNZIP_BIN" -q "$in_apk" -d "$unpack_dir""#)
            && !patch_apk_body.contains("repack_zip \"$unpack_dir\""),
        "full code patching should try the Rust DEX patcher before falling back to smali"
    );
    assert!(
        process_xapk_body.contains("require_app_class=0")
            && process_xapk_body.contains("require_app_class=1")
            && process_xapk_body
                .contains(r#"patch_apk "$apk" "${apk}.patched" "$require_app_class""#),
        "XAPK split APKs with classes should be patchable without a startup Application class"
    );
    assert!(
        process_input_body.contains("out_xapk_path=\"$PWD/$out_xapk_path\"")
            && process_input_body
                .contains("pack-zip-dir --dir \"$staging\" --out \"$out_xapk_path\""),
        "XAPK output should remain outside staging and be packed through the Rust zip writer"
    );
}

#[test]
fn dev_build_limits_parallel_jvm_load() {
    let script = fs::read_to_string("scripts/build.sh").expect("read scripts/build.sh");
    let patch_apk_body = function_body(&script, "patch_apk");
    let process_input_body = function_body(&script, "process_input");

    assert!(
        script.contains(r#"SMALI_JAVA_OPTS="${SMALI_JAVA_OPTS:--Xmx1g}""#),
        "smali JVM heap should default to 1 GiB"
    );
    assert!(
        script.contains(r#"BRIDGE_SMALI_JAVA_OPTS="${BRIDGE_SMALI_JAVA_OPTS:--Xmx512m}""#),
        "standalone bridge dex assembly should use a smaller JVM than full dex assembly"
    );
    assert!(
        script.contains("DEFAULT_SMALI_JOBS=1"),
        "default to one smali worker"
    );
    assert!(
        script.contains(r#"BRIDGE_SMALI_JOBS="${BRIDGE_SMALI_JOBS:-1}""#),
        "standalone bridge dex assembly should default to one smali worker"
    );
    assert!(
        script.contains("DEFAULT_DEX_JOBS=1"),
        "default to one DEX JVM"
    );
    assert!(
        script.contains("DEFAULT_XAPK_JOBS=1"),
        "process APKs sequentially by default"
    );
    assert!(
        patch_apk_body.contains(">= DEX_JOBS"),
        "dex disassembly and assembly should use the DEX_JOBS limiter"
    );
    assert!(
        process_input_body.contains("XAPK_JOBS > 0 && running_jobs >= XAPK_JOBS"),
        "split APK processing should allow an explicit unlimited XAPK_JOBS mode"
    );
    assert!(
        script.contains("maybe_reexec_low_priority")
            && script.contains(r#"ORIGINAL_ARGS=("$@")"#)
            && script.contains(r#"main "${ORIGINAL_ARGS[@]}""#)
            && script.contains("ionice -c \"$BUILD_IONICE_CLASS\"")
            && script.contains("nice -n \"$BUILD_NICE\""),
        "build script should support nice/ionice low-priority execution without losing CLI args"
    );
}

#[test]
fn apkeep_fetch_checks_versions_before_downloading() {
    let script = fs::read_to_string("scripts/build.sh").expect("read scripts/build.sh");
    let paths = fs::read_to_string("scripts/build-paths.sh").expect("read build path defaults");
    let fetch_body = function_body(&script, "fetch_with_apkeep");

    assert!(
        paths.contains(r#"APKEEP_OUTPUT_DIR="${APKEEP_OUTPUT_DIR:-$WORKDIR/cache/apkeep}""#),
        "apkeep should use the project's download cache by default"
    );
    assert!(
        script.contains(r#"APKEEP_CMD="${APKEEP_CMD:-apkeep -a %PACKAGE% -d apk-pure %OUTPUT%}""#),
        "apkeep download should default to APKPure and use OUTPATH as the cache dir"
    );
    assert!(
        script.contains(
            r#"APKEEP_LIST_CMD="${APKEEP_LIST_CMD:-apkeep -l -a %PACKAGE% -d apk-pure}""#
        ),
        "apkeep should have a separate list-versions command"
    );
    assert!(
        fetch_body.contains("latest_apkeep_version"),
        "fetch should check the remote latest version before downloading"
    );
    assert!(
        fetch_body.contains("local_cached_version"),
        "fetch should compare against the cached APK/XAPK version"
    );
    assert!(
        fetch_body.contains("Cached APKPure version is current"),
        "fetch should use the cache when local and latest versions match"
    );
    assert!(
        fetch_body.contains("apkeep-download-XXXXXX")
            && fetch_body.contains("select_downloaded_apkeep_candidate")
            && fetch_body.contains("store_apkeep_download"),
        "fresh apkeep downloads should be isolated before being copied into the package cache"
    );
}

#[test]
fn repack_zip_replaces_resources_arsc_as_stored_entry() {
    let script = fs::read_to_string("scripts/build.sh").expect("read scripts/build.sh");
    let repack_body = function_body(&script, "repack_zip");

    assert!(
        repack_body.contains(r#""$ZIP_BIN" -q -d "$out_apk" resources.arsc"#),
        "repack should delete any compressed resources.arsc before adding the stored copy"
    );
    assert!(
        repack_body.contains(r#""$ZIP_BIN" -q -0 "$out_apk" resources.arsc"#),
        "repack should add resources.arsc with compression disabled"
    );
}

#[test]
fn startup_provider_replaces_application_startup_patch_for_full_builds() {
    let script = fs::read_to_string("scripts/build.sh").expect("read scripts/build.sh");
    let patch_body = function_body(&script, "patch_application_smali");
    let patch_apk_body = function_body(&script, "patch_apk");
    let patch_manifest_body = function_body(&script, "patch_base_manifest");

    assert!(
        patch_body.contains("FoTokRssScheduler;->start"),
        "legacy Application startup patch should still start the RSS scheduler"
    );
    assert!(
        patch_body.contains("*'FoTokRssScheduler;->start'*"),
        "legacy startup cleanup should remove stale RSS scheduler calls before reinjection"
    );
    assert!(
        patch_body.contains("FoTokViewInspector;->registerApplication(Landroid/app/Application;)V"),
        "Application startup patch should register inspector with the Application instance"
    );
    assert!(
        !patch_body.contains("echo \"    invoke-static {p1}, Ldev/fotok/bridge/FoTokViewInspector;->register(Landroid/content/Context;)V\""),
        "Application startup patch must not pass attachBaseContext base Context to inspector"
    );
    assert!(
        patch_manifest_body.contains("--provider-authority")
            && !patch_apk_body.contains("patch_application_smali"),
        "full builds should use the manifest provider for startup instead of patching Application smali"
    );
}

#[test]
fn apkeep_cache_selection_only_uses_top_level_package_files() {
    let script = fs::read_to_string("scripts/build.sh").expect("read scripts/build.sh");
    let candidates_body = function_body(&script, "find_apkeep_candidates");
    let downloaded_candidates_body = function_body(&script, "find_downloaded_apkeep_candidates");
    let store_download_body = function_body(&script, "store_apkeep_download");

    assert!(
        candidates_body.contains("-maxdepth 1"),
        "the package cache scan must not recurse into temporary directories"
    );
    assert!(
        candidates_body.contains(r#"-name "${PACKAGE_NAME}*.xapk""#),
        "candidate scan should only consider XAPK files named for the package"
    );
    assert!(
        candidates_body.contains(r#"-name "${PACKAGE_NAME}*.apk""#),
        "candidate scan should only consider APK files named for the package"
    );
    assert!(
        downloaded_candidates_body.contains("-name '*.xapk'")
            && downloaded_candidates_body.contains("-name '*.apk'"),
        "isolated fresh-download scans should accept apkeep output names"
    );
    assert!(
        store_download_body.contains(r#"${PACKAGE_NAME}-apkeep.${extension}"#),
        "fresh downloads should be copied into the persistent cache under a package-matched name"
    );
}

#[test]
fn smali_tools_forward_jvm_options_to_dx_launchers() {
    use std::os::unix::fs::PermissionsExt;
    use std::process::Command;

    let script = fs::read_to_string("scripts/build.sh").expect("read scripts/build.sh");
    assert!(
        !script.contains(r#"JAVA_TOOL_OPTIONS="$SMALI_JAVA_OPTS" "$"#)
            && !script.contains(r#"JAVA_TOOL_OPTIONS="$BRIDGE_SMALI_JAVA_OPTS" "$"#),
        "external smali must be launched through run_smali_tool"
    );
    assert!(script.contains(r#""$FOTOK_PATCHER_BIN" assemble-smali "$source" -o "$output""#));
    assert!(script.contains(r#""$FOTOK_PATCHER_BIN" disassemble-dex "$dex_file""#));
    assert!(script.contains(r#"assemble_smali "$bridge_smali_dir" "$out_dex""#));

    let helpers = format!(
        "{}\n}}\n\n{}\n}}\n",
        function_body(&script, "smali_launcher_accepts_java_flags"),
        function_body(&script, "run_smali_tool")
    );
    let dir = std::env::temp_dir().join(format!("fotok-smali-launcher-{}", std::process::id()));
    fs::create_dir_all(&dir).expect("create launcher dir");
    let dx_launcher = dir.join("dx-smali");
    let plain_launcher = dir.join("plain-smali");
    fs::write(
        &dx_launcher,
        "#!/bin/sh\n# while expr \"x$1\" : 'x-J' >/dev/null; do\nprintf '%s\\n' \"$@\"\n",
    )
    .expect("write dx launcher");
    fs::write(&plain_launcher, "#!/bin/sh\nprintf '%s\\n' \"$@\"\n").expect("write plain launcher");
    for launcher in [&dx_launcher, &plain_launcher] {
        fs::set_permissions(launcher, fs::Permissions::from_mode(0o755)).expect("chmod launcher");
    }

    let run = |launcher: &std::path::Path| {
        let output = Command::new("bash")
            .arg("-c")
            .arg(format!(
                "set -euo pipefail\n{helpers}\nrun_smali_tool \"-Xmx4g -XX:-UsePerfData\" \"$1\" assemble in"
            ))
            .arg("fotok-test")
            .arg(launcher)
            .output()
            .expect("run bash");
        assert!(output.status.success(), "helper failed: {output:?}");
        String::from_utf8(output.stdout).expect("utf8 output")
    };

    assert_eq!(
        run(&dx_launcher),
        "-JXmx4g\n-JXX:-UsePerfData\nassemble\nin\n"
    );
    assert_eq!(run(&plain_launcher), "assemble\nin\n");
    fs::remove_dir_all(&dir).expect("remove launcher dir");
}
