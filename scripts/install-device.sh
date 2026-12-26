#!/usr/bin/env bash
# Build a signed release of the app and install it on a connected iPhone or iPad.
#
# Usage: DEVELOPMENT_TEAM=<team id> [DEVICE=<udid>] scripts/install-device.sh
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
DERIVED="$ROOT/build/DerivedData"
FRAMEWORK="$ROOT/ios/AnkiKit/Frameworks/AnkiBridgeFFI.xcframework"
PROTOS="$ROOT/ios/AnkiKit/Sources/AnkiKit/Generated/Protos"

: "${DEVELOPMENT_TEAM:?Set DEVELOPMENT_TEAM to your Apple team ID (Xcode > Settings > Accounts)}"
export DEVELOPMENT_TEAM

if [[ ! -d "$FRAMEWORK" || ! -d "$PROTOS" ]]; then
  echo "Generated files are missing. Run scripts/bootstrap.sh first." >&2
  exit 1
fi

if [[ -z "${DEVICE:-}" ]]; then
  devices="$(mktemp)"
  trap 'rm -f "$devices"' EXIT
  xcrun devicectl list devices --json-output "$devices" >/dev/null
  DEVICE="$(python3 - "$devices" <<'PY'
import json, sys

devices = [
    d for d in json.load(open(sys.argv[1]))["result"]["devices"]
    if d["hardwareProperties"].get("platform") == "iOS"
    and d["hardwareProperties"].get("reality") == "physical"
    and d["connectionProperties"].get("tunnelState") != "unavailable"
]
if not devices:
    sys.exit("No iPhone or iPad found. Connect and unlock it, then try again.")
if len(devices) > 1:
    names = "\n".join(f'  {d["hardwareProperties"]["udid"]}  {d["deviceProperties"]["name"]}' for d in devices)
    sys.exit(f"Several devices found. Choose one with DEVICE=<udid>:\n{names}")
print(devices[0]["hardwareProperties"]["udid"])
PY
)"
fi

echo "==> xcodegen"
(cd "$ROOT/ios" && xcodegen generate --quiet)

echo "==> build"
xcodebuild -quiet \
  -project "$ROOT/ios/AnkiOS.xcodeproj" \
  -scheme AnkiOS \
  -configuration Release \
  -destination "id=$DEVICE" \
  -derivedDataPath "$DERIVED" \
  -allowProvisioningUpdates \
  -allowProvisioningDeviceRegistration \
  build

echo "==> install"
xcrun devicectl device install app --device "$DEVICE" \
  "$DERIVED/Build/Products/Release-iphoneos/AnkiOS.app"
