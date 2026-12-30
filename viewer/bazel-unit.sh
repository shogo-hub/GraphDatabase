#!/usr/bin/env bash
set -eu

cd "$TEST_SRCDIR/$TEST_WORKSPACE/viewer"
cp -RL src package.json tsconfig.json vite.config.ts "$TEST_TMPDIR/"
ln -s "$PWD/node_modules" "$TEST_TMPDIR/node_modules"
cd "$TEST_TMPDIR"
exec node node_modules/vitest/vitest.mjs run --no-cache "$1"
