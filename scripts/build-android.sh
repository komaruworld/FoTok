#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ABI="${1:-arm64-v8a}"

find_newest_ndk_dir() {
  local sdk_dir="$1"
  [[ -d "$sdk_dir/ndk" ]] || return 1

  local candidate
  candidate="$(find "$sdk_dir/ndk" -mindepth 1 -maxdepth 1 -type d | sort -V | tail -n1)"
  [[ -n "$candidate" && -f "$candidate/source.properties" ]] || return 1
  printf '%s\n' "$candidate"
}

ndk_root_from_ndk_build() {
  local ndk_build="$1"
  local dir
  dir="$(cd "$(dirname "$ndk_build")" && pwd)"

  if [[ -f "$dir/source.properties" ]]; then
    printf '%s\n' "$dir"
    return 0
  fi

  if [[ "$(basename "$dir")" == "build" && -f "$(dirname "$dir")/source.properties" ]]; then
    dirname "$dir"
    return 0
  fi

  return 1
}

detect_ndk_home() {
  local candidate

  if [[ -n "${ANDROID_NDK_HOME:-}" && -d "$ANDROID_NDK_HOME" ]]; then
    printf '%s\n' "$ANDROID_NDK_HOME"
    return 0
  fi

  for candidate in "${ANDROID_HOME:-}" "${ANDROID_SDK_ROOT:-}" "$HOME/Android/Sdk" "$HOME/Library/Android/sdk"; do
    if [[ -n "$candidate" ]] && found="$(find_newest_ndk_dir "$candidate")"; then
      printf '%s\n' "$found"
      return 0
    fi
    if [[ -n "$candidate" && -d "$candidate/ndk-bundle" ]]; then
      printf '%s\n' "$candidate/ndk-bundle"
      return 0
    fi
  done

  if command -v ndk-build >/dev/null 2>&1; then
    ndk_root_from_ndk_build "$(command -v ndk-build)"
    return $?
  fi

  return 1
}

cargo_command=build
rustc_args=()
case "${ABI}" in
  arm64-v8a)
    TARGET="aarch64-linux-android"
    CARGO_LINKER_ENV="CARGO_TARGET_AARCH64_LINUX_ANDROID_LINKER"
    LINKER_NAME="aarch64-linux-android21-clang"
    # Pass the link argument only to libfotok, preserving Cargo's configured rustflags.
    cargo_command=rustc
    rustc_args=(-- -C link-arg=-Wl,-z,max-page-size=16384)
    ;;
  armeabi-v7a)
    TARGET="armv7-linux-androideabi"
    CARGO_LINKER_ENV="CARGO_TARGET_ARMV7_LINUX_ANDROIDEABI_LINKER"
    LINKER_NAME="armv7a-linux-androideabi21-clang"
    ;;
  x86_64)
    TARGET="x86_64-linux-android"
    CARGO_LINKER_ENV="CARGO_TARGET_X86_64_LINUX_ANDROID_LINKER"
    LINKER_NAME="x86_64-linux-android21-clang"
    ;;
  all)
    "$0" arm64-v8a
    "$0" armeabi-v7a
    "$0" x86_64
    exit 0
    ;;
  *)
    echo "unknown ABI: ${ABI}" >&2
    echo "usage: $0 [arm64-v8a|armeabi-v7a|x86_64|all]" >&2
    exit 2
    ;;
esac

if ! ANDROID_NDK_HOME="$(detect_ndk_home)"; then
  echo "Could not find Android NDK. Set ANDROID_NDK_HOME or install the NDK under Android SDK/ndk." >&2
  exit 1
fi
export ANDROID_NDK_HOME
echo "using Android NDK: ${ANDROID_NDK_HOME}"

linkers=("$ANDROID_NDK_HOME"/toolchains/llvm/prebuilt/*/bin/"$LINKER_NAME")
if [[ ${#linkers[@]} -ne 1 || ! -x "${linkers[0]}" ]]; then
  echo "Expected one executable $LINKER_NAME in the installed NDK host toolchain" >&2
  exit 1
fi

export "${CARGO_LINKER_ENV}=${linkers[0]}"
# Native dependencies, including the OTA decompressor, need the same target as rustc.
cc_target="${TARGET//-/_}"
export "CC_${cc_target}=${linkers[0]}"
toolchain_bin="$(dirname "${linkers[0]}")"
export "AR_${cc_target}=$toolchain_bin/llvm-ar"

cd "${ROOT_DIR}"

if ! rustc --print target-list | grep -x "${TARGET}" >/dev/null; then
  echo "rustc does not know target ${TARGET}" >&2
  exit 1
fi

echo "building libfotok.so for ${ABI} (${TARGET})"
if ! library_path="$(
  cargo "$cargo_command" --locked --release --lib --no-default-features --target "${TARGET}" \
    --message-format=json-render-diagnostics "${rustc_args[@]}" |
    jq -ers 'first(.[] | select(.reason == "compiler-artifact" and .target.name == "fotok")
                       | .filenames[] | select(endswith("/libfotok.so")))'
)"; then
  cat >&2 <<EOF

Build failed. If the error says rust-std is missing for ${TARGET}, install it with rustup:

  rustup target add ${TARGET}

This environment may use distro Rust without rustup. In that case install the matching
prebuilt Rust standard library package for ${TARGET}, or use a rustup toolchain.
EOF
  exit 1
fi

if [[ "$ABI" == arm64-v8a ]]; then
  "$ROOT_DIR/scripts/check-arm64-alignment.sh" "$library_path" "$toolchain_bin/llvm-readelf"
fi

OUT_DIR="${ROOT_DIR}/dist/android/${ABI}"
mkdir -p "${OUT_DIR}"
cp "$library_path" "${OUT_DIR}/libfotok.so"

echo "wrote ${OUT_DIR}/libfotok.so"
file "${OUT_DIR}/libfotok.so" || true
