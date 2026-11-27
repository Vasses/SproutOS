#!/bin/sh
set -e

cargo build --release
mkdir -p target/boot
cp target/x86_64-unknown-none/release/sproutos target/boot/sproutos
printf 'Build complete: target/x86_64-unknown-none/release/sproutos\n'
