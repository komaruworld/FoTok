# Shared by build.sh and Make after the caller sets SO_SOURCE_DIR and CLI options.
PACKAGE_NAME="${PACKAGE_NAME:-com.zhiliaoapp.musically}"
WORKDIR="${WORKDIR:-$SO_SOURCE_DIR/build}"
TMP_ROOT="${TMP_ROOT:-$WORKDIR/tmp}"
APKEEP_OUTPUT_DIR="${APKEEP_OUTPUT_DIR:-$WORKDIR/cache/apkeep}"
BUILD_CACHE_DIR="${BUILD_CACHE_DIR:-$WORKDIR/cache/xapk-build}"
OUTPUT_DIR="${OUTPUT_DIR:-$SO_SOURCE_DIR/dist}"
OUT_APK="${OUT_APK:-$OUTPUT_DIR/$PACKAGE_NAME-fotok-arm64.apk}"
OUT_XAPK="${OUT_XAPK:-$OUTPUT_DIR/$PACKAGE_NAME-fotok-arm64.xapk}"
