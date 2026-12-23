#!/bin/bash
set -e
PROFILE=${1:-default}
echo "Building profile: $PROFILE"

# Buat keystore kalau belum ada
if [ ! -f "android/app/release.keystore" ]; then
  echo "Membuat keystore baru..."
  keytool -genkeypair -v \
    -keystore android/app/release.keystore \
    -alias release \
    -keyalg RSA -keysize 2048 -validity 10000 \
    -storepass android -keypass android \
    -dname "CN=Modzz, OU=Dev, O=Modzz, L=Jakarta, ST=Jakarta, C=ID"
fi

# Build
flutter clean
flutter pub get
flutter build apk --release
flutter build appbundle --release

echo "Selesai build profile: $PROFILE"
