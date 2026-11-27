#!/bin/sh
set -eu
ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
"$ROOT/scripts/build-iso.sh"
command -v qemu-system-x86_64 >/dev/null || { echo 'Install qemu-system-x86_64 to run SproutOS.' >&2; exit 1; }
exec qemu-system-x86_64 -m 256M -cdrom "$ROOT/target/sproutos.iso" -serial stdio -no-reboot -no-shutdown -S -s
