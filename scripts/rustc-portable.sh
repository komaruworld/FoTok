#!/usr/bin/env bash
set -euo pipefail

root_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
cargo_dir="${CARGO_HOME:-$HOME/.cargo}"
compiler="$1"
shift
exec "$compiler" "$@" \
  "--remap-path-prefix=$HOME=/home/build" \
  "--remap-path-prefix=$cargo_dir=/cargo" \
  "--remap-path-prefix=$root_dir=/fotok"
