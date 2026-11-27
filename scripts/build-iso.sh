#!/bin/sh
set -eu

ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
LIMINE_DIR=${LIMINE_DIR:-"$ROOT/limine"}
ISO_ROOT="$ROOT/target/iso-root"

for tool in cargo xorriso; do
  command -v "$tool" >/dev/null || { echo "Missing required tool: $tool" >&2; exit 1; }
done
[ -x "$LIMINE_DIR/limine" ] || { echo "Limine tools not found in $LIMINE_DIR. See docs/BUILDING.md." >&2; exit 1; }
for file in limine-bios.sys limine-bios-cd.bin limine-uefi-cd.bin; do
  [ -f "$LIMINE_DIR/$file" ] || { echo "Missing $LIMINE_DIR/$file" >&2; exit 1; }
done

sh "$ROOT/scripts/build-kernel.sh"
rm -rf "$ISO_ROOT"
mkdir -p "$ISO_ROOT/boot/limine"
cp "$ROOT/target/x86_64-unknown-none/release/sproutos" "$ISO_ROOT/boot/sproutos.elf"
cp "$ROOT/limine.conf" "$ISO_ROOT/limine.conf"
cp "$LIMINE_DIR/limine-bios.sys" "$ISO_ROOT/boot/limine/"
cp "$LIMINE_DIR/limine-bios-cd.bin" "$ISO_ROOT/boot/limine/"
cp "$LIMINE_DIR/limine-uefi-cd.bin" "$ISO_ROOT/boot/limine/"
xorriso -as mkisofs -R -r -J \
  -b boot/limine/limine-bios-cd.bin -no-emul-boot -boot-load-size 4 -boot-info-table \
  --efi-boot boot/limine/limine-uefi-cd.bin -efi-boot-part --efi-boot-image --protective-msdos-label \
  "$ISO_ROOT" -o "$ROOT/target/sproutos.iso"
"$LIMINE_DIR/limine" bios-install "$ROOT/target/sproutos.iso"
printf '\nBootable ISO: %s\n' "$ROOT/target/sproutos.iso"
