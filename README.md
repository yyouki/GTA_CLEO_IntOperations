# CLEO IntOperations

AndroidModLoader CLEO IntOperations plugin.

## Build targets

The project builds both Android ABIs:

- `armeabi-v7a` (ARM32), minimum API 17 in CI.
- `arm64-v8a` (ARM64), minimum API 21 in CI.

The GitHub Actions workflow builds each ABI separately and verifies the resulting ELF class and machine type before uploading the `cleo-intoperations-android-libs` artifact.

## Runtime dependency

This plugin requires AML and the CLEO interface provided by `net.rusjj.cleolib` version 2.0.1.3 or newer. Building this plugin for ARM64 does not itself provide an ARM64 CLEO runtime. The installed CLEO runtime must support the same ABI as the game.

## Integer width

CLEO script integer values remain 32-bit on both ABIs. ARM64 support changes the native library architecture, not the opcode data width.
