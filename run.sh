#!/bin/sh
set -e

cargo build --release

if command -v bootimage >/dev/null 2>&1; then
    bootimage run --manifest-path Cargo.toml
else
    echo "Install bootimage: cargo install bootimage"
    exit 1
fi
