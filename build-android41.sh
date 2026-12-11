#!/usr/bin/env bash
set -euo pipefail

if [[ -z "${ANDROID_SDK_ROOT:-}" && -z "${ANDROID_HOME:-}" ]]; then
    echo "Set ANDROID_SDK_ROOT to an Android SDK containing Platform 28 and Build Tools 29.0.2." >&2
    exit 1
fi

SDK_DIR="${ANDROID_SDK_ROOT:-${ANDROID_HOME:-}}"

cat > local.properties <<EOF
sdk.dir=$SDK_DIR
EOF

./gradlew :play-services-core:assembleRelease
