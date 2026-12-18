#!/bin/sh
set -eu
if [ -z "${MAX_SDK_BASE:-}" ]; then
  echo 'Set MAX_SDK_BASE to the official max-sdk-base directory' >&2
  exit 1
fi
ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
SDK="$MAX_SDK_BASE/c74support"
mkdir -p "$ROOT/plateau~.mxo/Contents/MacOS"
clang++ -std=c++17 -O3 -DNDEBUG -fPIC -bundle -undefined dynamic_lookup \
  -arch arm64 \
  -I"$SDK/max-includes" -I"$SDK/msp-includes" -I"$SDK/jit-includes" \
  "$ROOT/source/plateau_tilde.cpp" \
  "$ROOT/source/Valley/Plateau/Dattorro.cpp" \
  "$ROOT/source/Valley/dsp/filters/OnePoleFilters.cpp" \
  "$ROOT/source/Valley/dsp/modulation/LinearEnvelope.cpp" \
  -o "$ROOT/plateau~.mxo/Contents/MacOS/plateau~"
codesign --force --sign - "$ROOT/plateau~.mxo"
