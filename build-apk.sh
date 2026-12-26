#!/usr/bin/env bash
set -e
if [ -f "./gradlew" ]; then
  chmod +x ./gradlew
  ./gradlew assembleDebug
else
  gradle assembleDebug
fi
cp app/build/outputs/apk/debug/app-debug.apk "pane-v1.0.0-signed.apk"
echo "SUCCESS! Installable APK created: pane-v1.0.0-signed.apk"
