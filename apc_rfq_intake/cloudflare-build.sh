#!/usr/bin/env bash
#
# Cloudflare Pages build script for apc_rfq_intake (Flutter web).
#
# WHY THIS EXISTS
#   Cloudflare's build image ships Go, Node.js, Python and Ruby only. It has no
#   Dart and no Flutter. A build command of "flutter build web --release" fails
#   with "flutter: command not found". This script installs the Flutter SDK
#   first, then builds.
#
#   Verified against https://developers.cloudflare.com/workers/ci-cd/builds/build-image/
#   (Runtime table: Go / Node.js / Python / Ruby. Tools table: Bun, Hugo, npm,
#   yarn, pnpm, pip, gem, poetry, pipx, bundler. No Dart, no Flutter.)
#   git, curl, unzip and wget ARE preinstalled, which is what makes this work.
#
# USAGE (Cloudflare Pages dashboard)
#   Build command:      bash cloudflare-build.sh
#   Build output dir:   build/web
#   Root directory:     apc_rfq_intake      <-- see DEPLOY.md, verify this
#
set -euo pipefail

# Pinned to the SDK version this project was developed against
# (.dart_tool/version reported 3.47.0; pubspec.yaml requires Dart sdk ^3.13.0).
# Override in the Pages dashboard with a FLUTTER_VERSION build variable.
FLUTTER_VERSION="${FLUTTER_VERSION:-3.47.0}"
FLUTTER_DIR="${FLUTTER_DIR:-${PWD}/.flutter-sdk}"

# CI=true suppresses Flutter's analytics prompt and all interactive input.
export CI=true

echo "==> Project directory: ${PWD}"
echo "==> Requested Flutter version: ${FLUTTER_VERSION}"

if [ ! -x "${FLUTTER_DIR}/bin/flutter" ]; then
  echo "==> Cloning Flutter SDK (shallow, tag ${FLUTTER_VERSION})"
  # If this fails with "Remote branch 3.47.0 not found", the tag name is wrong
  # for this SDK. Fall back by setting a FLUTTER_VERSION build variable to
  # "stable" (tracks latest stable) or to a known-good tag.
  git clone --depth 1 --branch "${FLUTTER_VERSION}" \
    https://github.com/flutter/flutter.git "${FLUTTER_DIR}"
else
  echo "==> Reusing cached Flutter SDK at ${FLUTTER_DIR}"
fi

export PATH="${FLUTTER_DIR}/bin:${PATH}"

# Some CI images run the build as a different uid than the one that created the
# clone; without this Flutter aborts on "detected dubious ownership".
git config --global --add safe.directory "${FLUTTER_DIR}" || true

echo "==> Flutter toolchain:"
flutter --version

echo "==> Precaching web artifacts"
flutter precache --web

echo "==> Resolving dependencies"
flutter pub get

echo "==> Building web release bundle"
flutter build web --release

echo "==> Build output (build/web):"
ls -la build/web

# Fail loudly rather than deploying an empty directory.
if [ ! -f build/web/index.html ]; then
  echo "ERROR: build/web/index.html is missing - refusing to publish." >&2
  exit 1
fi

echo "==> Build complete."
