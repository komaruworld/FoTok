#!/usr/bin/env bash
set -euo pipefail

project_dir="$(dirname "$(realpath "${BASH_SOURCE[0]}")")/.."
test_dir="$(mktemp -d)"
trap 'rm -rf "$test_dir"' EXIT

javac --release 8 -Xlint:all,-options -d "$test_dir" \
  "$project_dir/android/java/dev/fotok/bridge/FoTokArchiveTask.java" \
  "$project_dir"/tests/archive_queue/*.java
java -ea -cp "$test_dir" dev.fotok.bridge.ArchiveQueueTest
