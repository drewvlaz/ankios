#!/usr/bin/env bash
# Set up sourcekit-lsp for editors other than Xcode. Rerun after adding or removing Swift files.
# Prereqs: scripts/bootstrap.sh, `brew install xcode-build-server`.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
# Kept apart from build/DerivedData so device builds don't replace the simulator flags.
DERIVED="$ROOT/build/lsp"

command -v xcode-build-server >/dev/null || {
  echo "missing: xcode-build-server (brew install xcode-build-server)" >&2
  exit 1
}

cd "$ROOT/ios"
xcodegen generate --quiet

# xcode-build-server reads flags from the build log, so every file has to be compiled.
xcodebuild -quiet \
  -project AnkiOS.xcodeproj \
  -scheme AnkiOS \
  -configuration Debug \
  -destination "generic/platform=iOS Simulator" \
  -derivedDataPath "$DERIVED" \
  ARCHS=arm64 \
  clean build-for-testing

xcode-build-server config -project AnkiOS.xcodeproj -scheme AnkiOS --build_root "$DERIVED"
