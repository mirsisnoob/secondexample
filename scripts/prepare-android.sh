#!/usr/bin/env bash
# Runs after `npx cap add android`: portrait lock, keyboard behaviour and app icons.
set -euo pipefail
RES=android/app/src/main/res
MANIFEST=android/app/src/main/AndroidManifest.xml

# Portrait only + resize the page when the keyboard opens
sed -i 's|android:launchMode="singleTask"|android:launchMode="singleTask"\n            android:screenOrientation="portrait"\n            android:windowSoftInputMode="adjustResize"|' "$MANIFEST"
grep -q 'android:screenOrientation="portrait"' "$MANIFEST" || { echo "Manifest patch failed"; exit 1; }

# App icons (legacy + adaptive foreground; adaptive background is white in the Capacitor template)
for d in mdpi hdpi xhdpi xxhdpi xxxhdpi; do
  mkdir -p "$RES/mipmap-$d"
  cp resources/android/mipmap-$d/*.png "$RES/mipmap-$d/"
done
echo "Android project prepared."
