.PHONY: so host android-arm64 android-armv7 android-x86_64 android-all dev-xapk verify-xapk jadx-snapshot test clean-dist clean-build-cache

load_build_paths = SO_SOURCE_DIR="$$PWD"; . ./scripts/build-paths.sh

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
	cargo run --locked --release -- build --dev-cache $${BUILD_FLAGS:-}

verify-xapk:
	@$(load_build_paths) && \
	cargo run --locked --release -- verify-build --package "$${XAPK:-$$OUT_XAPK}" --package-name "$$PACKAGE_NAME" --abi "$${ABI:-arm64-v8a}"

jadx-snapshot:
	./scripts/jadx-snapshot.sh --version "$${VERSION:-unknown}" --source "$${SOURCE:-apkeep}" $${JADX_SNAPSHOT_FLAGS:-}

test:
	cargo test

clean-dist:
	rm -rf dist

clean-build-cache:
	@$(load_build_paths) && \
	if [ -d "$$BUILD_CACHE_DIR" ]; then \
		if git -C "$$BUILD_CACHE_DIR" ls-files --error-unmatch -- . >/dev/null 2>&1; then \
			echo "Cache directory contains tracked files: $$BUILD_CACHE_DIR" >&2; exit 1; \
		fi; \
		for store in apks bridge-dex dex dex-plans smali unpacked; do \
			rm -rf -- "$$BUILD_CACHE_DIR/$$store" || exit 1; \
		done; \
		rmdir --ignore-fail-on-non-empty -- "$$BUILD_CACHE_DIR"; \
	fi
