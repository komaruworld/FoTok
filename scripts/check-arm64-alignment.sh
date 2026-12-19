#!/usr/bin/env bash
set -euo pipefail

library="${1:?expected an arm64 shared library}"
readelf="${2:-llvm-readelf}"

if [[ ! -s "$library" ]] || ! "$readelf" -lW --elf-output-style=JSON "$library" |
  jq -e '
    [.[].ProgramHeaders[].ProgramHeader | select(.Type.Name == "PT_LOAD")]
    | length > 0 and all(.[];
        .Alignment >= 16384 and (.Offset % 16384 == .VirtualAddress % 16384))
  ' >/dev/null; then
  echo "$library: expected PT_LOAD segments with p_align >= 16384 and matching p_offset and p_vaddr modulo 16384" >&2
  exit 1
fi
