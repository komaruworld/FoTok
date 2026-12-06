#!/usr/bin/env bash
# Compile the OTA sources for inclusion in the base APK.
set -euo pipefail

project_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
output="${1:?Usage: scripts/build-ota-dex.sh OUT.dex [CACHE_DIR]}"
cache_dir="${2:-}"
source "$project_dir/scripts/android-test-tools.sh"

public_key="${FOTOK_OTA_PUBLIC_KEY:-}"
build_order="${FOTOK_OTA_BUILD_ORDER:-0}"
if [[ ! "$public_key" =~ ^[A-Za-z0-9+/]*={0,2}$ ]]; then
  echo "FOTOK_OTA_PUBLIC_KEY must contain a base64-encoded DER public key." >&2
  exit 1
fi
if [[ ! "$build_order" =~ ^(0|[1-9][0-9]{0,18})$ ]] ||
    [[ "${#build_order}" -eq 19 && "$build_order" > 9223372036854775807 ]]; then
  echo "FOTOK_OTA_BUILD_ORDER must be a nonnegative decimal integer in the Java long range." >&2
  exit 1
fi

source_dir="$project_dir/android/java/dev/fotok/bridge"
shopt -s nullglob
sources=("$source_dir"/FoTokUpdates*.java "$source_dir"/FoTokOta*.java)
if (( ${#sources[@]} == 0 )); then
  echo "No FoTok OTA Java sources found." >&2
  exit 1
fi

if [[ -n "$cache_dir" ]]; then
  fingerprint="$({
    printf '%s\n' "$public_key" "$build_order"
    sha256sum "${BASH_SOURCE[0]}" "$android_jar" "$d8_bin" \
      "$source_dir/FoTokLanguage.java" \
      "$project_dir/android/smali/dev/fotok/bridge/settings/FoTokUi.smali" \
      "$project_dir/android/smali/dev/fotok/bridge/appearance/colors/FoTokAccent.smali" \
      "${sources[@]}"
    javac -version 2>&1
    "$d8_bin" --version
  } | sha256sum | cut -d ' ' -f 1)"
  cached_dex="$cache_dir/$fingerprint.dex"
  if [[ -f "$cached_dex" ]]; then
    cp -- "$cached_dex" "$output"
    exit 0
  fi
fi

work_dir="$(mktemp -d "$test_tmp_root/ota-dex.XXXXXX")"
trap 'rm -rf -- "$work_dir"' EXIT
mkdir -p "$work_dir/src" "$work_dir/classes" "$work_dir/dex"
mkdir -p "$work_dir/stubs/dev/fotok/bridge"
# javac needs declarations for the settings helpers already shipped in the bridge DEX.
cat > "$work_dir/stubs/dev/fotok/bridge/FoTokUi.java" <<'JAVA'
package dev.fotok.bridge;

import android.app.Activity;
import android.content.Context;
import android.graphics.drawable.GradientDrawable;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;

public final class FoTokUi {
  public static native boolean isDarkMode(Context context);
  public static native int dp(Context context, int value);
  public static native int getBgColor(boolean dark);
  public static native GradientDrawable cardBackground(Context context, boolean dark);
  public static native int getTextPrimaryColor(boolean dark);
  public static native int getTextSecondaryColor(boolean dark);
  public static native int getAccentColor(boolean dark);
  public static native View toolbar(Activity activity, boolean dark);
  public static native View divider(Context context, boolean dark);
  public static native void styleCard(Context context, LinearLayout card, boolean dark);
  public static native void styleInteractiveRow(Context context, View row);
  public static native void addGap(Context context, LinearLayout container, int size);
  public static native TextView text(Context context, String text, int size, int color, int weight);
  public static native View actionRow(Context context, String title, String subtitle,
      View.OnClickListener listener, boolean dark);
}
JAVA
cat > "$work_dir/stubs/dev/fotok/bridge/FoTokAccent.java" <<'JAVA'
package dev.fotok.bridge;

import android.content.Context;

public final class FoTokAccent {
  public static native int resolveInterface(Context context);
}
JAVA
compile_sources=()
for source_file in "${sources[@]}"; do
  generated_source="$work_dir/src/${source_file##*/}"
  sed -e "s|__FOTOK_OTA_PUBLIC_KEY__|$public_key|g" \
      -e "s|__FOTOK_OTA_BUILD_ORDER__|$build_order|g" \
      "$source_file" > "$generated_source"
  compile_sources+=("$generated_source")
done
javac --release 8 -Xlint:-options -implicit:none \
  -sourcepath "$project_dir/android/java:$work_dir/stubs" \
  -cp "$android_jar" -d "$work_dir/classes" "${compile_sources[@]}"
jar cf "$work_dir/ota.jar" -C "$work_dir/classes" .
"$d8_bin" --lib "$android_jar" --min-api 23 --output "$work_dir/dex" "$work_dir/ota.jar"
if [[ ! -s "$work_dir/dex/classes.dex" || -e "$work_dir/dex/classes2.dex" ]]; then
  echo "FoTok OTA compilation must produce one DEX file." >&2
  exit 1
fi

if [[ -n "$cache_dir" ]]; then
  mkdir -p -- "$cache_dir"
  cache_tmp="$(mktemp "$cache_dir/.ota-dex.XXXXXX")"
  trap 'rm -rf -- "$work_dir"; rm -f -- "$cache_tmp"' EXIT
  cp -- "$work_dir/dex/classes.dex" "$cache_tmp"
  mv -f -- "$cache_tmp" "$cached_dex"
fi
cp -- "$work_dir/dex/classes.dex" "$output"
