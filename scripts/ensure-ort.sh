#!/usr/bin/env bash
# scripts/ensure-ort.sh [find|ensure]   locate or download the CPU ONNX Runtime shared library.
# find   prints the path of libonnxruntime.so in the cache, or nothing when it is not there.
# ensure does the same, and downloads it first when missing (AUTO_INSTALL=1, the default).
#
# The library comes from the official release tarball (the same file deploy/Dockerfile uses), so no
# Python or conda is involved. It goes to $VISIONSERVE_ORT_DIR (default ~/.cache/visionserve/ort).
# This is the CPU build; a CUDA build is picked up separately by scripts/gpu-env.sh.
#   ORT_VERSION=1.20.1   version to fetch (the one the Docker images pin)
#   AUTO_INSTALL=0       only report, never download
set -euo pipefail

MODE=${1:-find}
ORT_VERSION=${ORT_VERSION:-1.20.1}
AUTO_INSTALL=${AUTO_INSTALL:-1}
CACHE_DIR=${VISIONSERVE_ORT_DIR:-$HOME/.cache/visionserve/ort}
TAG="[visionserve:ort]"

# Release asset name per CPU architecture.
case "$(uname -m)" in
  x86_64) ARCH=x64 ;;
  aarch64 | arm64) ARCH=aarch64 ;;
  *) echo "$TAG unsupported CPU $(uname -m); set ORT_DYLIB_PATH yourself" >&2; exit 1 ;;
esac
[ "$(uname -s)" = Linux ] || { echo "$TAG automatic install is Linux only; set ORT_DYLIB_PATH yourself" >&2; exit 1; }

DEST=$CACHE_DIR/$ORT_VERSION
LIB=$DEST/lib/libonnxruntime.so.$ORT_VERSION

# Already downloaded: print it (both modes).
if [ -e "$LIB" ]; then echo "$LIB"; exit 0; fi
[ "$MODE" = ensure ] || exit 0

[ "$AUTO_INSTALL" = 1 ] || { echo "$TAG no ONNX Runtime found; set ORT_DYLIB_PATH=/path/to/libonnxruntime.so (or AUTO_INSTALL=1 to download $ORT_VERSION)" >&2; exit 1; }
URL=https://github.com/microsoft/onnxruntime/releases/download/v$ORT_VERSION/onnxruntime-linux-$ARCH-$ORT_VERSION.tgz
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT # never leave a half-downloaded file behind
echo "$TAG downloading ONNX Runtime $ORT_VERSION (CPU, $ARCH) -> $DEST" >&2
mkdir -p "$TMP/x/lib"
if curl -fSL --retry 3 -o "$TMP/ort.tgz" "$URL" >&2; then
  tar -xzf "$TMP/ort.tgz" -C "$TMP/x" --strip-components=1 # drop the versioned top folder
else
  # Fallback: the PyPI wheel carries the very same library (onnxruntime/capi/libonnxruntime.so.X);
  # GitHub is not reachable from every network. pip is only used here, to download.
  echo "$TAG GitHub download failed; taking the library from the PyPI wheel instead" >&2
  python3 -m pip download "onnxruntime==$ORT_VERSION" --no-deps -d "$TMP/whl" -q >&2
  python3 -I -m zipfile -e "$TMP"/whl/onnxruntime-*.whl "$TMP/whl/unpacked" # a wheel is a zip file
  cp -L "$TMP/whl/unpacked/onnxruntime/capi/libonnxruntime.so.$ORT_VERSION" "$TMP/x/lib/"
fi
[ -e "$TMP/x/lib/libonnxruntime.so.$ORT_VERSION" ] || { echo "$TAG no lib/libonnxruntime.so.$ORT_VERSION after download" >&2; exit 1; }
mkdir -p "$CACHE_DIR" && rm -rf "$DEST" && mv "$TMP/x" "$DEST" # publish the finished folder in one step
echo "$LIB"
