#!/usr/bin/env bash
# Cross compile-check for macOS sources with an osxcross clang (no Apple SDK required for these files).
# Usage: tools/ci-local/macos-check.sh <arm64-apple-darwin*-clang> [workdir]
# Verifies: a Mach-O arm64 hello binary links, and the platform/core sources compile.
# The Metal backend (.m/.mm importing Metal/AppKit) is NOT covered: the open SDK has no such headers.
set -euo pipefail
cd "$(dirname "$0")/../.."
CLANG=${1:?usage: macos-check.sh <darwin clang> [workdir]}
WORK=${2:-build/ci-local/macos-check}
export PATH="$(dirname "$CLANG"):$PATH"  # the osxcross wrapper finds ld64 there
mkdir -p "$WORK"
printf 'int main(void) { return 42; }\n' > "$WORK/hello.c"
"$CLANG" -mmacosx-version-min=15.0 -o "$WORK/hello" "$WORK/hello.c"
file "$WORK/hello" | grep -q 'Mach-O 64-bit arm64' || { echo "macos-check: hello is not Mach-O arm64" >&2; exit 1; }
for f in runtime/platform/macos.c runtime/main.c runtime/settings.c runtime/nvn/output_scale.c runtime/paths.c; do
  "$CLANG" -mmacosx-version-min=15.0 -Iruntime -Iruntime/nvn -Ibuild/android/arm64/deps/include \
    -c "$f" -o "$WORK/$(basename "$f").o"
  echo "macos-check: ok $f"
done
# the Rust runtime library (Makefile RUST_RT) links with C into a Mach-O program (rustup target add aarch64-apple-darwin)
# (ring, the downloader's TLS, has C and assembly of its own: the same compiler, not this machine's)
CC_aarch64_apple_darwin=$CLANG AR_aarch64_apple_darwin=${CLANG%clang}ar MACOSX_DEPLOYMENT_TARGET=15.0 ${CARGO:-cargo} build -q --release --locked --manifest-path builder/Cargo.toml -p skyward-runtime \
  --target aarch64-apple-darwin --target-dir "$WORK/rust"
"$CLANG" -mmacosx-version-min=15.0 -std=gnu11 -Iruntime tools/test_compile_pool.c \
  "$WORK/rust/aarch64-apple-darwin/release/libskyward_runtime.a" -framework Security -framework CoreFoundation -liconv -lm -o "$WORK/test_compile_pool"
echo "macos-check: ok the Rust runtime library links"
echo "macos-check: Mach-O arm64 hello + core sources compile"
