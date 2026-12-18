#!/bin/bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"
cd "$ROOT"
xcodebuild -project ATHLETE_AI/ATHLETE_AI.xcodeproj -scheme ATHLETE_AI -configuration Release -sdk iphoneos -destination 'generic/platform=iOS' -derivedDataPath build/DerivedData CODE_SIGNING_ALLOWED=NO build
APP="build/DerivedData/Build/Products/Release-iphoneos/ATHLETE_AI.app"
test -d "$APP"
mkdir -p build/ipa/Payload
cp -R "$APP" build/ipa/Payload/
(cd build/ipa && zip -qry ../ATHLETE_AI_unsigned.ipa Payload)
echo "IPA: build/ATHLETE_AI_unsigned.ipa"
