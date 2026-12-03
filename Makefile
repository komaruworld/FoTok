.PHONY: so host android-arm64 android-armv7 android-x86_64 android-all dev-xapk verify-xapk jadx-snapshot test clean-dist clean-build-cache

so: host

host:
	cargo build --locked --release --lib --no-default-features

android-arm64:
	./scripts/build-android.sh arm64-v8a

android-armv7:
	./scripts/build-android.sh armeabi-v7a

android-x86_64:
	./scripts/build-android.sh x86_64

android-all:
	./scripts/build-android.sh all

dev-xapk:
	BUILD_LOW_PRIORITY="$${BUILD_LOW_PRIORITY:-1}" APKEEP_CHECK_UPDATE="$${APKEEP_CHECK_UPDATE:-1}" \
	cargo run --locked --release -- build --dev-cache --out-xapk "$${OUT_XAPK:-work/output/com.zhiliaoapp.musically-fotok-arm64.xapk}" $${BUILD_FLAGS:-}

verify-xapk:
	cargo run --release -- verify-build --package "$${XAPK:-work/output/com.zhiliaoapp.musically-fotok-arm64.xapk}" --package-name "$${PACKAGE_NAME:-com.zhiliaoapp.musically}" --abi "$${ABI:-arm64-v8a}"

jadx-snapshot:
	./scripts/jadx-snapshot.sh --input "$${INPUT:-work/orig-xapk}" --out "$${OUT:-../ttdump}" --version "$${VERSION:-unknown}" --source "$${SOURCE:-apkeep}" $${JADX_SNAPSHOT_FLAGS:-}

test:
	cargo test

clean-dist:
	rm -rf dist

clean-build-cache:
	rm -rf work/cache/xapk-build
