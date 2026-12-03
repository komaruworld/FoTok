#!/usr/bin/env bash
# Execute the bubble bridge and patched stock catalogue methods on Android.
set -euo pipefail

project_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$project_dir"
device_serial="${1:?Usage: scripts/test-bubbles.sh ADB_SERIAL}"
source "$project_dir/scripts/android-test-tools.sh"
test_dir="$(mktemp -d "$project_dir/work/bubbles-test.XXXXXX")"
remote_dir="/data/local/tmp/fotok-bubbles-test-$$"
adb_command=(adb -s "$device_serial")
cleanup() {
  "${adb_command[@]}" shell rm -rf "$remote_dir" >/dev/null 2>&1 || true
  rm -rf "$test_dir"
}
trap cleanup EXIT

cargo build --locked --bin fotok
mkdir -p "$test_dir/classes" "$test_dir/dex" "$test_dir/tree/smali"
mapfile -t test_sources < <(rg --files tests/fixtures/bubbles/runtime -g '*.java')
javac --release 8 -Xlint:-options -cp "$android_jar" -d "$test_dir/classes" "${test_sources[@]}"
jar cf "$test_dir/test.jar" -C "$test_dir/classes" .
"$d8_bin" --lib "$android_jar" --min-api 23 --output "$test_dir/dex" "$test_dir/test.jar"

cp tests/fixtures/bubbles/48.0.4/Catalog.smali "$test_dir/tree/smali/Catalog.smali"

cp tests/fixtures/bubbles/48.0.4/Category.smali "$test_dir/tree/smali/Category.smali"
FOTOK_CLASS_PROFILE=compat/48.0.4.json target/debug/fotok patch --dir "$test_dir/tree" --dynamic-feature
cp android/smali/dev/fotok/bridge/messages/FoTokBubbles.smali "$test_dir/tree/smali/FoTokBubbles.smali"
target/debug/fotok assemble-smali "$test_dir/tree/smali" --out "$test_dir/bridge.dex"
"${adb_command[@]}" shell mkdir -p "$remote_dir"
"${adb_command[@]}" push "$test_dir/dex/classes.dex" "$remote_dir/test.dex" >/dev/null
"${adb_command[@]}" push "$test_dir/bridge.dex" "$remote_dir/bridge.dex" >/dev/null
"${adb_command[@]}" shell \
  "CLASSPATH=$remote_dir/test.dex:$remote_dir/bridge.dex app_process /system/bin dev.fotok.bridge.BubblesRuntimeTest"
