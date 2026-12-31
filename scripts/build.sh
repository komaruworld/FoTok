#!/usr/bin/env bash

# Build the native library and package FoTok changes into an APK or XAPK.

set -euo pipefail
IFS=$'\n\t'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SO_SOURCE_DIR="$(dirname "$SCRIPT_DIR")"
FOTOK_APP_ICON_DIR="$SO_SOURCE_DIR/assets/app_icon"
DEFAULT_CLASS_PROFILE="$SO_SOURCE_DIR/compat/47.1.3.json"

normalize_positive_int() {
  local value="${1:-}"
  local fallback="${2:-1}"

  if [[ "$value" =~ ^[0-9]+$ && "$value" -gt 0 ]]; then
    printf '%s\n' "$value"
  else
    printf '%s\n' "$fallback"
  fi
}

normalize_jobs_or_unlimited() {
  local value="${1:-}"
  local fallback="${2:-1}"

  if [[ "$value" == "0" || "$value" == "unlimited" || "$value" == "none" ]]; then
    printf '0\n'
  else
    normalize_positive_int "$value" "$fallback"
  fi
}

normalize_jobs_or_cpu_count() {
  local value="${1:-}"
  local fallback="${2:-1}"

  if [[ "$value" == "0" || "$value" == "max" || "$value" == "all" ]]; then
    printf '%s\n' "$CPU_COUNT"
  else
    normalize_positive_int "$value" "$fallback"
  fi
}

APP_LABEL_OVERRIDE="${APP_LABEL_OVERRIDE:-}"
FOTOK_PATCH_MANIFEST="${FOTOK_PATCH_MANIFEST:-1}"
VERIFY_BUILD_OUTPUT="${VERIFY_BUILD_OUTPUT:-1}"
SO_NAME="${SO_NAME:-fotok}"
SO_FILE_OVERRIDE="${SO_FILE_OVERRIDE:-}"
SO_FILE_ARM32="${SO_FILE_ARM32:-}"
ABI="${ABI:-arm64-v8a}"
ARM64_ONLY="${ARM64_ONLY:-0}"
if [[ "$ARM64_ONLY" != "1" ]]; then
  ARM64_ONLY=0
fi
CPU_COUNT="$(normalize_positive_int "$(nproc 2>/dev/null || printf '1')" 1)"

APKEEP_CMD="${APKEEP_CMD:-apkeep -a %PACKAGE% -d apk-pure %OUTPUT%}"
APKEEP_LIST_CMD="${APKEEP_LIST_CMD:-apkeep -l -a %PACKAGE% -d apk-pure}"
APKEEP_CHECK_UPDATE="${APKEEP_CHECK_UPDATE:-1}"
APKEEP_FORCE_DOWNLOAD="${APKEEP_FORCE_DOWNLOAD:-0}"

INPUT_XAPK="${INPUT_XAPK:-}"
INPUT_XAPK_DIR="${INPUT_XAPK_DIR:-}"
INPUT_APK="${INPUT_APK:-}"
APKTOOL_PROJECT_DIR="${APKTOOL_PROJECT_DIR:-}"

ZIPALIGN_BIN="${ZIPALIGN_BIN:-zipalign}"
APKSIGNER_BIN="${APKSIGNER_BIN:-apksigner}"
UNZIP_BIN="${UNZIP_BIN:-unzip}"
ZIP_BIN="${ZIP_BIN:-zip}"
SMALI_BIN="${SMALI_BIN:-}"
# TikTok dynamic features whose DEX ships as lib/<abi>/libdex_<name>.so.
DYNAMIC_FEATURE_DEX_MODULES="${DYNAMIC_FEATURE_DEX_MODULES:-}"
DEFAULT_SMALI_JOBS=1
DEFAULT_DEX_JOBS=1
DEFAULT_XAPK_JOBS=1
SMALI_JAVA_OPTS="${SMALI_JAVA_OPTS:--Xmx1g}"
SMALI_JOBS="${SMALI_JOBS:-$DEFAULT_SMALI_JOBS}"
SMALI_JOBS="$(normalize_jobs_or_cpu_count "$SMALI_JOBS" "$DEFAULT_SMALI_JOBS")"
BRIDGE_SMALI_JAVA_OPTS="${BRIDGE_SMALI_JAVA_OPTS:--Xmx512m}"
BRIDGE_SMALI_JOBS="${BRIDGE_SMALI_JOBS:-1}"
BRIDGE_SMALI_JOBS="$(normalize_positive_int "$BRIDGE_SMALI_JOBS" 1)"
DEX_JOBS="${DEX_JOBS:-$DEFAULT_DEX_JOBS}"
DEX_JOBS="$(normalize_jobs_or_cpu_count "$DEX_JOBS" "$DEFAULT_DEX_JOBS")"
XAPK_JOBS="${XAPK_JOBS:-$DEFAULT_XAPK_JOBS}"
XAPK_JOBS="$(normalize_jobs_or_unlimited "$XAPK_JOBS" "$DEFAULT_XAPK_JOBS")"
AAPT2_BIN="${AAPT2_BIN:-aapt2}"
APKTOOL_BIN="${APKTOOL_BIN:-apktool}"
FAST_APP_PATCH=0
DEV_CACHE="${DEV_CACHE:-0}"
FOTOK_OBFUSCATE_FUNCTIONS="${FOTOK_OBFUSCATE_FUNCTIONS:-0}"
if [[ "$FOTOK_OBFUSCATE_FUNCTIONS" != "1" ]]; then
  FOTOK_OBFUSCATE_FUNCTIONS=0
fi
FOTOK_OBFUSCATION_SEED="${FOTOK_OBFUSCATION_SEED:-}"
FOTOK_OBFUSCATION_ARGS=()
CACHE_STATS_FILE=""
FOTOK_PATCHER_BIN="${FOTOK_PATCHER_BIN:-}"
PATCHER_TOOL_BUILT=0
BUILD_FINGERPRINT=""
PATCH_FINGERPRINT=""
SIGNING_FINGERPRINT=""
BUILD_LOW_PRIORITY="${BUILD_LOW_PRIORITY:-0}"
BUILD_NICE="${BUILD_NICE:-10}"
BUILD_IONICE_CLASS="${BUILD_IONICE_CLASS:-3}"
BUILD_IONICE_LEVEL="${BUILD_IONICE_LEVEL:-7}"

SIGN_KEYSTORE="${SIGN_KEYSTORE:-$HOME/.android/debug.keystore}"
SIGN_KEY_ALIAS="${SIGN_KEY_ALIAS:-androiddebugkey}"
SIGNER_NAME="${SIGNER_NAME:-FOTOK}"
SIGN_STOREPASS="${SIGN_STOREPASS:-android}"
SIGN_KEYPASS="${SIGN_KEYPASS:-android}"
SIGN_MIN_SDK="${SIGN_MIN_SDK:-21}"
SIGN_V1_ENABLED="${SIGN_V1_ENABLED:-0}"
if [[ "$SIGN_V1_ENABLED" != "1" ]]; then
  SIGN_V1_ENABLED=0
fi
KEEP_ORIGINAL_V1_SIGNATURE="${KEEP_ORIGINAL_V1_SIGNATURE:-0}"
if [[ "$KEEP_ORIGINAL_V1_SIGNATURE" != "1" ]]; then
  KEEP_ORIGINAL_V1_SIGNATURE=0
fi
SIGN_VERIFY_MIN_SDK="${SIGN_VERIFY_MIN_SDK:-}"
if [[ -z "$SIGN_VERIFY_MIN_SDK" ]]; then
  if [[ "$SIGN_V1_ENABLED" -eq 1 ]]; then
    SIGN_VERIFY_MIN_SDK="$SIGN_MIN_SDK"
  else
    SIGN_VERIFY_MIN_SDK=24
  fi
fi
SIGN_VERIFY_MIN_SDK="$(normalize_positive_int "$SIGN_VERIFY_MIN_SDK" 24)"
SKIP_SIGN="${SKIP_SIGN:-0}"

log() {
  printf '[%s] %s\n' "$(date '+%F %T')" "$*"
}

maybe_reexec_low_priority() {
  [[ "$BUILD_LOW_PRIORITY" == "1" ]] || return 0
  [[ -z "${FOTOK_BUILD_LOW_PRIORITY_ACTIVE:-}" ]] || return 0

  local -a scheduler_cmd=()
  if command -v ionice >/dev/null 2>&1; then
    scheduler_cmd+=(ionice -c "$BUILD_IONICE_CLASS")
    if [[ "$BUILD_IONICE_CLASS" != "3" ]]; then
      scheduler_cmd+=(-n "$BUILD_IONICE_LEVEL")
    fi
  fi
  if command -v nice >/dev/null 2>&1; then
    scheduler_cmd+=(nice -n "$BUILD_NICE")
  fi
  if (( ${#scheduler_cmd[@]} == 0 )); then
    return 0
  fi

  export FOTOK_BUILD_LOW_PRIORITY_ACTIVE=1
  exec "${scheduler_cmd[@]}" "$0" "$@"
}

ensure_fotok_patcher() {
  if (( PATCHER_TOOL_BUILT == 1 )); then
    return 0
  fi

  if [[ -z "$FOTOK_PATCHER_BIN" ]]; then
    require_cmd cargo
    FOTOK_PATCHER_BIN="$(cd "$SO_SOURCE_DIR" && cargo build --locked --release --bin fotok --message-format=json-render-diagnostics |
      jq -ers 'first(.[] | select(.reason == "compiler-artifact" and .target.name == "fotok" and .executable != null) | .executable)')"
  fi
  if [[ ! -x "$FOTOK_PATCHER_BIN" ]]; then
    echo "Could not build fotok patcher binary: $FOTOK_PATCHER_BIN" >&2
    return 1
  fi

  PATCHER_TOOL_BUILT=1
}

format_seconds() {
  local total_seconds=$1
  local m s h
  (( h = total_seconds / 3600 ))
  (( m = (total_seconds % 3600) / 60 ))
  (( s = total_seconds % 60 ))
  if (( h > 0 )); then
    printf '%dh %dm %ds' "$h" "$m" "$s"
  elif (( m > 0 )); then
    printf '%dm %ds' "$m" "$s"
  else
    printf '%ds' "$s"
  fi
}

show_progress() {
  local current=$1
  local total=$2
  local stage="$3"
  local started_ts=$4
  local width=28
  local elapsed=0 eta=0 pct=0 filled=0
  local bar=""

  if (( current > total && total > 0 )); then
    current=$total
  fi

  if (( total > 0 )); then
    pct=$(( current * 100 / total ))
    if (( pct > 100 )); then
      pct=100
    fi
    filled=$(( pct * width / 100 ))
    if (( filled > width )); then
      filled=$width
    fi
  else
    pct=0
    filled=0
  fi

  if (( started_ts > 0 )); then
    elapsed=$(( $(date +%s) - started_ts ))
  fi
  if (( current > 0 && total > 0 )); then
    eta=$(( elapsed * (total - current) / current ))
  else
    eta=0
  fi

  if (( width > 0 )); then
    local filled_bar
    local empty_bar
    filled_bar="$(printf '%*s' "$filled" '' | tr ' ' '#')"
    empty_bar="$(printf '%*s' "$((width - filled))" '' | tr ' ' '-')"
    bar="${filled_bar}${empty_bar}"
  fi
  printf '\r%-6s [%s] %3d%% (%d/%d) ETA %s' "$stage" "$bar" "$pct" "$current" "$total" "$(format_seconds "$eta")"
  return 0
}

require_cmd() {
  local cmd="$1"
  if ! command -v "$cmd" >/dev/null 2>&1; then
    echo "Error: required command '$cmd' not found" >&2
    return 1
  fi
}

# The dx-style smali launchers shipped by distributions put their own
# -Xmx512M on the java command line, which overrides JAVA_TOOL_OPTIONS. Such
# launchers accept -J<option> arguments, so forward the JVM options that way.
smali_launcher_accepts_java_flags() {
  local launcher
  launcher="$(command -v "$1" 2>/dev/null)" || return 1
  [[ -f "$launcher" ]] && grep -Iq "x-J" "$launcher" 2>/dev/null
}

run_smali_tool() {
  local java_opts="$1" tool="$2"
  shift 2
  local -a jvm_opts=() launcher_opts=()
  local opt
  read -r -a jvm_opts <<< "$java_opts"
  if smali_launcher_accepts_java_flags "$tool"; then
    for opt in "${jvm_opts[@]}"; do
      launcher_opts+=("-J${opt#-}")
    done
  fi
  JAVA_TOOL_OPTIONS="$java_opts" "$tool" "${launcher_opts[@]}" "$@"
}

usage() {
  cat <<'EOF_USAGE'
Usage:
  ./scripts/build.sh [options]

Options:
  --package NAME        Android package (default: com.zhiliaoapp.musically)
  --input-apk FILE      Input apk
  --input-xapk FILE     Input xapk (patches arm64 APKs/splits inside and repacks)
  --input-xapk-dir DIR  Directory containing unpacked XAPK files
  --apktool-dir DIR     Rebuild a decoded project; use --input-apk with the original for verification
  --so-name NAME        Native library name without lib prefix (default: fotok)
  --so-file FILE        Force use prebuilt .so file
  --app-label NAME      Override application label text (android:label)
  --fotok-manifest      Declare dev.fotok.bridge.FoTokSettingsActivity in AndroidManifest.xml (default)
  --no-fotok-manifest   Do not patch AndroidManifest.xml
  --out-apk FILE        Output apk path
  --out-xapk FILE       Output xapk path
  --arm64-only          Remove every non-arm64 native library from APK output
  --fast-app-patch      Patch targeted dexes for quick library/crash-log APKs
  --dev-cache           Reuse patched and signed APK entries from BUILD_CACHE_DIR
  --obfuscate-fotok-functions
                        Rename internal FoTok methods only; TikTok methods stay unchanged
  --keep-original-v1-signature
                        Preserve input APK V1 metadata while signing FoTok with V2/V3
  --no-sign             Skip apksigner/align step
  --help                Show this help

Environment:
  SO_FILE_OVERRIDE     Full path to built lib${SO_NAME}.so (alternative to building)
  SO_FILE_ARM32        Also package armeabi-v7a in a full standalone arm64 APK
  ABI                  Target ABI (default: arm64-v8a)
  ARM64_ONLY           Remove non-arm64 native libraries when 1 (default: 0)
  OUTPUT_DIR           Finished APK/XAPK directory (default: dist)
  WORKDIR              Intermediate build directory (default: build)
  TMP_ROOT             Temporary build files (default: $WORKDIR/tmp)
  APKEEP_OUTPUT_DIR    apkeep cache directory (default: $WORKDIR/cache/apkeep)
  APKEEP_CHECK_UPDATE  Check APKPure latest version before using cache (default: 1)
  APKEEP_FORCE_DOWNLOAD Ignore cached APK/XAPK and run apkeep download (default: 0)
  BUILD_CACHE_DIR      Dev APK entry cache (default: $WORKDIR/cache/xapk-build)
  FOTOK_CI_DEX_CACHE   Absolute directory for rebuilt host DEX cache
  FOTOK_PATCHER_BIN    Path to fotok CLI binary (default: target/release/fotok)
  SMALI_BIN            Optional external assembler (default: fotok assemble-smali)
  FOTOK_CLASS_PROFILE  TikTok class profile generated by scripts/migrate-classes.py
  FOTOK_OBFUSCATE_FUNCTIONS Enable internal FoTok method obfuscation when 1 (default: 0)
  FOTOK_OBFUSCATION_SEED Reuse an explicit method-name seed; random per build by default
  BUILD_LOW_PRIORITY   Run build through nice/ionice when 1 (default: 0)
  XAPK_JOBS            Parallel APK entries per XAPK (default: 1; 0/unlimited disables the limiter)
  DEX_JOBS             Parallel dex files per APK (default: 1; 0/max/all uses all CPUs)
  SMALI_JOBS           Worker threads for an optional external assembler (default: 1)
  SMALI_JAVA_OPTS      JVM heap for an optional external assembler (default: -Xmx1g)
  BRIDGE_SMALI_JOBS    Worker threads for standalone bridge dex assembly (default: 1)
  BRIDGE_SMALI_JAVA_OPTS JVM memory for standalone bridge dex assembly (default: -Xmx512m)
  FOTOK_OTA_PUBLIC_KEY DER update verification key encoded as base64
  FOTOK_OTA_BUILD_ORDER Nonnegative update ordering value (default: 0)
  SIGN_V1_ENABLED      Enable legacy V1/JAR signing when 1 (default: 0)
  KEEP_ORIGINAL_V1_SIGNATURE Preserve input APK V1 metadata when 1 (default: 0; Android 7+)
  SIGN_VERIFY_MIN_SDK  Minimum SDK used by apksigner verify (default: 24 when V1 is off, SIGN_MIN_SDK when V1 is on)
  VERIFY_BUILD_OUTPUT  Verify the packaged FoTok code against the original APK/XAPK (default: 1)
  APKTOOL_BIN, SIGN_KEYSTORE, SIGN_KEY_ALIAS, SIGN_STOREPASS, SIGN_KEYPASS
EOF_USAGE
}

ORIGINAL_ARGS=("$@")

while [[ $# -gt 0 ]]; do
  case "$1" in
    --package) PACKAGE_NAME="$2"; shift 2 ;;
    --input-apk) INPUT_APK="$2"; shift 2 ;;
    --input-xapk) INPUT_XAPK="$2"; shift 2 ;;
    --input-xapk-dir) INPUT_XAPK_DIR="$2"; shift 2 ;;
    --apktool-dir) APKTOOL_PROJECT_DIR="$2"; shift 2 ;;
    --so-name) SO_NAME="$2"; shift 2 ;;
    --so-file) SO_FILE_OVERRIDE="$2"; shift 2 ;;
    --app-label) APP_LABEL_OVERRIDE="$2"; shift 2 ;;
    --fotok-manifest) FOTOK_PATCH_MANIFEST=1; shift ;;
    --no-fotok-manifest) FOTOK_PATCH_MANIFEST=0; shift ;;
    --out-apk) OUT_APK="$2"; shift 2 ;;
    --out-xapk) OUT_XAPK="$2"; shift 2 ;;
    --arm64-only) ABI="arm64-v8a"; ARM64_ONLY=1; shift ;;
    --fast-app-patch) FAST_APP_PATCH=1; shift ;;
    --dev-cache) DEV_CACHE=1; shift ;;
    --obfuscate-fotok-functions) FOTOK_OBFUSCATE_FUNCTIONS=1; shift ;;
    --keep-original-v1-signature) KEEP_ORIGINAL_V1_SIGNATURE=1; shift ;;
    --no-sign) SKIP_SIGN=1; shift ;;
    --help|-h) usage; exit 0 ;;
    *) echo "Unknown option: $1"; usage; exit 1 ;;
  esac
done

if [[ "$KEEP_ORIGINAL_V1_SIGNATURE" -eq 1 && "$SIGN_V1_ENABLED" -eq 1 ]]; then
  echo "--keep-original-v1-signature cannot be combined with SIGN_V1_ENABLED=1" >&2
  exit 1
fi
if [[ "$KEEP_ORIGINAL_V1_SIGNATURE" -eq 1 && "$SKIP_SIGN" -eq 1 ]]; then
  echo "--keep-original-v1-signature cannot be combined with --no-sign" >&2
  exit 1
fi

if [[ "$FOTOK_OBFUSCATE_FUNCTIONS" -eq 1 ]]; then
  if [[ -z "$FOTOK_OBFUSCATION_SEED" ]]; then
    if [[ ! -r /dev/urandom ]] || ! command -v od >/dev/null 2>&1; then
      echo "Could not generate FoTok obfuscation seed; set FOTOK_OBFUSCATION_SEED" >&2
      exit 1
    fi
    FOTOK_OBFUSCATION_SEED="$(od -An -N32 -tx1 /dev/urandom | tr -d ' \n')"
  fi
  FOTOK_OBFUSCATION_ARGS=(
    --obfuscate-fotok-functions
    --fotok-obfuscation-seed "$FOTOK_OBFUSCATION_SEED"
  )
else
  FOTOK_OBFUSCATION_SEED=""
fi

source "$SCRIPT_DIR/build-paths.sh"

find_apkeep_candidates() {
  [[ -d "$APKEEP_OUTPUT_DIR" ]] || return 0

  find "$APKEEP_OUTPUT_DIR" -maxdepth 1 -type f \
    \( -name "${PACKAGE_NAME}*.xapk" -o -name "${PACKAGE_NAME}*.apk" \) \
    -printf '%T@\t%p\0' | \
    sort -z -nr | \
    while IFS=$'\t' read -r -d '' _ path; do
      printf '%s\0' "$path"
    done
}

find_downloaded_apkeep_candidates() {
  local download_dir="$1"

  [[ -d "$download_dir" ]] || return 0

  find "$download_dir" -type f \( -name '*.xapk' -o -name '*.apk' \) \
    -printf '%T@\t%p\0' | \
    sort -z -nr | \
    while IFS=$'\t' read -r -d '' _ path; do
      printf '%s\0' "$path"
    done
}

select_apkeep_candidate() {
  local -a candidates=()
  local candidate

  mapfile -d '' -t candidates < <(find_apkeep_candidates)
  if [[ ${#candidates[@]} -eq 0 ]]; then
    return 1
  fi

  for candidate in "${candidates[@]}"; do
    if [[ "$candidate" == *.xapk ]]; then
      printf '%s\n' "$candidate"
      return 0
    fi
  done

  printf '%s\n' "${candidates[0]}"
}

select_downloaded_apkeep_candidate() {
  local download_dir="$1"
  local -a candidates=()
  local candidate

  mapfile -d '' -t candidates < <(find_downloaded_apkeep_candidates "$download_dir")
  if [[ ${#candidates[@]} -eq 0 ]]; then
    return 1
  fi

  for candidate in "${candidates[@]}"; do
    if [[ "$candidate" == *.xapk ]]; then
      printf '%s\n' "$candidate"
      return 0
    fi
  done

  printf '%s\n' "${candidates[0]}"
}

store_apkeep_download() {
  local candidate="$1"
  local extension target

  extension="${candidate##*.}"
  target="${APKEEP_OUTPUT_DIR}/${PACKAGE_NAME}-apkeep.${extension}"
  cp "$candidate" "$target"
  printf '%s\n' "$target"
}

set_input_from_apkeep_candidate() {
  local candidate="$1"

  INPUT_XAPK=""
  INPUT_APK=""
  if [[ "$candidate" == *.xapk ]]; then
    INPUT_XAPK="$candidate"
  else
    INPUT_APK="$candidate"
  fi
}

extract_apk_version_name() {
  local apk="$1"

  require_cmd "$AAPT2_BIN"
  "$AAPT2_BIN" dump badging "$apk" | \
    sed -n "s/.*versionName='\([^']*\)'.*/\1/p" | \
    head -n 1
}

local_cached_version() {
  local candidate="$1"
  local base_apk status tmp_dir version

  case "$candidate" in
    *.apk)
      extract_apk_version_name "$candidate"
      return
      ;;
    *.xapk)
      require_cmd "$UNZIP_BIN"
      tmp_dir="$(mktemp -d -p "$TMP_ROOT" apkeep-version-XXXXXX)"
      base_apk="${tmp_dir}/${PACKAGE_NAME}.apk"
      if ! "$UNZIP_BIN" -p "$candidate" "${PACKAGE_NAME}.apk" > "$base_apk"; then
        rm -rf "$tmp_dir"
        return 1
      fi
      version="$(extract_apk_version_name "$base_apk")"
      status=$?
      rm -rf "$tmp_dir"
      printf '%s\n' "$version"
      return "$status"
      ;;
  esac

  return 1
}

# The template is shell code. Pass each marker as an argument so checkout
# names containing spaces or shell characters stay literal.
run_apkeep_command() {
  local template="$1" output_dir="$2"
  local marker
  for marker in %PACKAGE% %OUTPUT%; do
    template="${template//\"$marker\"/$marker}"
    template="${template//\'$marker\'/$marker}"
  done
  template="${template//%PACKAGE%/'"$PACKAGE_NAME"'}"
  template="${template//%OUTPUT%/'"$output_dir"'}"
  eval "$template"
}

latest_apkeep_version() {
  [[ "$APKEEP_CHECK_UPDATE" -eq 1 ]] || return 1
  [[ -n "$APKEEP_LIST_CMD" ]] || return 1

  local latest output
  log "Checking APKPure latest version for $PACKAGE_NAME" >&2
  if ! output="$(run_apkeep_command "$APKEEP_LIST_CMD" "$APKEEP_OUTPUT_DIR" 2>/dev/null)"; then
    return 1
  fi

  latest="$(printf '%s\n' "$output" | \
    tr ',' '\n' | \
    sed -n 's/^[[:space:]|]*\([0-9][0-9A-Za-z._-]*\).*/\1/p' | \
    sort -V | \
    tail -n 1)"
  [[ -n "$latest" ]] || return 1

  printf '%s\n' "$latest"
}

fetch_with_apkeep() {
  mkdir -p "$APKEEP_OUTPUT_DIR"

  local cached_candidate cached_version download_dir downloaded_candidate latest_version
  cached_candidate="$(select_apkeep_candidate || true)"
  if [[ -n "$cached_candidate" && "$APKEEP_FORCE_DOWNLOAD" -ne 1 ]]; then
    if [[ "$APKEEP_CHECK_UPDATE" -ne 1 ]]; then
      log "Using cached APKPure file without update check: $cached_candidate"
      set_input_from_apkeep_candidate "$cached_candidate"
      return 0
    fi

    if latest_version="$(latest_apkeep_version)"; then
      cached_version="$(local_cached_version "$cached_candidate" 2>/dev/null || true)"
      if [[ -n "$cached_version" && "$cached_version" == "$latest_version" ]]; then
        log "Cached APKPure version is current ($cached_version): $cached_candidate"
        set_input_from_apkeep_candidate "$cached_candidate"
        return 0
      fi
      log "Cached APKPure version '${cached_version:-unknown}' differs from latest '$latest_version'; downloading"
    else
      log "Could not check APKPure latest version; using cached file: $cached_candidate"
      set_input_from_apkeep_candidate "$cached_candidate"
      return 0
    fi
  fi

  [[ -n "$APKEEP_CMD" ]] || return 1

  download_dir="$(mktemp -d -p "$TMP_ROOT" apkeep-download-XXXXXX)"
  log "Downloading $PACKAGE_NAME to $download_dir"
  if ! run_apkeep_command "$APKEEP_CMD" "$download_dir"; then
    rm -rf "$download_dir"
    return 1
  fi

  downloaded_candidate="$(select_downloaded_apkeep_candidate "$download_dir" || true)"
  if [[ -z "$downloaded_candidate" ]]; then
    rm -rf "$download_dir"
    echo "No APK/XAPK files downloaded by apkeep" >&2
    return 1
  fi

  cached_candidate="$(store_apkeep_download "$downloaded_candidate")"
  rm -rf "$download_dir"
  set_input_from_apkeep_candidate "$cached_candidate"
}

build_so() {
  if [[ -n "$SO_FILE_OVERRIDE" ]]; then
    if [[ ! -f "$SO_FILE_OVERRIDE" ]]; then
      echo "SO_FILE_OVERRIDE not found: $SO_FILE_OVERRIDE" >&2
      return 1
    fi
    SO_FILE="$SO_FILE_OVERRIDE"
    log "Using prebuilt library: $SO_FILE"
    return 0
  fi

  log "Building native library via Cargo (build-android.sh)"
  "$SCRIPT_DIR/build-android.sh" "$ABI"

  SO_FILE="$SO_SOURCE_DIR/dist/android/$ABI/lib${SO_NAME}.so"
  if [[ ! -f "$SO_FILE" ]]; then
    echo "Could not find built lib${SO_NAME}.so at $SO_FILE" >&2
    return 1
  fi
  log "Built: $SO_FILE"
}

validate_secondary_library() {
  [[ -z "$SO_FILE_ARM32" ]] && return 0
  if [[ -z "$INPUT_APK" || -n "$APKTOOL_PROJECT_DIR" || "$ABI" != arm64-v8a ||
        "$ARM64_ONLY" == 1 || "$FAST_APP_PATCH" == 1 ]]; then
    echo "SO_FILE_ARM32 requires a full --input-apk build with arm64-v8a" >&2
    return 1
  fi
  if [[ ! -f "$SO_FILE_ARM32" ]]; then
    echo "SO_FILE_ARM32 not found: $SO_FILE_ARM32" >&2
    return 1
  fi
}

hash_file() {
  local path="$1"
  sha256sum "$path" | awk '{print $1}'
}

compute_build_fingerprint() {
  {
    printf 'build-script\n'
    sha256sum "$SCRIPT_DIR/build.sh"
  } | sha256sum | awk '{print $1}'
}

compute_patch_fingerprint() {
  local obfuscation_seed_hash="disabled"
  if [[ "$FOTOK_OBFUSCATE_FUNCTIONS" -eq 1 ]]; then
    obfuscation_seed_hash="$(printf '%s' "$FOTOK_OBFUSCATION_SEED" | sha256sum | awk '{print $1}')"
  fi

  {
    printf 'patch-inputs\n'
    git -C "$SO_SOURCE_DIR" rev-parse --short HEAD
    git -C "$SO_SOURCE_DIR" describe --exact-match --tags HEAD 2>/dev/null || true
    printf 'git-label=%s\n' "${FOTOK_GIT_LABEL:-}"
    printf 'dynamic-features=%s\n' "$DYNAMIC_FEATURE_DEX_MODULES"
    printf 'fotok-obfuscate-functions=%s\n' "$FOTOK_OBFUSCATE_FUNCTIONS"
    printf 'fotok-obfuscation-seed=%s\n' "$obfuscation_seed_hash"
    sha256sum "$SCRIPT_DIR/build.sh"
    sha256sum "${FOTOK_CLASS_PROFILE:-$DEFAULT_CLASS_PROFILE}"
    find "$SO_SOURCE_DIR/compat" -type f -print0 | sort -z | xargs -0 -r sha256sum
    [[ -f "$SO_SOURCE_DIR/Cargo.toml" ]] && sha256sum "$SO_SOURCE_DIR/Cargo.toml"
    [[ -f "$SO_SOURCE_DIR/Cargo.lock" ]] && sha256sum "$SO_SOURCE_DIR/Cargo.lock"
    if [[ -d "$SO_SOURCE_DIR/src" ]]; then
      find "$SO_SOURCE_DIR/src" -type f -print0 | sort -z | xargs -0 -r sha256sum
    fi
    if [[ -d "$SO_SOURCE_DIR/android/smali" ]]; then
      find "$SO_SOURCE_DIR/android/smali" -type f -print0 | sort -z | xargs -0 -r sha256sum
    fi
    if [[ -d "$SO_SOURCE_DIR/locales" ]]; then
      find "$SO_SOURCE_DIR/locales" -type f -print0 | sort -z | xargs -0 -r sha256sum
    fi
    if [[ -d "$FOTOK_APP_ICON_DIR" ]]; then
      find "$FOTOK_APP_ICON_DIR" -type f -print0 | sort -z | xargs -0 -r sha256sum
    fi
    if [[ -d "$SO_SOURCE_DIR/android/overlays/smali" ]]; then
      find "$SO_SOURCE_DIR/android/overlays/smali" -type f -print0 | sort -z | xargs -0 -r sha256sum
    fi
  } | sha256sum | awk '{print $1}'
}

compute_signing_fingerprint() {
  local key_hash="missing"

  if [[ "$SKIP_SIGN" -eq 0 ]]; then
    ensure_signing_keystore
  fi
  if [[ -f "$SIGN_KEYSTORE" ]]; then
    key_hash="$(hash_file "$SIGN_KEYSTORE")"
  fi

  {
    printf 'abi=%s\n' "$ABI"
    printf 'arm64-only=%s\n' "$ARM64_ONLY"
    printf 'package=%s\n' "$PACKAGE_NAME"
    printf 'so-name=%s\n' "$SO_NAME"
    printf 'skip-sign=%s\n' "$SKIP_SIGN"
    printf 'sign-v1=%s\n' "$SIGN_V1_ENABLED"
    printf 'keep-original-v1-signature=%s\n' "$KEEP_ORIGINAL_V1_SIGNATURE"
    printf 'sign-key-alias=%s\n' "$SIGN_KEY_ALIAS"
    printf 'sign-min-sdk=%s\n' "$SIGN_MIN_SDK"
    printf 'sign-key-hash=%s\n' "$key_hash"
    printf 'fotok-manifest=%s\n' "$FOTOK_PATCH_MANIFEST"
    printf 'app-label=%s\n' "$APP_LABEL_OVERRIDE"
    printf 'fast-app-patch=%s\n' "$FAST_APP_PATCH"
  } | sha256sum | awk '{print $1}'
}

ensure_cache_fingerprints() {
  [[ "$DEV_CACHE" -eq 1 ]] || return 0
  [[ -n "$BUILD_FINGERPRINT" && -n "$PATCH_FINGERPRINT" && -n "$SIGNING_FINGERPRINT" ]] && return 0

  require_cmd sha256sum
  BUILD_FINGERPRINT="$(compute_build_fingerprint)"
  PATCH_FINGERPRINT="$(compute_patch_fingerprint)"
  SIGNING_FINGERPRINT="$(compute_signing_fingerprint)"
}

cache_key_for_apk() {
  local apk="$1"
  local action="$2"
  local apk_hash so_hash="none"

  ensure_cache_fingerprints
  apk_hash="$(hash_file "$apk")"
  if [[ "$action" == "code-full" || "$action" == "code-fast" || "$action" == "lib-only" ]]; then
    so_hash="$(hash_file "$SO_FILE")"
  fi

  {
    printf 'kind=apk\n'
    printf 'action=%s\n' "$action"
    printf 'name=%s\n' "$(basename "$apk")"
    printf 'apk=%s\n' "$apk_hash"
    printf 'so=%s\n' "$so_hash"
    printf 'build=%s\n' "$BUILD_FINGERPRINT"
    if [[ "$action" == "code-full" || "$action" == "code-fast" || "$action" == "lib-only" ]]; then
      printf 'patch=%s\n' "$PATCH_FINGERPRINT"
    fi
    if [[ "$action" == "code-full" || "$action" == "code-fast" ]]; then
      printf 'ota-public-key=%s\n' "${FOTOK_OTA_PUBLIC_KEY:-}"
      printf 'ota-build-order=%s\n' "${FOTOK_OTA_BUILD_ORDER:-0}"
      sha256sum "$SCRIPT_DIR/build-ota-dex.sh"
      sha256sum "$SO_SOURCE_DIR/android/java/dev/fotok/bridge/FoTokLanguage.java"
      find "$SO_SOURCE_DIR/android/java/dev/fotok/bridge" -maxdepth 1 -type f \
        \( -name 'FoTokUpdates*.java' -o -name 'FoTokOta*.java' \) \
        -print0 | sort -z | xargs -0 -r sha256sum
    fi
    printf 'signing=%s\n' "$SIGNING_FINGERPRINT"
  } | sha256sum | awk '{print $1}'
}

cache_key_for_manifest_apk() {
  local apk="$1"
  local apk_hash

  ensure_cache_fingerprints
  apk_hash="$(hash_file "$apk")"
  {
    printf 'kind=manifest-apk\n'
    printf 'name=%s\n' "$(basename "$apk")"
    printf 'apk=%s\n' "$apk_hash"
    printf 'build=%s\n' "$BUILD_FINGERPRINT"
    printf 'signing=%s\n' "$SIGNING_FINGERPRINT"
  } | sha256sum | awk '{print $1}'
}

cache_key_for_dex_plan() {
  local apk="$1"
  local apk_hash

  ensure_cache_fingerprints
  apk_hash="$(hash_file "$apk")"
  {
    printf 'kind=dex-plan\n'
    printf 'name=%s\n' "$(basename "$apk")"
    printf 'apk=%s\n' "$apk_hash"
    printf 'patch=%s\n' "$PATCH_FINGERPRINT"
  } | sha256sum | awk '{print $1}'
}

cache_path_for_dex_plan_key() {
  local key="$1"
  printf '%s/dex-plans/%s.json\n' "$BUILD_CACHE_DIR" "$key"
}

ensure_dex_plan() {
  local apk="$1"
  local out_plan="$2"
  local key cached_plan

  if [[ "$DEV_CACHE" -eq 1 ]]; then
    key="$(cache_key_for_dex_plan "$apk")"
    cached_plan="$(cache_path_for_dex_plan_key "$key")"
    if [[ -f "$cached_plan" ]]; then
      log "Dex plan cache hit: $(basename "$apk")"
      cp "$cached_plan" "$out_plan"
      return 0
    fi

    log "Dex plan cache miss: $(basename "$apk")"
    mkdir -p "$(dirname "$cached_plan")"
    "$FOTOK_PATCHER_BIN" plan-apk-dex --apk "$apk" --out "$cached_plan" >/dev/null
    cp "$cached_plan" "$out_plan"
    return 0
  fi

  "$FOTOK_PATCHER_BIN" plan-apk-dex --apk "$apk" --out "$out_plan" >/dev/null
}

cache_path_for_key() {
  local key="$1"
  printf '%s/apks/%s.apk\n' "$BUILD_CACHE_DIR" "$key"
}

base_manifest_in_code_marker() {
  printf '%s/base-manifest-patched-in-code\n' "$TMP_ROOT"
}

can_patch_base_manifest_in_code() {
  local apk="$1"

  [[ "$(basename "$apk")" == "${PACKAGE_NAME}.apk" \
    && "$FOTOK_PATCH_MANIFEST" -eq 1 \
    && -z "$APP_LABEL_OVERRIDE" ]]
}

mark_base_manifest_patched_in_code() {
  : > "$(base_manifest_in_code_marker)"
}

base_manifest_was_patched_in_code() {
  [[ -f "$(base_manifest_in_code_marker)" ]]
}

record_cache_stat() {
  local status="$1"
  [[ -n "$CACHE_STATS_FILE" ]] || return 0
  printf '%s\n' "$status" >> "$CACHE_STATS_FILE"
}

restore_cached_apk() {
  local key="$1"
  local out_apk="$2"
  local label="$3"
  local cached_apk

  [[ "$DEV_CACHE" -eq 1 ]] || return 1
  cached_apk="$(cache_path_for_key "$key")"
  if [[ -f "$cached_apk" ]]; then
    log "Cache hit [$label]: $(basename "$out_apk")"
    cp "$cached_apk" "$out_apk"
    record_cache_stat "hit"
    return 0
  fi

  log "Cache miss [$label]: $(basename "$out_apk")"
  record_cache_stat "miss"
  return 1
}

store_cached_apk() {
  local key="$1"
  local apk="$2"
  local cached_apk tmp_apk

  [[ "$DEV_CACHE" -eq 1 ]] || return 0
  cached_apk="$(cache_path_for_key "$key")"
  mkdir -p "$(dirname "$cached_apk")"
  tmp_apk="${cached_apk}.$$"
  cp "$apk" "$tmp_apk"
  mv "$tmp_apk" "$cached_apk"
}

cache_key_for_smali_dex() {
  local dex="$1"
  local dex_hash

  ensure_cache_fingerprints
  dex_hash="$(hash_file "$dex")"

  {
    printf 'kind=smali-dex\n'
    printf 'dex=%s\n' "$dex_hash"
    printf 'build=%s\n' "$BUILD_FINGERPRINT"
    printf 'decoder=%s\n' "$(hash_file "$FOTOK_PATCHER_BIN")"
    printf 'debug-info=false\n'
  } | sha256sum | awk '{print $1}'
}

cache_path_for_smali_key() {
  local key="$1"
  printf '%s/smali/%s\n' "$BUILD_CACHE_DIR" "$key"
}

restore_cached_smali() {
  local key="$1"
  local out_smali="$2"
  local dex_name="$3"
  local cached_smali

  [[ "$DEV_CACHE" -eq 1 ]] || return 1
  cached_smali="$(cache_path_for_smali_key "$key")"
  if [[ -d "$cached_smali" ]]; then
    log "Smali cache hit: $dex_name"
    mkdir -p "$out_smali"
    cp -a "$cached_smali"/. "$out_smali"/
    return 0
  fi

  log "Smali cache miss: $dex_name"
  return 1
}

store_cached_smali() {
  local key="$1"
  local out_smali="$2"
  local cached_smali tmp_smali

  [[ "$DEV_CACHE" -eq 1 ]] || return 0
  [[ -d "$out_smali" ]] || return 0

  cached_smali="$(cache_path_for_smali_key "$key")"
  [[ -d "$cached_smali" ]] && return 0

  tmp_smali="${cached_smali}.$$"
  mkdir -p "$(dirname "$cached_smali")"
  rm -rf "$tmp_smali"
  cp -a "$out_smali" "$tmp_smali"
  if ! mv "$tmp_smali" "$cached_smali" 2>/dev/null; then
    rm -rf "$tmp_smali"
  fi
}

assemble_smali() {
  local source="$1" output="$2" java_opts="$3" jobs="$4"
  if [[ -n "$SMALI_BIN" ]]; then
    run_smali_tool "$java_opts" "$SMALI_BIN" assemble -j "$jobs" "$source" -o "$output"
  else
    "$FOTOK_PATCHER_BIN" assemble-smali "$source" -o "$output"
  fi
}

ci_dex_fingerprint() {
  local assembler=""
  if [[ -n "$SMALI_BIN" ]]; then
    assembler="$(command -v -- "$SMALI_BIN")" || return 1
  fi
  {
    printf 'host-dex-v1\n'
    hash_file "$SCRIPT_DIR/build.sh"
    hash_file "${FOTOK_CLASS_PROFILE:-$DEFAULT_CLASS_PROFILE}"
    hash_file "$FOTOK_PATCHER_BIN"
    printf '%s\n' "$assembler" "$SMALI_JOBS" "$SMALI_JAVA_OPTS"
    if [[ -n "$assembler" ]]; then
      hash_file "$assembler"
      java -version 2>&1
    fi
  } | sha256sum | awk '{print $1}'
}

assemble_host_dex() {
  local source="$1" output="$2" fingerprint="$3"
  local key="" cached="" staging=""
  if [[ -n "$fingerprint" ]]; then
    key="$(
      cd -- "$source" || exit 1
      { printf '%s\n' "$fingerprint"; find . -type f -name '*.smali' -print0 |
        LC_ALL=C sort -z | xargs -0 -r sha256sum; } | sha256sum | awk '{print $1}'
    )" || return 1
    cached="$FOTOK_CI_DEX_CACHE/$key"
    if [[ -f "$cached/host.dex" && -f "$cached/sha256" ]] &&
      [[ "$(hash_file "$cached/host.dex")" == "$(head -n 1 "$cached/sha256")" ]] &&
      cp -- "$cached/host.dex" "$output"; then
      log "CI DEX assembly cache hit: $(basename "$output")"
      return 0
    fi
  fi

  log "Assembling $(basename "${output%.tmp}")..."
  if [[ -z "$SMALI_BIN" ]]; then
    "$FOTOK_PATCHER_BIN" assemble-smali "$source" -o "$output" --overflow-dir "$output.parts" || return
  else
    assemble_smali "$source" "$output" "$SMALI_JAVA_OPTS" "$SMALI_JOBS" || return
  fi
  if [[ -z "$cached" || -e "$cached" || -d "$output.parts" ]]; then
    return 0
  fi
  if staging="$(mktemp -d "$FOTOK_CI_DEX_CACHE/.host-dex.XXXXXXXX")"; then
    if cp -- "$output" "$staging/host.dex" &&
      hash_file "$staging/host.dex" > "$staging/sha256"; then
      mv -T -- "$staging" "$cached" 2>/dev/null || true
    fi
    [[ ! -d "$staging" ]] || rm -rf -- "$staging"
  fi
}

disassemble_dex_to_smali() {
  local dex_file="$1"
  local out_smali="$2"
  local dex_name key

  dex_name="$(basename "$dex_file")"
  if [[ "$DEV_CACHE" -eq 1 ]]; then
    key="$(cache_key_for_smali_dex "$dex_file")"
    if restore_cached_smali "$key" "$out_smali" "$dex_name"; then
      return 0
    fi
  fi

  "$FOTOK_PATCHER_BIN" disassemble-dex "$dex_file" -o "$out_smali"
  if [[ "$DEV_CACHE" -eq 1 ]]; then
    store_cached_smali "$key" "$out_smali"
  fi
}

# Patches the DEX that a dynamic feature ships inside a zip named like a native
# library. Returns 0 when the patched container was written to $3, 1 when the
# module is absent or needs no hooks, and 2 on failure.
patch_dynamic_feature_dex() {
  local in_apk="$1"
  local entry="$2"
  local out_container
  local work_dir changed dex index root listing
  local -a changed_entries=()

  out_container="$(realpath -m "$3")" || return 2

  "$UNZIP_BIN" -l "$in_apk" "$entry" >/dev/null 2>&1 || {
    [[ $? -eq 11 ]] && return 1
    return 2
  }
  work_dir="$(mktemp -d -p "$TMP_ROOT" dynamic-feature-XXXXX)" || return 2
  mkdir -p "$work_dir/tree" "$work_dir/out" || return 2
  "$UNZIP_BIN" -p "$in_apk" "$entry" > "$work_dir/container.zip" || return 2
  listing="$("$UNZIP_BIN" -Z1 "$work_dir/container.zip")" || return 2
  while IFS= read -r dex; do
    [[ "$dex" =~ ^classes([0-9]+)?\.dex$ ]] || continue
    index="$(dex_entry_index "$dex")" || return 2
    root="smali"
    if (( index > 1 )); then root="smali_classes$index"; fi
    "$UNZIP_BIN" -p "$work_dir/container.zip" "$dex" > "$work_dir/$dex" || return 2
    "$FOTOK_PATCHER_BIN" disassemble-dex "$work_dir/$dex" -o "$work_dir/tree/$root" || return 2
  done <<< "$listing"
  [[ -d "$work_dir/tree/smali" ]] || return 2
  "$FOTOK_PATCHER_BIN" patch \
    --dir "$work_dir/tree" \
    --dynamic-feature \
    --summary-file "$work_dir/summary.tsv" >/dev/null || return 2
  while IFS=$'\t' read -r root changed; do
    [[ "$changed" =~ ^[0-9]+$ ]] || return 2
    (( changed > 0 )) || continue
    dex="classes.dex"
    if [[ "$root" != "smali" ]]; then dex="classes${root#smali_classes}.dex"; fi
    log "Assembling $entry/$dex ($changed patched classes)"
    assemble_smali "$work_dir/tree/$root" "$work_dir/out/$dex" "$SMALI_JAVA_OPTS" "$SMALI_JOBS" || return 2
    changed_entries+=("$dex")
  done < "$work_dir/summary.tsv" || return 2
  if (( ${#changed_entries[@]} == 0 )); then
    rm -rf "$work_dir"
    return 1
  fi

  # Update the stored DEX while preserving any other entries in the container.
  mv "$work_dir/container.zip" "$out_container" || return 2
  (cd "$work_dir/out" && "$ZIP_BIN" -q -0 "$out_container" "${changed_entries[@]}") || return 2
  rm -rf "$work_dir"
  return 0
}

patch_dynamic_features() {
  local apk="$1" output_dir="$2"
  local -a unpacked_entries=()
  local -n entries="${3:-unpacked_entries}"
  local module entry container status listing
  local -a candidates=() modules=()
  if [[ -n "$DYNAMIC_FEATURE_DEX_MODULES" ]]; then
    IFS=$' \t' read -r -a modules <<< "${DYNAMIC_FEATURE_DEX_MODULES//$'\n'/ }"
    for module in "${modules[@]}"; do candidates+=("lib/$ABI/libdex_${module}.so"); done
  else
    listing="$("$UNZIP_BIN" -Z1 "$apk")"
    while IFS= read -r entry; do
      [[ "$entry" == "lib/$ABI/libdex_"*.so ]] && candidates+=("$entry")
    done <<< "$listing"
  fi
  for entry in "${candidates[@]}"; do
    container="$output_dir/${entry##*/}"
    if patch_dynamic_feature_dex "$apk" "$entry" "$container"; then
      entries+=(--entry "${entry}=${container}")
    else
      status=$?
      if (( status != 1 )); then
        echo "Error: Patching dynamic feature $entry failed" >&2
        return "$status"
      fi
    fi
  done
}

cache_key_for_patched_dex() {
  local dex="$1"
  local dex_entry="$2"
  local app_class="$3"
  local dex_hash smali_path

  ensure_cache_fingerprints
  dex_hash="$(hash_file "$dex")"
  smali_path="${SMALI_BIN:-$FOTOK_PATCHER_BIN}"

  {
    printf 'kind=patched-dex\n'
    printf 'dex=%s\n' "$dex_hash"
    printf 'entry=%s\n' "$dex_entry"
    printf 'app-class=%s\n' "$app_class"
    printf 'so-name=%s\n' "$SO_NAME"
    printf 'build=%s\n' "$BUILD_FINGERPRINT"
    printf 'patch=%s\n' "$PATCH_FINGERPRINT"
    printf 'smali=%s\n' "$smali_path"
  } | sha256sum | awk '{print $1}'
}

cache_key_for_bridge_dex() {
  local smali_path

  ensure_cache_fingerprints
  smali_path="${SMALI_BIN:-$FOTOK_PATCHER_BIN}"

  {
    printf 'kind=bridge-dex\n'
    printf 'patch=%s\n' "$PATCH_FINGERPRINT"
    printf 'smali=%s\n' "$smali_path"
    printf 'so-name=%s\n' "$SO_NAME"
    printf 'git-label=%s\n' "${FOTOK_GIT_LABEL:-}"
  } | sha256sum | awk '{print $1}'
}

cache_path_for_patched_dex_key() {
  local key="$1"
  printf '%s/dex/%s.dex\n' "$BUILD_CACHE_DIR" "$key"
}

cache_path_for_bridge_dex_key() {
  local key="$1"
  printf '%s/bridge-dex/%s.dex\n' "$BUILD_CACHE_DIR" "$key"
}

restore_cached_patched_dex() {
  local key="$1"
  local rebuilt="$2"
  local dex_name="$3"
  local cached_dex

  [[ "$DEV_CACHE" -eq 1 ]] || return 1
  cached_dex="$(cache_path_for_patched_dex_key "$key")"
  if [[ -f "$cached_dex" ]]; then
    log "Patched dex cache hit: $dex_name"
    cp "$cached_dex" "$rebuilt"
    return 0
  fi

  log "Patched dex cache miss: $dex_name"
  return 1
}

store_cached_patched_dex() {
  local key="$1"
  local rebuilt="$2"
  local cached_dex tmp_dex

  [[ "$DEV_CACHE" -eq 1 ]] || return 0
  [[ -f "$rebuilt" ]] || return 0

  cached_dex="$(cache_path_for_patched_dex_key "$key")"
  [[ -f "$cached_dex" ]] && return 0

  tmp_dex="${cached_dex}.$$"
  mkdir -p "$(dirname "$cached_dex")"
  cp "$rebuilt" "$tmp_dex"
  if ! mv "$tmp_dex" "$cached_dex" 2>/dev/null; then
    rm -f "$tmp_dex"
  fi
}

build_bridge_dex() {
  local out_dex="$1"
  local bridge_smali_dir

  bridge_smali_dir="$(mktemp -d -p "$TMP_ROOT" bridge-smali-XXXXX)"
  if ! SO_NAME="$SO_NAME" "$FOTOK_PATCHER_BIN" write-bridge-smali \
      --dir "$bridge_smali_dir" \
      "${FOTOK_OBFUSCATION_ARGS[@]}"; then
    rm -rf "$bridge_smali_dir"
    return 1
  fi
  if ! assemble_smali "$bridge_smali_dir" "$out_dex" "$BRIDGE_SMALI_JAVA_OPTS" "$BRIDGE_SMALI_JOBS"; then
    rm -rf "$bridge_smali_dir"
    return 1
  fi
  rm -rf "$bridge_smali_dir"
}

build_bridge_dex_cached() {
  local out_dex="$1"
  local bridge_key cached_dex tmp_dex

  if [[ "$DEV_CACHE" -eq 1 ]]; then
    bridge_key="$(cache_key_for_bridge_dex)"
    cached_dex="$(cache_path_for_bridge_dex_key "$bridge_key")"
    if [[ -f "$cached_dex" ]]; then
      log "Bridge dex cache hit"
      cp "$cached_dex" "$out_dex"
      return 0
    fi

    log "Bridge dex cache miss"
    mkdir -p "$(dirname "$cached_dex")"
    tmp_dex="$(mktemp -p "$(dirname "$cached_dex")" "$(basename "$cached_dex").XXXXXX")"
    if ! build_bridge_dex "$tmp_dex"; then
      rm -f "$tmp_dex"
      return 1
    fi
    mv "$tmp_dex" "$cached_dex"
    cp "$cached_dex" "$out_dex"
    return 0
  fi

  build_bridge_dex "$out_dex"
}

next_classes_dex_entry() {
  local max_index=0
  local entry stem index

  for entry in "$@"; do
    stem="${entry%.dex}"
    if [[ "$stem" == "classes" ]]; then
      index=1
    elif [[ "$stem" =~ ^classes([0-9]+)$ ]]; then
      index="${BASH_REMATCH[1]}"
    else
      continue
    fi
    if (( index > max_index )); then
      max_index="$index"
    fi
  done

  printf 'classes%d.dex\n' "$((max_index + 1))"
}

build_ota_dex() {
  local output="$1" ota_cache_dir=""
  if [[ "$DEV_CACHE" -eq 1 ]]; then
    ota_cache_dir="$BUILD_CACHE_DIR/ota-dex"
  fi
  log "Building FoTok OTA dex as ${output##*/}"
  bash "$SCRIPT_DIR/build-ota-dex.sh" "$output" "$ota_cache_dir"
}

dex_entry_index() {
  local entry="$1"
  local stem

  stem="${entry%.dex}"
  if [[ "$stem" == "classes" ]]; then
    printf '1\n'
  elif [[ "$stem" =~ ^classes([0-9]+)$ ]]; then
    printf '%s\n' "${BASH_REMATCH[1]}"
  else
    echo "Invalid dex entry: $entry" >&2
    return 1
  fi
}

try_patch_dex_invokes_fast() {
  local dex_file="$1"
  local out_dex="$2"
  local dex_name
  local report_file

  dex_name="$(basename "$dex_file")"
  report_file="$(mktemp -p "$TMP_ROOT" dex-fast-report-XXXXXX.json)"
  if FOTOK_EXPERIMENTAL_DEX_SEED=1 "$FOTOK_PATCHER_BIN" patch-dex-invokes \
      --dex "$dex_file" \
      --out "$out_dex" \
      --report "$report_file" \
      --seed-references \
      --require-complete >/dev/null 2>&1; then
    log "Rust DEX patcher pre-patched region invokes in $dex_name"
    rm -f "$report_file"
    return 0
  fi

  log "Rust DEX patcher skipped region pre-patch for $dex_name"
  rm -f "$report_file" "$out_dex"
  return 1
}

print_cache_summary() {
  [[ "$DEV_CACHE" -eq 1 && -n "$CACHE_STATS_FILE" && -f "$CACHE_STATS_FILE" ]] || return 0

  local hits misses
  hits="$(grep -c '^hit$' "$CACHE_STATS_FILE" || true)"
  misses="$(grep -c '^miss$' "$CACHE_STATS_FILE" || true)"
  log "Dev cache summary: ${hits} hit(s), ${misses} miss(es)"
}

ensure_signing_keystore() {
  if [[ -f "$SIGN_KEYSTORE" ]]; then
    return 0
  fi

  if [[ "$SIGN_STOREPASS" != "android" || "$SIGN_KEYPASS" != "android" || "$SIGN_KEY_ALIAS" != "androiddebugkey" ]]; then
    echo "Signing keystore not found: $SIGN_KEYSTORE" >&2
    return 1
  fi

  require_cmd keytool
  mkdir -p "$(dirname "$SIGN_KEYSTORE")"
  log "Generating debug signing keystore: $SIGN_KEYSTORE"
  keytool -genkeypair -v \
    -keystore "$SIGN_KEYSTORE" \
    -storepass "$SIGN_STOREPASS" \
    -keypass "$SIGN_KEYPASS" \
    -alias "$SIGN_KEY_ALIAS" \
    -keyalg RSA \
    -keysize 2048 \
    -validity 10000 \
    -dname "CN=Android Debug,O=Android,C=US" >/dev/null
}

strip_non_arm64_native_libraries() {
  local apk="$1"

  [[ "$ARM64_ONLY" -eq 1 ]] || return 0
  require_cmd "$UNZIP_BIN"
  require_cmd "$ZIP_BIN"

  local entry
  local -a non_arm64_entries=()
  while IFS= read -r entry; do
    case "$entry" in
      lib/arm64-v8a/*)
        ;;
      lib/*/*)
        non_arm64_entries+=("$entry")
        ;;
    esac
  done < <("$UNZIP_BIN" -Z1 "$apk")

  if (( ${#non_arm64_entries[@]} == 0 )); then
    return 0
  fi

  log "Removing ${#non_arm64_entries[@]} non-arm64 native libraries from $(basename "$apk")"
  "$ZIP_BIN" -q -d "$apk" "${non_arm64_entries[@]}"

  while IFS= read -r entry; do
    case "$entry" in
      lib/arm64-v8a/*)
        ;;
      lib/*/*)
        echo "Non-arm64 native library remains after filtering: $entry" >&2
        return 1
        ;;
    esac
  done < <("$UNZIP_BIN" -Z1 "$apk")
}

package_apk() {
  local _tmp="$1"
  local _out="$2"

  strip_non_arm64_native_libraries "$_tmp"

  if [[ "$SKIP_SIGN" -eq 1 ]]; then
    local aligned_tmp
    aligned_tmp="$(mktemp -p "$TMP_ROOT" alignedXXXXXX.apk)"
    if command -v "$ZIPALIGN_BIN" >/dev/null 2>&1; then
      "$ZIPALIGN_BIN" -p -f 4 "$_tmp" "$aligned_tmp"
      mv "$aligned_tmp" "$_out"
    else
      mv "$_tmp" "$_out"
    fi
    return 0
  fi

  ensure_fotok_patcher
  ensure_signing_keystore
  local sign_args=(
    sign-apk
    --apk "$_tmp"
    --out "$_out"
    --tmp-dir "$TMP_ROOT"
    --zipalign-bin "$ZIPALIGN_BIN"
    --apksigner-bin "$APKSIGNER_BIN"
    --keystore "$SIGN_KEYSTORE"
    --key-alias "$SIGN_KEY_ALIAS"
    --storepass "$SIGN_STOREPASS"
    --keypass "$SIGN_KEYPASS"
    --min-sdk "$SIGN_MIN_SDK"
    --verify-min-sdk "$SIGN_VERIFY_MIN_SDK"
  )
  if [[ "$SIGN_V1_ENABLED" -eq 1 ]]; then
    sign_args+=(--v1-signing-enabled)
  fi
  if [[ "$KEEP_ORIGINAL_V1_SIGNATURE" -eq 1 ]]; then
    sign_args+=(--keep-original-v1-signature)
  fi

  "$FOTOK_PATCHER_BIN" "${sign_args[@]}"
}

rebuild_apktool_project() {
  local project_dir="$1"
  local out_apk="$2"

  if [[ ! -d "$project_dir" ]]; then
    echo "apktool project not found: $project_dir" >&2
    return 1
  fi

  require_cmd "$APKTOOL_BIN"

  local rebuilt_tmp
  rebuilt_tmp="$(mktemp -p "$TMP_ROOT" apktool-rebuiltXXXXXX.apk)"

  log "Rebuilding apktool project with copy-original: $project_dir"
  "$APKTOOL_BIN" b "$project_dir" -c -o "$rebuilt_tmp"
  package_apk "$rebuilt_tmp" "$out_apk"

  rm -f "$rebuilt_tmp"
}

extract_app_class() {
  local apk="$1"

  require_cmd "$AAPT2_BIN"

  local package appname manifest_app_line
  package="$(aapt2 dump badging "$apk" | awk -F"'" '/^package:/{print $2; exit}')"
  manifest_app_line="$(aapt2 dump xmltree --file AndroidManifest.xml "$apk" | \
    awk 'BEGIN {in_app=0} /^[[:space:]]*E: application / {in_app=1; next}
         in_app && in_app==1 && /^[[:space:]]*E: [a-zA-Z]/ { in_app=0 }
         in_app && /name\(/ {print; exit}')"
  appname="$(printf '%s\n' "$manifest_app_line" | awk -F'\"' '{print $2; exit}')"

  if [[ -z "$appname" ]]; then
    echo "Cannot detect Application class from manifest in $apk" >&2
    return 1
  fi

  if [[ "$appname" == .* ]]; then
    appname="${package}${appname}"
  elif [[ "$appname" != *.* ]]; then
    appname="${package}.${appname}"
  fi

  echo "$appname"
}

patch_application_smali() {
  local smali_file="$1"

  log "Patching Application startup in $(basename "$smali_file")"

  if grep -q "attachBaseContext(Landroid/content/Context;)V" "$smali_file"; then
    local tmp_file
    tmp_file="$(mktemp -p "$TMP_ROOT" loadlibXXXXXX.s)"
    local in_method=0
    local patched=0
    local skip_legacy_startup=0
    local skip_legacy_toast=0
    while IFS= read -r line; do
      if (( skip_legacy_toast )); then
        if [[ "$line" == *'Toast;->show()V'* ]]; then
          skip_legacy_toast=0
        fi
        continue
      fi

      if (( skip_legacy_startup )); then
        if [[ "$line" == *'const-string '*', "dev: fotok '* ]]; then
          skip_legacy_startup=0
          skip_legacy_toast=1
          continue
        fi
        if [[ -z "${line//[[:space:]]/}" || "$line" == *'System;->loadLibrary'* || "$line" == *'FoTokCrashHandler;->install'* || "$line" == *'FoTokStreakScheduler;->start'* || "$line" == *'FoTokRssScheduler;->start'* || "$line" == *'FoTokViewInspector;->register'* ]]; then
          continue
        fi
        skip_legacy_startup=0
      fi

      if [[ "$line" == *'const-string '* && "$line" == *', "fotok"' ]]; then
        skip_legacy_startup=1
        continue
      fi

      if [[ "$line" == *'const-string '*', "dev: fotok '* ]]; then
        skip_legacy_toast=1
        continue
      fi

      if [[ "$line" == ".method "* && "$line" == *"attachBaseContext(Landroid/content/Context;)V"* ]]; then
        in_method=1
      fi

      if (( in_method )) && [[ "$line" == "    .locals "* ]]; then
        local locals_count="${line#* }"
        if [[ "$locals_count" =~ ^[0-9]+$ ]] && (( locals_count < 2 )); then
          line="    .locals 2"
        fi
      fi

      if (( in_method )) && (( !patched )) && [[ "$line" == "    invoke-super "* ]] && [[ "$line" == *"attachBaseContext(Landroid/content/Context;)V"* ]]; then
        echo "$line" >> "$tmp_file"
        echo "    const-string v0, \"${SO_NAME}\"" >> "$tmp_file"
        echo "    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V" >> "$tmp_file"
        echo "    invoke-static {p1}, Ldev/fotok/bridge/FoTokCrashHandler;->install(Landroid/content/Context;)V" >> "$tmp_file"
        echo "    invoke-static {p1}, Ldev/fotok/bridge/FoTokStreakScheduler;->start(Landroid/content/Context;)V" >> "$tmp_file"
        echo "    invoke-static {p1}, Ldev/fotok/bridge/FoTokRssScheduler;->start(Landroid/content/Context;)V" >> "$tmp_file"
        echo "    invoke-static {p0}, Ldev/fotok/bridge/FoTokViewInspector;->registerApplication(Landroid/app/Application;)V" >> "$tmp_file"
        patched=1
        continue
      fi

      if (( in_method )) && (( !patched )) && [[ "$line" == "    return-void" ]]; then
        echo "    const-string v0, \"${SO_NAME}\"" >> "$tmp_file"
        echo "    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V" >> "$tmp_file"
        echo "    invoke-static {p1}, Ldev/fotok/bridge/FoTokCrashHandler;->install(Landroid/content/Context;)V" >> "$tmp_file"
        echo "    invoke-static {p1}, Ldev/fotok/bridge/FoTokStreakScheduler;->start(Landroid/content/Context;)V" >> "$tmp_file"
        echo "    invoke-static {p1}, Ldev/fotok/bridge/FoTokRssScheduler;->start(Landroid/content/Context;)V" >> "$tmp_file"
        echo "    invoke-static {p0}, Ldev/fotok/bridge/FoTokViewInspector;->registerApplication(Landroid/app/Application;)V" >> "$tmp_file"
        patched=1
      fi

      echo "$line" >> "$tmp_file"

      if (( in_method )) && [[ "$line" == ".end method" ]]; then
        in_method=0
      fi
    done < "$smali_file"

    mv "$tmp_file" "$smali_file"
  else
    local super_class
    super_class="$(grep -m1 '^\.super ' "$smali_file" | sed 's/^\.super[[:space:]]*//')"
    [[ -z "$super_class" ]] && super_class="Landroid/app/Application;"

    local tmp_file
    tmp_file="$(mktemp -p "$TMP_ROOT" loadlibXXXXXX.s)"
    while IFS= read -r line; do
      if [[ "$line" == ".end class" ]]; then
        echo "" >> "$tmp_file"
        echo ".method public attachBaseContext(Landroid/content/Context;)V" >> "$tmp_file"
        echo "    .locals 1" >> "$tmp_file"
        echo "    .param p1, \"base\"    # Landroid/content/Context;" >> "$tmp_file"
        echo "    invoke-super {p0, p1}, ${super_class}->attachBaseContext(Landroid/content/Context;)V" >> "$tmp_file"
        echo "    const-string v0, \"${SO_NAME}\"" >> "$tmp_file"
        echo "    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V" >> "$tmp_file"
        echo "    invoke-static {p1}, Ldev/fotok/bridge/FoTokCrashHandler;->install(Landroid/content/Context;)V" >> "$tmp_file"
        echo "    invoke-static {p1}, Ldev/fotok/bridge/FoTokStreakScheduler;->start(Landroid/content/Context;)V" >> "$tmp_file"
        echo "    invoke-static {p1}, Ldev/fotok/bridge/FoTokRssScheduler;->start(Landroid/content/Context;)V" >> "$tmp_file"
        echo "    invoke-static {p0}, Ldev/fotok/bridge/FoTokViewInspector;->registerApplication(Landroid/app/Application;)V" >> "$tmp_file"
        echo "    return-void" >> "$tmp_file"
        echo ".end method" >> "$tmp_file"
      fi
      echo "$line" >> "$tmp_file"
    done < "$smali_file"
    mv "$tmp_file" "$smali_file"
  fi
}

repack_zip() {
  local root_dir="$1"
  local out_apk="$2"

  rm -f "$out_apk"
  (cd "$root_dir" && "$ZIP_BIN" -qr "$out_apk" .)
  if [[ -f "$root_dir/resources.arsc" ]]; then
    "$ZIP_BIN" -q -d "$out_apk" resources.arsc >/dev/null 2>&1 || true
    (cd "$root_dir" && "$ZIP_BIN" -q -0 "$out_apk" resources.arsc)
  fi
}

needs_patching_dex() {
  local dex="$1"
  local target_desc="$2"
  local marker

  local -a settings_markers=(
    "screenBrightness"
    "Lcom/ss/android/vesdk/VECameraSettings;"
    "com/ss/android/ugc/aweme/setting/page/AboutPage;"
    "com/ss/android/ugc/aweme/setting/page/about/AboutPage;"
    "com/ss/android/ugc/aweme/setting/page/SettingsNewVersionActivityArgs;"
    "com/ss/android/ugc/aweme/setting/ui/SettingsNewVersionActivityArgs;"
    "com/ss/android/ugc/aweme/setting/ui/rvmpcompose/SettingsComposeRvmpFragment;"
    "com/ss/android/ugc/aweme/setting/ui/rvmpcompose/SettingsComposeRvmpViewModel;"
    "com/ss/android/ugc/aweme/setting/ui/rvmpcompose/SettingsRvmpComposeViewModel;"
    "com/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/BaseCellSettingsVM;"
    "com/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/BaseGroupSettingsVM;"
    "com/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/account/AccountGroupVM;"
    "com/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/support/cells/AboutCellVM;"
    "com/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/support/cells/OpenDebugCellVM;"
    "com/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/support/cells/SupportCellVM;"
    "OpenDebugCellState(eventSink="
    "com/bytedance/tux/drawable/TuxIconDrawable;"
    "LX/0lFx;"
    "LX/0lHM;"
    "LX/0l6l;"
    "LX/1Mn9;"
  )

  local -a watermark_markers=(
    "[tiktok_logo]"
    "getDownloadAddr"
    "getDownloadWithoutWatermark"
    "enableSaveOwnVideoWithoutWatermask"
    "getOwnerWatermarkImage"
    "getUserWatermarkImage"
    "addWaterMarkToImage"
    "addAITextImageWaterMarkToImage"
    "addAiChatWaterMarkToImage"
  )

  local -a region_markers=(
    "getSimCountryIso"
    "getNetworkCountryIso"
    "getSimOperator"
    "getNetworkOperator"
    "getSimOperatorName"
    "getNetworkOperatorName"
    "getCountryIso"
    "getMccString"
    "getMncString"
    "getCurrentRegionCode"
    "getStoreRegionUpperCase"
    "getStoreRegion"
    "carrier_region"
    "network_sim_region"
    "system_region"
    "mcc_mnc"
    "mccmnc"
  )

  local -a screen_capture_markers=(
    "registerScreenCaptureCallback"
    "[onDisplayAdded]"
  )

  local -a long_press_speed_markers=(
    "long_press_speed_up_enable"
    "long_press_speed_up_lock"
  )

  local -a playback_speed_markers=(
    "com/ss/android/ugc/aweme/feed/panel/BaseListFragmentPanel;"
    "com/ss/android/ugc/aweme/feed/controller/PlayerController;"
    "swipe_up_lock_persist"
  )

  local -a external_link_markers=(
    "ShareExtService;"
    "Lcom/ss/android/ugc/aweme/share/improve/pkg/UserSharePackage;"
    "Context_startActivity_1"
    "external_website_security_pop_up_window_show"
    "SparkContextContainerId"
  )

  if [[ -n "$target_desc" ]] && grep -aFq "$target_desc" "$dex" 2>/dev/null; then
    return 0
  fi

  if grep -aFq "typingRecommendStickerAnalytics" "$dex" 2>/dev/null; then
    return 0
  fi

  if grep -aFq "Lcom/ss/android/ugc/aweme/experiment/CommentStickerConsumptionSpecExp;" "$dex" 2>/dev/null \
    && grep -aFq "stickerQuickSave" "$dex" 2>/dev/null; then
    return 0
  fi

  if grep -aFq 'CommentImageComponent$onStickerLongPress$1$1$1' "$dex" 2>/dev/null \
    || { grep -aFq 'CommentLongPressFragment$loadLongPressItems$2' "$dex" 2>/dev/null \
      && grep -aFq "unsave_sticker" "$dex" 2>/dev/null; }; then
    return 0
  fi

  if grep -aEq '/im/sticker/api/model/(GetStickerResp|GetStickerFavoritesResp|GetStickerSetsResp|PopularStickerListResponseV2|PhotoCommentStickerOnVideoResponse);' "$dex" 2>/dev/null; then
    return 0
  fi

  for marker in "${settings_markers[@]}"; do
    if grep -aFq "$marker" "$dex" 2>/dev/null; then
      return 0
    fi
  done

  for marker in "${watermark_markers[@]}"; do
    if grep -aFq "$marker" "$dex" 2>/dev/null; then
      return 0
    fi
  done

  for marker in "${region_markers[@]}"; do
    if grep -aFq "$marker" "$dex" 2>/dev/null; then
      return 0
    fi
  done

  for marker in "${screen_capture_markers[@]}"; do
    if grep -aFq "$marker" "$dex" 2>/dev/null; then
      return 0
    fi
  done

  for marker in "${long_press_speed_markers[@]}"; do
    if grep -aFq "$marker" "$dex" 2>/dev/null; then
      return 0
    fi
  done

  for marker in "${playback_speed_markers[@]}"; do
    if grep -aFq "$marker" "$dex" 2>/dev/null; then
      return 0
    fi
  done

  for marker in "${external_link_markers[@]}"; do
    if grep -aFq "$marker" "$dex" 2>/dev/null; then
      return 0
    fi
  done

  if grep -aFq "LX/1Mn9;" "$dex" 2>/dev/null \
    && grep -aFq "Ljava/util/List;->add(Ljava/lang/Object;)Z" "$dex" 2>/dev/null; then
    return 0
  fi

  return 1
}

patch_apk() {
  local in_apk="$1"
  local out_apk="$2"
  local require_app_class="${3:-1}"

  local dex_dir smali_dir
  dex_dir="$(mktemp -d -p "$TMP_ROOT" dex-XXXXX)"

  require_cmd "$UNZIP_BIN"
  if [[ -n "$SMALI_BIN" ]]; then require_cmd "$SMALI_BIN"; fi

  log "Planning dex entries from $in_apk"

  local dex_plan dex_entry dex_file
  local -a dex_entries=()
  local -a planned_dex_entries=()
  local -a candidate_dexes=()
  dex_plan="$(mktemp -p "$TMP_ROOT" dex-plan-XXXXXX.json)"
  ensure_dex_plan "$in_apk" "$dex_plan"
  mapfile -t dex_entries < <("$FOTOK_PATCHER_BIN" list-planned-dex --plan "$dex_plan" --all)
  mapfile -t planned_dex_entries < <("$FOTOK_PATCHER_BIN" list-planned-dex --plan "$dex_plan")
  if (( ${#dex_entries[@]} == 0 )); then
    echo "No classes*.dex found in $in_apk" >&2
    return 1
  fi
  if (( ${#planned_dex_entries[@]} == 0 )); then
    log "No dex entries planned for code hooks in $(basename "$in_apk")"
  fi
  for dex_entry in "${planned_dex_entries[@]}"; do
    dex_file="$dex_dir/$dex_entry"
    "$UNZIP_BIN" -p "$in_apk" "$dex_entry" > "$dex_file"
    candidate_dexes+=("$dex_file")
  done
  rm -f "$dex_plan"
  candidate_dex_total="${#candidate_dexes[@]}"

  local bridge_dex="" bridge_dex_entry=""
  if [[ "$require_app_class" -eq 1 ]]; then
    bridge_dex="$(mktemp -p "$TMP_ROOT" bridge-classes-XXXXXX.dex)"
    bridge_dex_entry="$(next_classes_dex_entry "${dex_entries[@]}")"
  fi

  local app_class="" target_desc=""

  smali_dir="$(mktemp -d -p "$TMP_ROOT" smali-XXXXX)"
  
  local dex_idx=1
  local -a disassemble_pids=()
  local -a dexes_to_assemble=()
  local -a dexes_to_replace=()
  
  for dex_file in "${candidate_dexes[@]}"; do
    dex_entry="$(basename "$dex_file")"
    dex_idx="$(dex_entry_index "$dex_entry")"
    local fast_dex="${dex_file}.fast"
    if try_patch_dex_invokes_fast "$dex_file" "$fast_dex"; then
      mv "$fast_dex" "$dex_file"
    fi

    if [[ "$DEV_CACHE" -eq 1 ]]; then
      local early_cache_key cached_rebuilt
      early_cache_key="$(cache_key_for_patched_dex "$dex_file" "$dex_entry" "$app_class")"
      cached_rebuilt="${dex_file}.tmp"
      if restore_cached_patched_dex "$early_cache_key" "$cached_rebuilt" "$(basename "$dex_file")"; then
        dexes_to_replace+=("$dex_entry:$cached_rebuilt")
        continue
      fi
    fi

    local out_smali="$smali_dir/smali"
    if (( dex_idx > 1 )); then
      out_smali="$smali_dir/smali_classes${dex_idx}"
    fi
    
    log "Disassembling $(basename "$dex_file") (planned hooks matched)..."
    disassemble_dex_to_smali "$dex_file" "$out_smali" &
    disassemble_pids+=($!)
    dexes_to_assemble+=("$dex_idx:$dex_file:$out_smali:$dex_entry")
    
    # Limit simultaneous DEX trees in memory.
    while (( $(jobs -rp | wc -l) >= DEX_JOBS )); do
      sleep 0.2
    done
  done
  
  if [[ ${#disassemble_pids[@]} -gt 0 ]]; then
    for pid in "${disassemble_pids[@]}"; do
      wait "$pid" || { echo "Error: Disassembly failed for pid $pid" >&2; return 1; }
    done
  fi

  local patch_summary=""
  if (( ${#dexes_to_assemble[@]} > 0 )); then
    patch_summary="$(mktemp -p "$TMP_ROOT" patch-summary-XXXXXX.tsv)"
    log "Running fotok smali patcher on $smali_dir..."
    "$FOTOK_PATCHER_BIN" patch \
      --dir "$smali_dir" \
      --external-bridge-dex \
      --summary-file "$patch_summary" \
      "${FOTOK_OBFUSCATION_ARGS[@]}"
  else
    log "Skipping smali patcher; no planned dex entries required smali disassembly"
  fi

  if [[ -n "$patch_summary" && -f "$patch_summary" && ${#dexes_to_assemble[@]} -gt 0 ]]; then
    local -A changed_smali_roots=()
    local summary_root summary_count
    while IFS=$'\t' read -r summary_root summary_count; do
      [[ -n "$summary_root" ]] || continue
      changed_smali_roots["$summary_root"]="$summary_count"
    done < "$patch_summary"

    local -a changed_dexes_to_assemble=()
    for item in "${dexes_to_assemble[@]}"; do
      IFS=":" read -r idx dex_file in_smali dex_entry <<< "$item"
      summary_root="$(basename "$in_smali")"
      summary_count="${changed_smali_roots[$summary_root]:-1}"
      if [[ "$summary_count" =~ ^[0-9]+$ && "$summary_count" -eq 0 ]]; then
        log "Skipping $(basename "$dex_file") assembly (patch planner found no changes)"
        continue
      fi
      changed_dexes_to_assemble+=("$item")
    done
    dexes_to_assemble=("${changed_dexes_to_assemble[@]}")
  fi
  [[ -z "$patch_summary" ]] || rm -f "$patch_summary"
  
  log "Rebuilding dex files..."
  local ci_dex_key=""
  if [[ "${FOTOK_CI_DEX_CACHE:-}" == /* && ${#dexes_to_assemble[@]} -gt 0 ]] &&
    mkdir -p -- "$FOTOK_CI_DEX_CACHE"; then
    ci_dex_key="$(ci_dex_fingerprint)" || ci_dex_key=""
  fi
  local -a assemble_pids=()
  for item in "${dexes_to_assemble[@]}"; do
    IFS=":" read -r idx dex_file in_smali dex_entry <<< "$item"
    local rebuilt="${dex_file}.tmp"
    (
      local dex_cache_key=""
      if [[ "$DEV_CACHE" -eq 1 ]]; then
        dex_cache_key="$(cache_key_for_patched_dex "$dex_file" "$dex_entry" "$app_class")"
        if restore_cached_patched_dex "$dex_cache_key" "$rebuilt" "$(basename "$dex_file")"; then
          exit 0
        fi
      fi
      assemble_host_dex "$in_smali" "$rebuilt" "$ci_dex_key"
      if [[ "$DEV_CACHE" -eq 1 && ! -d "$rebuilt.parts" ]]; then
        store_cached_patched_dex "$dex_cache_key" "$rebuilt"
      fi
    ) &
    assemble_pids+=($!)
    
    # Bound memory when several DEX files need rebuilding.
    while (( $(jobs -rp | wc -l) >= DEX_JOBS )); do
      sleep 0.2
    done
  done
  
  if [[ ${#assemble_pids[@]} -gt 0 ]]; then
    for pid in "${assemble_pids[@]}"; do
      wait "$pid" || { echo "Error: Assembly failed for pid $pid" >&2; return 1; }
    done
  fi
  
  local unsigned_apk
  unsigned_apk="$(mktemp -p "$TMP_ROOT" patched-unsigned-XXXXXX.apk)"
  local -a replace_args=(
    replace-apk-entries
    --apk "$in_apk"
    --out "$unsigned_apk"
  )

  for item in "${dexes_to_assemble[@]}"; do
    IFS=":" read -r idx dex_file in_smali dex_entry <<< "$item"
    mv "${dex_file}.tmp" "$dex_file"
    dexes_to_replace+=("$dex_entry:$dex_file")
    local part=1 extra_entry
    while [[ -f "${dex_file}.tmp.parts/$part.dex" ]]; do
      extra_entry="$(next_classes_dex_entry "${dex_entries[@]}")"
      dex_entries+=("$extra_entry")
      dexes_to_replace+=("$extra_entry:${dex_file}.tmp.parts/$part.dex")
      part=$((part + 1))
    done
  done
  for item in "${dexes_to_replace[@]}"; do
    IFS=":" read -r dex_entry dex_file <<< "$item"
    replace_args+=(--entry "${dex_entry}=${dex_file}")
  done
  rm -rf "$smali_dir"

  replace_args+=(--stored-entry "lib/$ABI/lib${SO_NAME}.so=$SO_FILE")
  if [[ -n "$SO_FILE_ARM32" ]]; then
    replace_args+=(--stored-entry "lib/armeabi-v7a/lib${SO_NAME}.so=$SO_FILE_ARM32")
    mkdir -p "$dex_dir/armeabi-v7a"
    ABI=armeabi-v7a patch_dynamic_features "$in_apk" "$dex_dir/armeabi-v7a" replace_args
  fi
  patch_dynamic_features "$in_apk" "$dex_dir" replace_args
  if [[ "$require_app_class" -eq 1 ]]; then
    bridge_dex_entry="$(next_classes_dex_entry "${dex_entries[@]}")"
    log "Building FoTok bridge dex as $bridge_dex_entry"
    build_bridge_dex_cached "$bridge_dex" || { echo "Error: Bridge dex build failed" >&2; return 1; }
    log "Adding FoTok bridge dex as $bridge_dex_entry"
    local wallpaper_version
    wallpaper_version="$(python3 -c 'import json,sys; print(json.load(open(sys.argv[1]))["tiktok_version"])' "${FOTOK_CLASS_PROFILE:-$DEFAULT_CLASS_PROFILE}")"
    python3 "$SCRIPT_DIR/wallpaper-table.py" "$in_apk" "$wallpaper_version" "$dex_dir/fotok-wallpaper.arsc"
    replace_args+=(--entry "assets/fotok-wallpaper.arsc=$dex_dir/fotok-wallpaper.arsc")
    local screen_time_layout
    screen_time_layout="$(python3 "$SCRIPT_DIR/screen-time-title.py" "$in_apk" "$wallpaper_version" "$dex_dir/screen-time-title.xml")" || return 1
    replace_args+=(--entry "$screen_time_layout=$dex_dir/screen-time-title.xml")
    replace_args+=(--entry "${bridge_dex_entry}=${bridge_dex}")
    local ota_dex_entry
    ota_dex_entry="$(next_classes_dex_entry "${dex_entries[@]}" "$bridge_dex_entry")"
    build_ota_dex "$dex_dir/$ota_dex_entry" || return 1
    replace_args+=(--entry "$ota_dex_entry=$dex_dir/$ota_dex_entry")
  fi
  "$FOTOK_PATCHER_BIN" "${replace_args[@]}"
  if [[ "$require_app_class" -eq 1 && "$FOTOK_PATCH_MANIFEST" -eq 1 ]]; then
    local icon_unsigned_apk
    icon_unsigned_apk="$(mktemp -p "$TMP_ROOT" patched-icon-unsigned-XXXXXX.apk)"
    log "Adding FoTok adaptive launcher icon resources"
    "$FOTOK_PATCHER_BIN" patch-launcher-icon-apk \
      --apk "$unsigned_apk" \
      --out "$icon_unsigned_apk"
    mv "$icon_unsigned_apk" "$unsigned_apk"
  fi
  if [[ "$require_app_class" -eq 1 && "$FOTOK_PATCH_MANIFEST" -eq 1 && -z "$APP_LABEL_OVERRIDE" ]]; then
    local manifest_unsigned_apk
    manifest_unsigned_apk="$(mktemp -p "$TMP_ROOT" patched-manifest-unsigned-XXXXXX.apk)"
    log "Patching base manifest before signing $(basename "$in_apk")"
    "$FOTOK_PATCHER_BIN" patch-manifest-apk \
      --apk "$unsigned_apk" \
      --out "$manifest_unsigned_apk" \
      --provider-authority "${PACKAGE_NAME}.fotok-init"
    mv "$manifest_unsigned_apk" "$unsigned_apk"
    mark_base_manifest_patched_in_code
  fi
  package_apk "$unsigned_apk" "$out_apk"
}

patch_apk_fast_app() {
  local in_apk="$1"
  local out_apk="$2"

  local unpack_dir smali_dir
  unpack_dir="$(mktemp -d -p "$TMP_ROOT" apk-fast-XXXXX)"

  require_cmd "$UNZIP_BIN"
  if [[ -n "$SMALI_BIN" ]]; then require_cmd "$SMALI_BIN"; fi
  require_cmd "$AAPT2_BIN"

  log "Fast app patch: unpacking $in_apk"
  "$UNZIP_BIN" -q "$in_apk" -d "$unpack_dir"

  local app_class smali_rel target_desc
  app_class="$(extract_app_class "$in_apk")"
  smali_rel="$(printf '%s' "$app_class" | tr '.' '/').smali"
  target_desc="L$(printf '%s' "$app_class" | tr '.' '/');"
  log "Application class: $app_class"

  shopt -s nullglob
  local -a candidate_dexes=("$unpack_dir"/classes*.dex)
  shopt -u nullglob
  if (( ${#candidate_dexes[@]} == 0 )); then
    echo "No classes*.dex found in $in_apk" >&2
    return 1
  fi

  local dex_file app_dex=""
  local -a target_dexes=()
  for dex_file in "${candidate_dexes[@]}"; do
    if [[ "$(basename "$dex_file")" == "classes27.dex" ]]; then
      log "Fast app patch: skipping classes27.dex (dex type table is full)"
    elif grep -aFq "$target_desc" "$dex_file"; then
      app_dex="$dex_file"
      target_dexes+=("$dex_file")
    elif needs_patching_dex "$dex_file" "$target_desc"; then
      log "Fast app patch: scheduling $(basename "$dex_file") (settings/version markers matched)"
      target_dexes+=("$dex_file")
    fi
  done

  if [[ -z "$app_dex" ]]; then
    echo "Could not find $app_class in any classes*.dex of $in_apk" >&2
    return 1
  fi
  if (( ${#target_dexes[@]} == 0 )); then
    echo "No dex files selected for fast patching in $in_apk" >&2
    return 1
  fi

  log "Fast app patch: target dex(es) count ${#target_dexes[@]} (main app dex: $(basename "$app_dex"))"
  local fast_patch_failed=0
  local failed_target=""

  local target_dex
  for target_dex in "${target_dexes[@]}"; do
    smali_dir="$(mktemp -d -p "$TMP_ROOT" smali-fast-XXXXX)"
    "$FOTOK_PATCHER_BIN" disassemble-dex "$target_dex" -o "$smali_dir"

    log "Fast app patch: patching $(basename "$target_dex")"
    "$FOTOK_PATCHER_BIN" patch --dir "$smali_dir" "${FOTOK_OBFUSCATION_ARGS[@]}"

    if [[ "$target_dex" == "$app_dex" ]]; then
      log "Fast app patch: keeping bridge/crash classes in $(basename "$target_dex")"
      local app_smali
      app_smali="$(find "$smali_dir" -type f -path "*/$smali_rel" | head -n1)"
      if [[ -z "$app_smali" ]]; then
        echo "Could not find smali path $smali_rel in $(basename "$target_dex")" >&2
        rm -rf "$smali_dir"
        return 1
      fi
      patch_application_smali "$app_smali"
    else
      log "Fast app patch: using shared bridge classes from $(basename "$app_dex")"
      rm -rf "$smali_dir/dev/fotok/bridge"
    fi

    local rebuilt="${target_dex}.tmp"
    if ! assemble_smali "$smali_dir" "$rebuilt" "$SMALI_JAVA_OPTS" "$SMALI_JOBS"; then
      log "Fast app patch failed on $(basename "$target_dex"), retrying with full patch mode."
      fast_patch_failed=1
      failed_target="$(basename "$target_dex")"
      rm -rf "$smali_dir"
      break
    fi
    mv "$rebuilt" "$target_dex"
    rm -rf "$smali_dir"
  done

  if (( fast_patch_failed == 1 )); then
    log "Fast app patch: fallback to full patch for $(basename "$in_apk") because ${failed_target} failed to assemble."
    rm -rf "$unpack_dir"
    patch_apk "$in_apk" "$out_apk" 1
    return 0
  fi

  mkdir -p "$unpack_dir/lib/$ABI"
  cp "$SO_FILE" "$unpack_dir/lib/$ABI/lib${SO_NAME}.so"
  patch_dynamic_features "$in_apk" "$unpack_dir/lib/$ABI"

  local ota_dex_entry
  ota_dex_entry="$(next_classes_dex_entry "${candidate_dexes[@]##*/}")"
  build_ota_dex "$unpack_dir/$ota_dex_entry" || return 1

  local unsigned_apk
  unsigned_apk="$(mktemp -p "$TMP_ROOT" patched-fast-unsigned-XXXXXX.apk)"
  repack_zip "$unpack_dir" "$unsigned_apk"
  package_apk "$unsigned_apk" "$out_apk"
}

patch_library_only() {
  local in_apk="$1"
  local out_apk="$2"

  log "Patching library-only $in_apk"

  local unsigned_apk feature_dir
  unsigned_apk="$(mktemp -p "$TMP_ROOT" lib-only-unsigned-XXXXXX.apk)"
  feature_dir="$(mktemp -d -p "$TMP_ROOT" split-features-XXXXX)"
  local -a replace_args=(--stored-entry "lib/$ABI/lib${SO_NAME}.so=$SO_FILE")
  patch_dynamic_features "$in_apk" "$feature_dir" replace_args
  "$FOTOK_PATCHER_BIN" replace-apk-entries --apk "$in_apk" --out "$unsigned_apk" "${replace_args[@]}"
  rm -rf "$feature_dir"
  package_apk "$unsigned_apk" "$out_apk"
}

patch_base_manifest() {
  local in_apk="$1"
  local out_apk="$2"
  local app_label="${3:-}"

  if [[ "$in_apk" != /* ]]; then
    in_apk="$PWD/$in_apk"
  fi
  if [[ "$out_apk" != /* ]]; then
    out_apk="$PWD/$out_apk"
  fi

  local unsigned_apk

  if [[ -z "$app_label" && "$FOTOK_PATCH_MANIFEST" -eq 0 ]]; then
    return 0
  fi

  if [[ -n "$app_label" ]]; then
    echo "--app-label is not supported by the binary manifest patcher" >&2
    return 1
  fi

  log "Patching base manifest in $(basename "$in_apk")"
  unsigned_apk="$(mktemp -p "$TMP_ROOT" base-app-label-unsigned-XXXXXX.apk)"
  "$FOTOK_PATCHER_BIN" patch-manifest-apk \
    --apk "$in_apk" \
    --out "$unsigned_apk" \
    --provider-authority "${PACKAGE_NAME}.fotok-init"
  package_apk "$unsigned_apk" "$out_apk"
}

contains_classes() {
  local apk="$1"
  local entry
  while IFS= read -r entry; do
    case "$entry" in
      classes*.dex)
        return 0
        ;;
    esac
  done < <(unzip -l "$apk" | tail -n +4 | awk '{print $4}')
  return 1
}

contains_lib_abi() {
  local apk="$1"
  local entry
  while IFS= read -r entry; do
    case "$entry" in
      lib/"$ABI"/*)
        return 0
        ;;
    esac
  done < <("$UNZIP_BIN" -l "$apk" | tail -n +4 | awk '{print $4}')
  return 1
}

stage_xapk_contents() {
  local staging="$1"

  if [[ -n "$INPUT_XAPK_DIR" ]]; then
    if [[ ! -d "$INPUT_XAPK_DIR" ]]; then
      echo "Input XAPK directory not found: $INPUT_XAPK_DIR" >&2
      return 1
    fi
    log "Copying unpacked xapk directory: $INPUT_XAPK_DIR"
    cp -a "$INPUT_XAPK_DIR"/. "$staging"/
    return 0
  fi

  if [[ -z "$INPUT_XAPK" ]]; then
    echo "No input apk/xapk. Set --input-apk, --input-xapk, --input-xapk-dir, or APKEEP_CMD."
    return 1
  fi

  if [[ "$DEV_CACHE" -eq 1 ]]; then
    local input_hash unpack_cache unpack_tmp
    input_hash="$(hash_file "$INPUT_XAPK")"
    unpack_cache="$BUILD_CACHE_DIR/unpacked/$input_hash"
    if [[ -d "$unpack_cache" ]]; then
      log "XAPK unpack cache hit: $(basename "$INPUT_XAPK")"
      cp -a "$unpack_cache"/. "$staging"/
      return 0
    fi

    log "Unpacking xapk: $INPUT_XAPK"
    "$UNZIP_BIN" -q "$INPUT_XAPK" -d "$staging"
    unpack_tmp="${unpack_cache}.$$"
    rm -rf "$unpack_tmp"
    mkdir -p "$(dirname "$unpack_cache")"
    cp -a "$staging" "$unpack_tmp"
    rm -rf "$unpack_cache"
    mv "$unpack_tmp" "$unpack_cache"
    return 0
  fi

  log "Unpacking xapk: $INPUT_XAPK"
  "$UNZIP_BIN" -q "$INPUT_XAPK" -d "$staging"
}

process_xapk_apk() {
  local apk="$1"
  local has_code=0
  local has_lib=0
  local action="resign"
  local key=""

  if contains_classes "$apk"; then
    has_code=1
  fi
  if contains_lib_abi "$apk"; then
    has_lib=1
  fi

  if [[ "$has_code" -eq 1 && "$FAST_APP_PATCH" -eq 1 && "$(basename "$apk")" == "${PACKAGE_NAME}.apk" ]]; then
    action="code-fast"
  elif [[ "$has_code" -eq 1 && "$FAST_APP_PATCH" -eq 0 ]]; then
    action="code-full"
  elif [[ "$has_lib" -eq 1 ]]; then
    action="lib-only"
  fi

  if [[ "$DEV_CACHE" -eq 1 ]]; then
    key="$(cache_key_for_apk "$apk" "$action")"
    if restore_cached_apk "$key" "$apk" "$action"; then
      if [[ "$action" == "code-full" ]] && can_patch_base_manifest_in_code "$apk"; then
        mark_base_manifest_patched_in_code
      fi
      return 0
    fi
  fi

  case "$action" in
    code-fast)
      log "Fast-patched base APK: $(basename "$apk")"
      patch_apk_fast_app "$apk" "${apk}.patched"
      mv "${apk}.patched" "$apk"
      ;;
    code-full)
      local require_app_class=0
      if [[ "$(basename "$apk")" == "${PACKAGE_NAME}.apk" ]]; then
        require_app_class=1
      fi
      log "Patched APK with code: $(basename "$apk")"
      patch_apk "$apk" "${apk}.patched" "$require_app_class"
      mv "${apk}.patched" "$apk"
      ;;
    lib-only)
      log "Patched split lib APK: $(basename "$apk")"
      patch_library_only "$apk" "${apk}.patched"
      mv "${apk}.patched" "$apk"
      ;;
    resign)
      local signed_apk="${apk}.resigned"
      package_apk "$apk" "$signed_apk"
      mv "$signed_apk" "$apk"
      ;;
    *)
      echo "Unknown XAPK APK processing action: $action" >&2
      return 1
      ;;
  esac

  if [[ "$DEV_CACHE" -eq 1 ]]; then
    store_cached_apk "$key" "$apk"
  fi
}

patch_base_manifest_cached() {
  local base_apk="$1"
  local manifest_base_apk key

  if [[ "$FOTOK_PATCH_MANIFEST" -eq 0 && -z "$APP_LABEL_OVERRIDE" ]]; then
    return 0
  fi

  if [[ ! -f "$base_apk" ]]; then
    echo "Base APK not found for manifest patch: $base_apk" >&2
    return 1
  fi

  if [[ "$DEV_CACHE" -eq 1 ]]; then
    key="$(cache_key_for_manifest_apk "$base_apk")"
    if restore_cached_apk "$key" "$base_apk" "manifest"; then
      return 0
    fi
  fi

  manifest_base_apk="${TMP_ROOT}/base-manifest-patched.apk"
  if patch_base_manifest "$base_apk" "$manifest_base_apk" "$APP_LABEL_OVERRIDE"; then
    mv "$manifest_base_apk" "$base_apk"
    log "Patched base manifest for FoTok settings Activity"
    if [[ "$DEV_CACHE" -eq 1 ]]; then
      store_cached_apk "$key" "$base_apk"
    fi
    return 0
  fi

  echo "Failed to patch base manifest in base APK" >&2
  return 1
}

verify_build_output() {
  local package="$1"
  local source="${INPUT_APK:-${INPUT_XAPK_DIR:-$INPUT_XAPK}}"

  if [[ "$VERIFY_BUILD_OUTPUT" -ne 1 ]]; then
    log "Skipping final FoTok build verification"
    return 0
  fi

  if [[ -z "$source" ]]; then
    echo "Full patch verification requires the original package. Supply --input-apk with --apktool-dir." >&2
    return 1
  fi
  log "Verifying FoTok feature classes and hooks in $(basename "$package")"
  FOTOK_OBFUSCATION_SEED="$FOTOK_OBFUSCATION_SEED" "$FOTOK_PATCHER_BIN" verify-build \
    --package "$package" \
    --package-name "$PACKAGE_NAME" \
    --abi "$ABI" --source "$source"
}

process_input() {
  if [[ -n "$APKTOOL_PROJECT_DIR" ]]; then
    mkdir -p "$OUTPUT_DIR" "$(dirname "$OUT_APK")"
    rebuild_apktool_project "$APKTOOL_PROJECT_DIR" "$OUT_APK"
    ensure_fotok_patcher
    verify_build_output "$OUT_APK"
    return 0
  fi

  if [[ -n "$INPUT_APK" ]]; then
    mkdir -p "$(dirname "$OUT_APK")"
    ensure_fotok_patcher
    if [[ "$FAST_APP_PATCH" -eq 1 ]]; then
      patch_apk_fast_app "$INPUT_APK" "$OUT_APK"
    else
      patch_apk "$INPUT_APK" "$OUT_APK"
    fi
    if [[ "$FOTOK_PATCH_MANIFEST" -eq 1 || -n "$APP_LABEL_OVERRIDE" ]]; then
      if base_manifest_was_patched_in_code; then
        log "Base manifest already patched before signing"
        verify_build_output "$OUT_APK"
        return 0
      fi
      local manifest_patched_apk="${TMP_ROOT}/single-manifest-patched.apk"
      if patch_base_manifest "$OUT_APK" "$manifest_patched_apk" "$APP_LABEL_OVERRIDE"; then
        mv "$manifest_patched_apk" "$OUT_APK"
        log "Patched base manifest for FoTok settings Activity"
      else
        echo "Failed to patch base manifest in APK" >&2
        return 1
      fi
    fi
    verify_build_output "$OUT_APK"
    return 0
  fi

  if [[ -z "$INPUT_XAPK" && -z "$INPUT_XAPK_DIR" ]]; then
    echo "No input apk/xapk. Set --input-apk, --input-xapk, --input-xapk-dir, or APKEEP_CMD."
    return 1
  fi

  ensure_fotok_patcher

  local staging
  staging="$(mktemp -d -p "$TMP_ROOT" xapk-XXXXX)"
  mkdir -p "$OUTPUT_DIR"
  stage_xapk_contents "$staging"

  local job_failed=0
  if [[ "$DEV_CACHE" -eq 1 ]]; then
    ensure_cache_fingerprints
  fi
  local running_jobs=0

  while IFS= read -r -d '' apk; do
    (
      process_xapk_apk "$apk"
    ) &
    running_jobs=$((running_jobs + 1))
    
    # Limit parallel APK jobs unless XAPK_JOBS=0/unlimited was requested explicitly.
    if (( XAPK_JOBS > 0 && running_jobs >= XAPK_JOBS )); then
      if ! wait -n; then
        job_failed=1
      fi
      running_jobs=$((running_jobs - 1))
    fi
  done < <(find "$staging" -type f -name '*.apk' -print0)
  
  while (( running_jobs > 0 )); do
    if ! wait -n; then
      job_failed=1
    fi
    running_jobs=$((running_jobs - 1))
  done
  
  if [[ "$job_failed" -ne 0 ]]; then
    echo "One or more split APK patch/sign operations failed." >&2
    return 1
  fi
  local found=1

  if base_manifest_was_patched_in_code; then
    log "Base manifest already patched before signing"
  else
    patch_base_manifest_cached "${staging}/${PACKAGE_NAME}.apk"
  fi

  if [[ "$found" -eq 0 ]]; then
    echo "No arm64 APKs found inside XAPK (need lib/$ABI or classes*.dex)." >&2
  fi

  local out_xapk_path="$OUT_XAPK"
  if [[ "$out_xapk_path" != /* ]]; then
    out_xapk_path="$PWD/$out_xapk_path"
  fi
  mkdir -p "$(dirname "$out_xapk_path")"
  "$FOTOK_PATCHER_BIN" pack-zip-dir --dir "$staging" --out "$out_xapk_path"
  verify_build_output "$out_xapk_path"
  print_cache_summary
}

publish_package() (
  local destination staged
  # Keep intermediate files (including the manifest marker) private to this build.
  TMP_ROOT="$(mktemp -d -p "$TMP_ROOT" package-XXXXXXXX)"
  local publish_dir=""
  trap 'rm -rf -- "$TMP_ROOT"; if [[ -n "$publish_dir" ]]; then rm -rf -- "$publish_dir"; fi' EXIT
  if [[ -n "$APKTOOL_PROJECT_DIR" || -n "$INPUT_APK" ]]; then
    destination="$OUT_APK"
    staged="$TMP_ROOT/$(basename "$destination")"
    OUT_APK="$staged"
  else
    destination="$OUT_XAPK"
    staged="$TMP_ROOT/$(basename "$destination")"
    OUT_XAPK="$staged"
  fi

  process_input
  # The work directory may live on a different filesystem from the download.
  local parent
  parent="$(dirname "$destination")"
  mkdir -p -- "$parent"
  publish_dir="$(mktemp -d -p "$parent" .fotok-package-XXXXXXXX)"
  mv -- "$staged" "$publish_dir/package"
  mv -fT -- "$publish_dir/package" "$destination"
  log "Done: $destination"
)

main() {
  maybe_reexec_low_priority "$@"

  SCRIPT_START_TS="$(date +%s)"
  mkdir -p "$WORKDIR" "$OUTPUT_DIR" "$TMP_ROOT"
  log "Build limits: XAPK_JOBS=$XAPK_JOBS DEX_JOBS=$DEX_JOBS SMALI_JOBS=$SMALI_JOBS SMALI_JAVA_OPTS=$SMALI_JAVA_OPTS BRIDGE_SMALI_JOBS=$BRIDGE_SMALI_JOBS BRIDGE_SMALI_JAVA_OPTS=$BRIDGE_SMALI_JAVA_OPTS low_priority=$BUILD_LOW_PRIORITY fotok_obfuscation=$FOTOK_OBFUSCATE_FUNCTIONS keep_original_v1=$KEEP_ORIGINAL_V1_SIGNATURE"

  validate_secondary_library
  if [[ -n "$APKTOOL_PROJECT_DIR" ]]; then
    publish_package
    return 0
  fi

  CACHE_STATS_FILE="${TMP_ROOT}/cache-stats-$$"
  rm -f "$CACHE_STATS_FILE"

  if [[ -z "$INPUT_APK" && -z "$INPUT_XAPK" && -z "$INPUT_XAPK_DIR" ]]; then
    fetch_with_apkeep
  fi

  build_so
  publish_package
}

if [[ "${BASH_SOURCE[0]}" == "$0" ]]; then
  main "${ORIGINAL_ARGS[@]}"
fi
