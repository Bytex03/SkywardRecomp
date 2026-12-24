#!/bin/bash
# tools/fetch_zig.sh, tried again when the download fails (a runner that could not reach ziglang.org for half a minute
# failed a release build, v0.9.2). A wrapper on purpose: fetch_zig.sh is part of the game code's ID (Makefile,
# GAMELIB_BASE_SRCS), so editing it would rebuild every player's game code. ZIG_TARGET is passed through.
cd "$(dirname "$0")/.."
for i in 1 2 3 4 5; do
    bash tools/fetch_zig.sh && exit 0
    rm -rf build/zig-dl  # (a partial download would be taken as the file and fail its hash)
    [ "$i" = 5 ] || sleep "${i}0"
done
exit 1
