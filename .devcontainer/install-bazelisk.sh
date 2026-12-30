#!/bin/sh
set -eu

case "$(uname -m)" in
    x86_64) arch=amd64 ;;
    aarch64) arch=arm64 ;;
    *) echo "Unsupported architecture: $(uname -m)" >&2; exit 1 ;;
esac

binary=$(mktemp)
trap 'rm -f "$binary"' EXIT
curl -fsSL --retry 3 "https://github.com/bazelbuild/bazelisk/releases/download/v1.27.0/bazelisk-linux-$arch" -o "$binary"
install -m 0755 "$binary" /usr/local/bin/bazel
