#!/usr/bin/env bash
set -euo pipefail

# shellcheck disable=SC1091
source /opt/emsdk/emsdk_env.sh

SRC_DIR="${SRC_DIR:-/src}"
DEPS_PREFIX="${DEPS_PREFIX:-/opt/reg2-web/prefix}"
BUILD_DIR="${BUILD_DIR:-/work/build}"
SITE_DIR="${SITE_DIR:-/out/site}"

if [ -z "${GTA2_VERSION:-}" ]; then
    GTA2_VERSION="$(git -C "$SRC_DIR" describe --tags --abbrev=0 --match 'v[0-9]*' 2>/dev/null | sed 's/^v//' || true)"
fi
export GTA2_VERSION

mkdir -p "$BUILD_DIR" "$(dirname "$SITE_DIR")"

# Strip CR bytes so Windows CRLF checkouts run cleanly inside Linux without modifying host files.
build_script=$(tr -d '\r' < "$SRC_DIR/port/web/build.sh")
sh -c "$build_script" "$SRC_DIR/port/web/build.sh" "$DEPS_PREFIX" "$BUILD_DIR" "$SITE_DIR"
