#!/bin/bash
set -eu

cd "$(dirname "$0")"
app="build/Build/Products/Release/Open Mission Control Local.app"

case "${1:-}" in
    --app-only) ;;
    "")
        if ! command -v npx >/dev/null; then
            echo "Install Node.js to package a DMG, or use ./build.sh --app-only." >&2
            exit 1
        fi
        ;;
    *) echo "Usage: ./build.sh [--app-only]" >&2; exit 1 ;;
esac

xcodebuild -project OpenMissionControl.xcodeproj -scheme OpenMissionControl \
    -configuration Release -derivedDataPath ./build build
codesign --verify --deep --strict "$app"
echo "Built $app"

if [ "${1:-}" = "--app-only" ]; then
    exit 0
fi

npx --yes create-dmg "$app" --no-version-in-filename --overwrite --no-code-sign
mv "Open Mission Control Local.dmg" "OpenMissionControlLocal.dmg"
echo "Created OpenMissionControlLocal.dmg"
