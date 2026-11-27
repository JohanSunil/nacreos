# NacreOS

## Progress

- [x] BIOS boot sector enters 32-bit protected mode and loads the kernel from disk.
- [x] Assembly entry sets up the stack and calls the C kernel.
- [x] VGA text output supports strings, newlines, and color attributes.
- [x] Build script supports chained clean, build, and run actions.

## Build and run

Requires the `i686-elf` toolchain in `../cross/bin`, NASM, and QEMU.

```sh
./build.sh cb   # clean, then build
./build.sh cbr  # clean, build, then run
```
