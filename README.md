# SproutOS

**Growing a new foundation for computing.**

SproutOS is an independent operating-system project with a custom Rust kernel. It has no Linux kernel dependency and no HTML-based runtime.

## Current milestone

The first bootable skeleton will:

- boot on x86_64 through UEFI or BIOS using the `bootloader` crate
- draw directly to the framebuffer
- establish a kernel entry point and panic path
- report its boot configuration
- provide a foundation for memory management, scheduler, drivers, filesystem, services, and native applications

## Requirements

- Rust stable
- `rust-src` component
- QEMU

```sh
rustup component add rust-src
cargo install bootimage
cargo build --release
bootimage build --manifest-path Cargo.toml
bootimage run --manifest-path Cargo.toml
```

A completed OS image can be created directly with:

```sh
cargo build --release
cargo run
```

## Repository layout

- `src/` — kernel source
- `docs/` — architecture and subsystem notes
- `kernel/` — boot and low-level kernel support
- `apps/` — native first-party applications
- `services/` — system services

## Project principles

- own kernel architecture
- native Rust software
- modular components
- low resource usage
- explicit hardware interfaces
- long-term custom filesystem and package formats
