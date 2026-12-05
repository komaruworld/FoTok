#!/usr/bin/env bash
# Run OTA signature and route checks on the host JDK.
set -euo pipefail

project_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$project_dir/scripts/android-test-tools.sh"
test_dir="$(mktemp -d "$test_tmp_root/ota-client-test.XXXXXX")"
trap 'rm -rf "$test_dir"' EXIT

javac --release 8 -Xlint:all,-options -cp "$android_jar" -d "$test_dir" \
  "$project_dir/android/java/dev/fotok/bridge/FoTokOtaClient.java" \
  "$project_dir/tests/fixtures/ota/java/dev/fotok/bridge/OtaClientTest.java"
java -cp "$test_dir:$android_jar" dev.fotok.bridge.OtaClientTest
