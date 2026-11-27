#!/bin/sh
set -eu

command -v cargo >/dev/null || { echo 'Rust/Cargo is required.' >&2; exit 1; }
rustup target add x86_64-unknown-none
cargo build --release
printf '\nKernel ELF: target/x86_64-unknown-none/release/sproutos\n'
