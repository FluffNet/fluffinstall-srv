# fluffinstall-srv

This version of fluffinstall is the installer for Fluff Linux Server.

---

## Building

To build the installer:

1. Make the build script executable:
   ```bash
   chmod +x build.sh
   ```

2. Run the build script:
   ```bash
   ./build.sh
   ```

This will compile `fluffinstall-srv.rs` into an executable named **`fluffinstall-srv`**.

To cross-build from x86_64 GNU/Linux, install the Rust
`aarch64-unknown-linux-gnu` target and `aarch64-linux-gnu-gcc`, then run
`./build.sh aarch64`. The ARM64 installer uses
`packages.fluffinstall.aarch64`, expects the corresponding offline cache and
Arch Linux ARM mirrors in the live image, and installs GRUB for ARM64 UEFI.
The live profile's GRUB menu generator must recognize the kernel at
`/boot/Image` and its initramfs at `/boot/initramfs-linux.img`.

Use inside the Fluff Linux Server live session.

---

## Notes

- Ensure you have a rust compiler
- Make sure you run the installer as root
