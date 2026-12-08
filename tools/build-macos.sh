#!/bin/bash
# Usage: tools/build-macos.sh <version>   (e.g. 3.1.0; the release must be tagged v<version>)
# Builds, signs and notarises the app, then writes thesis_checker.dmg and appcast.xml
# to thesis_checker_app/build/dist. Upload both to the v<version> GitHub release.

VERSION="$1"
if [[ ! "$VERSION" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
    echo "Usage: $0 <major.minor.patch>"
    exit 1
fi

REPO_URL="https://github.com/NTU-KhPI-CMPS/thesis_checker"

TEAM_ID="JLF95L7BQ2"
KEYCHAIN_PROFILE="notarytool-password"

APP_NAME="Thesis Checker"
WORKSPACE="macos/Runner.xcworkspace"
SCHEME="Runner"
CONFIGURATION="Release"

# Build & Export Paths
ARCHIVE_PATH="build/macos/Archive/Runner.xcarchive"
EXPORT_PATH="build/macos/ExportedApp"
PLIST_PATH="build/macos/ExportOptions.plist"
DMG_STAGING="build/macos/DMGStaging"
DIST_DIR="build/dist"
DMG_OUTPUT="${DIST_DIR}/thesis_checker.dmg"
APPCAST_OUTPUT="${DIST_DIR}/appcast.xml"
# Swift packages are resolved here by `flutter build macos` (it uses build/macos as derived data)
SOURCE_PACKAGES="build/macos/SourcePackages"
SPARKLE_BIN="${SOURCE_PACKAGES}/artifacts/sparkle/Sparkle/bin"

set -e
cd "$(dirname "$0")/../thesis_checker_app"

echo "🚀 Step 1: Running Flutter build..."
flutter build macos --release --build-name "$VERSION" --build-number "$VERSION"

echo "📦 Step 2: Running Xcode archive..."
xcodebuild -workspace "$WORKSPACE" \
           -scheme "$SCHEME" \
           -configuration "$CONFIGURATION" \
           -archivePath "$ARCHIVE_PATH" \
           -clonedSourcePackagesDirPath "$SOURCE_PACKAGES" \
           -quiet \
           archive

echo "📤 Step 3: Exporting and Signing App Bundle..."
mkdir -p build/macos
cat <<EOF > "$PLIST_PATH"
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>method</key>
    <string>developer-id</string>
    <key>signingStyle</key>
    <string>automatic</string>
    <key>teamID</key>
    <string>${TEAM_ID}</string>
</dict>
</plist>
EOF

xcodebuild -exportArchive \
           -archivePath "$ARCHIVE_PATH" \
           -exportOptionsPlist "$PLIST_PATH" \
           -exportPath "$EXPORT_PATH" \
           -quiet

APP_BUNDLE=$(find "$EXPORT_PATH" -name "*.app" | head -n 1)

if [ -z "$APP_BUNDLE" ]; then
    echo "❌ Error: Could not find the exported .app bundle."
    exit 1
fi

echo "💿 Step 4: Preparing and Creating DMG..."
rm -rf "$DMG_STAGING"
mkdir -p "$DMG_STAGING"
cp -R "$APP_BUNDLE" "$DMG_STAGING/"

rm -rf "$DIST_DIR"
mkdir -p "$DIST_DIR"

create-dmg \
  --volname "$APP_NAME" \
  --background ../tools/dmg-background.png \
  --window-size 660 420 \
  --icon-size 160 \
  --icon "$(basename "$APP_BUNDLE")" 180 170 \
  --app-drop-link 480 170 \
  "$DMG_OUTPUT" \
  "$DMG_STAGING/"

echo "⏳ Step 5: Uploading to Apple for Notarization..."
xcrun notarytool submit "$DMG_OUTPUT" \
    --keychain-profile "$KEYCHAIN_PROFILE" \
    --wait

echo "📎 Step 6: Stapling the Notarization Ticket..."
xcrun stapler staple "$DMG_OUTPUT"

echo "✍️  Step 7: Signing the update and generating appcast..."
# Uses the EdDSA private key stored in the login keychain by generate_keys.
SIGNATURE=$("$SPARKLE_BIN/sign_update" "$DMG_OUTPUT")
PUB_DATE=$(LC_ALL=C date -u "+%a, %d %b %Y %H:%M:%S +0000")

cat <<EOF > "$APPCAST_OUTPUT"
<?xml version="1.0" encoding="utf-8"?>
<rss version="2.0" xmlns:sparkle="http://www.andymatuschak.org/xml-namespaces/sparkle">
  <channel>
    <title>${APP_NAME}</title>
    <item>
      <title>Version ${VERSION}</title>
      <link>${REPO_URL}/releases/tag/v${VERSION}</link>
      <pubDate>${PUB_DATE}</pubDate>
      <sparkle:version>${VERSION}</sparkle:version>
      <sparkle:shortVersionString>${VERSION}</sparkle:shortVersionString>
      <sparkle:minimumSystemVersion>12.0</sparkle:minimumSystemVersion>
      <enclosure url="${REPO_URL}/releases/download/v${VERSION}/thesis_checker.dmg" ${SIGNATURE} type="application/octet-stream"/>
    </item>
  </channel>
</rss>
EOF

echo "🎉 Success! Upload these to the v${VERSION} GitHub release:"
echo "   thesis_checker_app/$DMG_OUTPUT"
echo "   thesis_checker_app/$APPCAST_OUTPUT"
