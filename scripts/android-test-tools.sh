# Shared by the Android device tests after their working directory is set.
sdk_root="${ANDROID_HOME:-${ANDROID_SDK_ROOT:-$HOME/Android/Sdk}}"
if [[ -z "${ANDROID_HOME:-}${ANDROID_SDK_ROOT:-}" && ! -d "$sdk_root" ]]; then
  sdk_root="$HOME/Library/Android/sdk"
fi

latest_sdk_file() {
  local candidate
  for candidate in "$@"; do
    [[ ! -f "$candidate" ]] || printf '%s\n' "$candidate"
  done | sort -V | tail -n 1
}

android_jar="${ANDROID_JAR:-$(latest_sdk_file "$sdk_root"/platforms/android-*/android.jar)}"
d8_bin="${D8_BIN:-$(latest_sdk_file "$sdk_root"/build-tools/*/d8)}"
d8_bin="${d8_bin:-$(command -v d8 || true)}"
if [[ ! -f "$android_jar" || ! -x "$d8_bin" ]]; then
  echo "Set ANDROID_HOME to an installed SDK, or set ANDROID_JAR and D8_BIN." >&2
  exit 1
fi
test_tmp_root="${TMP_ROOT:-${WORKDIR:-$project_dir/build}/tmp}"
mkdir -p -- "$test_tmp_root"
