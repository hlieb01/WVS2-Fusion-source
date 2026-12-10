# WVS2 Fusion source

WVS2 is an open-source, modular game-engine and client project. The architecture separates the Flutter presentation layer, Rust game/runtime logic, C++ interoperability or reverse-engineering adapters, network services, and mapping data. VPN, room/database services, and reverse-engineering mappings live in their own repositories. No Unity dependency is used.

## Frankenstein manifesto

“Frankenstein” describes an openly documented integration of independently developed modules behind stable interfaces. It does not mean bundling proprietary game binaries or copyrighted assets. The project intends to remove the EA Arena feature from its own client integration and replace it with an independently implemented, documented interface. No EA code or assets are included here.

## Asset and compression policy

Do not commit original EA assets, extracted proprietary content, or copyrighted binaries. Use original or appropriately licensed content. For future project audio and image assets, prefer `.opus` and `.webp` respectively.

## Repository layout

- `apps/flutter/` — starter main-menu UI.
- `crates/` — planned Rust runtime modules.
- `native/` — planned C++ interop boundary.

The Docker and Jenkins files describe a reproducible Android-capable toolchain scaffold; application build and signing steps remain to be added.
