#!/bin/sh

bun install --cwd ui --frozen-lockfile --no-save ||
  printf '[bb-env-setup] Warning: UI dependency install failed (exit %s); continuing\n' "$?" >&2

cargo fetch --locked ||
  printf '[bb-env-setup] Warning: Rust crate fetch failed (exit %s); continuing\n' "$?" >&2
