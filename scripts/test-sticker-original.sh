#!/usr/bin/env bash
# Test source-photo selection on Android without installing or modifying TikTok.
set -euo pipefail
project_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$project_dir"
device_serial="${1:?Usage: scripts/test-sticker-original.sh ADB_SERIAL}"
source "$project_dir/scripts/android-test-tools.sh"
test_dir="$(mktemp -d "$project_dir/work/sticker-original-test.XXXXXX")"
remote_dir="/data/local/tmp/fotok-sticker-original-$$"
cleanup() {
  adb -s "$device_serial" shell rm -rf "$remote_dir" >/dev/null 2>&1 || true
  rm -rf "$test_dir"
}
trap cleanup EXIT
mkdir -p "$test_dir/classes" "$test_dir/dex"
javac --release 8 -Xlint:-options -cp "$android_jar" -d "$test_dir/classes" \
  android/java/dev/fotok/bridge/FoTokStickerOriginal.java \
  tests/fixtures/sticker_original/dev/fotok/bridge/StickerOriginalRuntimeTest.java
jar cf "$test_dir/test.jar" -C "$test_dir/classes" .
"$d8_bin" --lib "$android_jar" --min-api 23 --output "$test_dir/dex" "$test_dir/test.jar"
adb -s "$device_serial" shell mkdir -p "$remote_dir"
adb -s "$device_serial" push "$test_dir/dex/classes.dex" "$remote_dir/test.dex" >/dev/null
adb -s "$device_serial" shell \
  "CLASSPATH=$remote_dir/test.dex app_process /system/bin dev.fotok.bridge.StickerOriginalRuntimeTest"
