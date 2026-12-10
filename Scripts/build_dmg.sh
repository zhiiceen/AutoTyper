#!/usr/bin/env bash
set -euo pipefail

VERSION="${1:-1.0}"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
BUILD_DIR="$ROOT/build"
DIST_DIR="$ROOT/dist"
APP="$BUILD_DIR/AutoTyper.app"
STAGE="$BUILD_DIR/dmg_stage"
DMG="$DIST_DIR/AutoTyper-v${VERSION}.dmg"

rm -rf "$BUILD_DIR"
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources" "$STAGE" "$DIST_DIR"

swift "$ROOT/Scripts/make_icns.swift" "$APP/Contents/Resources/AppIcon.icns"

cat <<PLIST_EOF > "$APP/Contents/Info.plist"
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>CFBundleName</key><string>AutoTyper</string>
    <key>CFBundleDisplayName</key><string>AutoTyper</string>
    <key>CFBundleIdentifier</key><string>com.local.AutoTyper</string>
    <key>CFBundleVersion</key><string>${VERSION}</string>
    <key>CFBundleShortVersionString</key><string>${VERSION}</string>
    <key>CFBundleExecutable</key><string>AutoTyper</string>
    <key>CFBundlePackageType</key><string>APPL</string>
    <key>CFBundleIconFile</key><string>AppIcon</string>
    <key>LSMinimumSystemVersion</key><string>14.0</string>
    <key>NSHighResolutionCapable</key><true/>
</dict>
</plist>
PLIST_EOF

swiftc -O -swift-version 5 -parse-as-library \
  -framework Cocoa -framework SwiftUI -framework QuartzCore \
  -framework ApplicationServices -framework UniformTypeIdentifiers \
  "$ROOT/Sources/AutoTyper.swift" -o "$APP/Contents/MacOS/AutoTyper"

codesign --force --deep --sign - "$APP"

cp -R "$APP" "$STAGE/"
ln -s /Applications "$STAGE/Applications"
rm -f "$DMG"
hdiutil create -volname "AutoTyper ${VERSION}" -srcfolder "$STAGE" -ov -format UDZO "$DMG"

echo "BUILD_DMG_OK: $DMG"
