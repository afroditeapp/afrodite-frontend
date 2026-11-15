
# Default rule
default:
	exit 0

fmt:
	find . \
	-type f \
	-name "*.dart" \
	! -name "*.g.dart" \
	! -name "*.freezed.dart" \
	! -path "./test_bundle.dart" \
	! -path "./packages/api_client/*" \
	! -path "./lib/l10n/*" \
	! -path "*/.dart_tool/*" \
	| \
	xargs dart format \
	--show none \
	--page-width 100

check-fmt:
	find . \
	-type f \
	-name "*.dart" \
	! -name "*.g.dart" \
	! -name "*.freezed.dart" \
	! -path "./test_bundle.dart" \
	! -path "./packages/api_client/*" \
	! -path "./lib/l10n/*" \
	! -path "*/.dart_tool/*" \
	| \
	xargs dart format \
	--show changed \
	--page-width 100 \
	--summary none \
	--output none \
	--set-exit-if-changed

.PHONY: test
test:
	flutter test
	cd packages/database_model && flutter test
	cd packages/database_account && flutter test
	cd packages/utils && flutter test

spell-check:
	cspell --config cspell.jsonc --gitignore .

create-placeholder-config-services:
	test -f lib/config_services.dart || cp tools/config_services_placeholder.dart.txt lib/config_services.dart

update-api-bindings:
	openapi-generator-cli generate \
	-i http://localhost:3001/api-doc/app_api.json \
	-g dart \
	-o packages/api_client \
	--global-property apiTests=false,modelTests=false,apiDocs=false,modelDocs=false \
	--additional-properties=enumUnknownDefaultCase=true

update-freezed-code:
	icegen --code-dir lib/model/freezed

update-drift-code-account:
	cd packages/database_account && dart run build_runner build
update-drift-code-cache:
	cd packages/database_cache && dart run build_runner build
update-drift-code-common:
	cd packages/database_common && dart run build_runner build

update-translations:
	xml2arb --input-dir translations/app/src/main/res --output-dir lib/l10n --arb-file-name-template app_en.arb
	flutter gen-l10n

update-app-icon:
	dart run flutter_launcher_icons
	./tools/generate_web_icons.sh

update-native-utils-ffi-code:
	cd packages/native_utils_ffi && dart run tool/ffigen.dart

update-licenses-for-native-utils:
	cd packages/native_utils_ffi/rust_utils && cargo about generate --threshold 1.0 --fail -o ../LICENSE about.hbs

watch-translations:
	fswatch -o -e Updated translations/app/src/main/res | xargs -n1 -I{} make update-translations

watch-translations-linux:
	fswatch -m poll_monitor -o -e Updated translations/app/src/main/res/values/strings.xml | xargs -n1 -I{} make update-translations

watch-freezed-code:
	fswatch -o -e Updated lib/model/freezed | xargs -n1 -I{} make update-freezed-code

WEB_DEPENDENCIES = web/drift_worker.js web/sqlite3.wasm web/native_push.js web/native_push_sw.js web/zxing.js
RUST_UTILS = packages/native_utils_ffi/rust_utils

WEB_HOSTNAME ?= localhost

.PHONY: run-docker-dev run-web-dev prepare-web
run-docker-dev:
	docker build -t afrodite-frontend:dev \
		--build-arg FLUTTER_VERSION="$$(awk -F"'" '/^  flutter: / {print $$2; exit}' pubspec.yaml)" \
		--build-arg RUST_VERSION="$$(awk -F'"' '/^channel = / {print $$2; exit}' $(RUST_UTILS)/rust-toolchain.toml)" \
		--build-arg DEV_UID="$$(id -u)" --build-arg DEV_GID="$$(id -g)" - < Dockerfile
	docker run --rm --init -i $$(if test -t 0; then echo -t; fi) \
		-p 127.0.0.1:51758:51758 \
		-v "$$(pwd):/workspace" -v "afrodite-frontend-dev-$$(id -u):/cache" \
		afrodite-frontend:dev

run-web-dev: prepare-web
	flutter run -d web-server --web-hostname $(WEB_HOSTNAME) --web-port 51758

prepare-web: create-placeholder-config-services $(WEB_DEPENDENCIES) web/rust_utils_bg.wasm

web/drift_worker.js web/sqlite3.wasm: url = https://github.com/simolus3/drift/releases/download/drift-2.35.3/$(@F)
web/native_push.js web/native_push_sw.js: url = https://github.com/jutuon/native_push/raw/bfca64a9dbb4c1a20ce2cbf875f9a12fbbe9ccd8/example/web/$(@F)
web/zxing.js: url = https://unpkg.com/@zxing/library@0.23.0

web/drift_worker.js: sha256 = a54b81412d4c4ab56653bb9e4c02912b0820bb37e2bba00722ddef4d78083d4a
web/sqlite3.wasm: sha256 = efd308be92a34f3aa15f289a37f213b0230fd80888a1364326ee29579d892d37
web/native_push.js: sha256 = e08271405ce742745ef21839f93f80124d4aca2b52aa1ededb4633f59882e046
web/native_push_sw.js: sha256 = ab219aa12c9551b7d30c2118f372439ee2e69bab5de484170a4a18a5cda47e56
web/zxing.js: sha256 = 3ede94153fb0c5b67a12d7adff6decd827c2b22714fdc6faecf27a8f20937ea6

$(WEB_DEPENDENCIES): Makefile
	@set -e; tmp=$$(mktemp "$@.XXXXXX"); \
	trap 'rm -f "$$tmp"' EXIT; \
	curl -fL "$(url)" -o "$$tmp"; \
	echo "$(sha256)  $$tmp" | shasum -a 256 -c; \
	chmod 644 "$$tmp"; \
	mv "$$tmp" "$@"

remove-and-download-drift-web-dependencies:
	$(MAKE) -B web/drift_worker.js web/sqlite3.wasm

remove-and-download-native-push-web-dependencies:
	$(MAKE) -B web/native_push.js web/native_push_sw.js

remove-and-download-mobile-scanner-web-dependencies:
	$(MAKE) -B web/zxing.js

web/rust_utils.js: Makefile $(addprefix $(RUST_UTILS)/,Cargo.toml Cargo.lock rust-toolchain.toml) \
		$(shell find $(RUST_UTILS)/src)
	$(MAKE) build-rust-utils-for-web

# wasm-pack produces both files in one build.
web/rust_utils_bg.wasm: | web/rust_utils.js
	test -f $@ || $(MAKE) build-rust-utils-for-web

build-rust-utils-for-web:
	cd $(RUST_UTILS) && wasm-pack build --target web --no-typescript --no-pack --out-dir target/pkg --release
	cp $(RUST_UTILS)/target/pkg/rust_utils_bg.wasm web
	cp $(RUST_UTILS)/target/pkg/rust_utils.js web

build-android-release:
	flutter build apk --release --dart-define=GIT_COMMIT_ID=`git rev-parse --short HEAD`

build-android-release-aab:
	flutter build appbundle --release --dart-define=GIT_COMMIT_ID=`git rev-parse --short HEAD`

build-ios-release:
	flutter build ios --release --dart-define=GIT_COMMIT_ID=`git rev-parse --short HEAD`

build-web-release:
	make _build-web BUILD_ARGS="--release --dart-define=GIT_COMMIT_ID=`git rev-parse --short HEAD`" OUTPUT=web-release.tar.gz

build-web-profile:
	make _build-web BUILD_ARGS="--profile" OUTPUT=web-profile.tar.gz BUILD_TIME=`date +%s`

build-web-debug:
	make _build-web BUILD_ARGS="--debug" OUTPUT=web-debug.tar.gz BUILD_TIME=`date +%s`

_build-web: APP_VERSION := $(shell grep -m1 ^version: pubspec.yaml | cut -d' ' -f2 | tr '+' '_')
_build-web: APP_VERSION := $(if $(BUILD_TIME),$(APP_VERSION)_$(BUILD_TIME),$(APP_VERSION))
_build-web:
ifndef BUILD_ARGS
	$(error BUILD_ARGS is not set)
endif
ifndef OUTPUT
	$(error OUTPUT is not set)
endif
	mkdir -p build
	rm -rf build/tmp
	mkdir build/tmp
	flutter build web $(BUILD_ARGS) --pwa-strategy none --base-href=/app/$(APP_VERSION)/
	cp -r build/web build/tmp/$(APP_VERSION)
	find build/tmp -type f ! -name "*.png" | xargs -n 1 -P 0 gzip -9
	cd build/tmp && tar --owner=0 --group=0 -czf ../$(OUTPUT) $(APP_VERSION)
	@echo "Packaged build/$(OUTPUT)"

clean:
	flutter clean
	cd packages/database && flutter clean
	cd packages/database_account && flutter clean
	cd packages/database_cache && flutter clean
	cd packages/database_common && flutter clean
	cd packages/database_converter && flutter clean
	cd packages/database_model && flutter clean
	cd packages/database_provider && flutter clean
	cd packages/database_provider_native && flutter clean
	cd packages/database_provider_web && flutter clean
	cd packages/database_utils && flutter clean
	cd packages/api_client && flutter clean
	cd packages/utils && flutter clean
	cd packages/native_utils && flutter clean
	cd packages/native_utils_common && flutter clean
	cd packages/native_utils_web && flutter clean
	cd packages/native_utils_ffi && flutter clean
	rm -rf packages/native_utils_ffi/android/.cxx
	cd packages/native_utils_ffi/rust_utils && cargo clean
	rm -rf android/app/.cxx

code-stats:
	@/bin/echo -n "Lines:"
	@find \
	lib \
	packages/database \
	packages/database_account \
	packages/database_cache \
	packages/database_common \
	packages/database_converter \
	packages/database_model \
	packages/database_provider \
	packages/database_provider_native \
	packages/database_provider_web \
	packages/database_utils \
	packages/utils \
	packages/native_utils \
	packages/native_utils_common \
	packages/native_utils_web \
	packages/native_utils_ffi/rust_utils/src \
	packages/native_utils_ffi/lib \
	'(' \
	-name '*.dart' \
	-or \
	-name '*.rs' \
	')' \
	-and \
	! -name '*.g.dart' \
	-and \
	! -name 'native_utils_ffi_generated.dart' \
	-and \
	! -name '*.freezed.dart' | xargs wc -l | tail -n 1
	@echo "\nCommits:   `git rev-list --count HEAD` total"
