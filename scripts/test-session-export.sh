#!/usr/bin/env bash
# Run the exporter on Android with synthetic account providers and no app installation.
set -euo pipefail

project_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$project_dir"
device_serial="${1:?Usage: scripts/test-session-export.sh ADB_SERIAL}"
source "$project_dir/scripts/android-test-tools.sh"
test_dir="$(mktemp -d "$project_dir/work/session-export-test.XXXXXX")"
remote_dir="/data/local/tmp/fotok-session-test-$$"
adb_command=(adb -s "$device_serial")
cleanup() {
  "${adb_command[@]}" shell rm -rf "$remote_dir" >/dev/null 2>&1 || true
  rm -rf "$test_dir"
}
trap cleanup EXIT

cargo build --locked --bin fotok
mkdir -p "$test_dir/classes" "$test_dir/dex"
mapfile -t test_sources < <(rg --files tests/fixtures/session_export/java -g '*.java')
javac --release 8 -Xlint:-options -cp "$android_jar" -d "$test_dir/classes" \
  android/java/dev/fotok/bridge/FoTokLanguage.java \
  android/java/dev/fotok/bridge/FoTokJsonText.java \
  android/java/dev/fotok/bridge/FoTokSessionExport.java "${test_sources[@]}"
jar cf "$test_dir/test.jar" -C "$test_dir/classes" .
"$d8_bin" --lib "$android_jar" --min-api 23 --output "$test_dir/dex" "$test_dir/test.jar"
target/debug/fotok assemble-smali tests/fixtures/session_export/smali --out "$test_dir/token.dex"
"${adb_command[@]}" shell mkdir -p "$remote_dir"
"${adb_command[@]}" push "$test_dir/dex/classes.dex" "$remote_dir/test.dex" >/dev/null
"${adb_command[@]}" push "$test_dir/token.dex" "$remote_dir/token.dex" >/dev/null
"${adb_command[@]}" shell \
  "CLASSPATH=$remote_dir/test.dex:$remote_dir/token.dex app_process /system/bin dev.fotok.bridge.SessionExportRuntimeTest"
