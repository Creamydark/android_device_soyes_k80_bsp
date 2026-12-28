#!/usr/bin/env python3
"""Extract zImage-dtb and recovery_dtbo (dtbo.img) from stock Android boot header v1 recovery.bin."""

import argparse
import os
import struct
import sys


def align_up(value: int, page_size: int) -> int:
    return ((value + page_size - 1) // page_size) * page_size


def extract_prebuilts(recovery_bin: str, out_dir: str) -> None:
    with open(recovery_bin, "rb") as f:
        data = f.read()

    if data[:8] != b"ANDROID!":
        raise ValueError(f"{recovery_bin} is not a valid Android boot/recovery image (bad magic: {data[:8]!r})")

    (
        kernel_size,
        kernel_addr,
        ramdisk_size,
        ramdisk_addr,
        second_size,
        second_addr,
        tags_addr,
        page_size,
        header_version,
        os_version,
    ) = struct.unpack_from("<10I", data, 8)

    if header_version < 1:
        raise ValueError(f"Expected boot header version >= 1, got {header_version}")

    # Header v1 adds recovery_dtbo_size (uint32), recovery_dtbo_offset (uint64), header_size (uint32) at offset 1632
    recovery_dtbo_size, recovery_dtbo_offset, header_size = struct.unpack_from("<IQI", data, 1632)

    print(f"Header version : {header_version} (size={header_size})")
    print(f"Page size      : {page_size}")
    print(f"Kernel         : {kernel_size} bytes (addr=0x{kernel_addr:08x})")
    print(f"Ramdisk        : {ramdisk_size} bytes (addr=0x{ramdisk_addr:08x})")
    print(f"Second         : {second_size} bytes (addr=0x{second_addr:08x})")
    print(f"Tags addr      : 0x{tags_addr:08x}")
    print(f"OS version raw : 0x{os_version:08x}")
    print(f"Recovery DTBO  : {recovery_dtbo_size} bytes (offset={recovery_dtbo_offset})")

    os.makedirs(out_dir, exist_ok=True)

    kernel_offset = page_size
    kernel_path = os.path.join(out_dir, "zImage-dtb")
    with open(kernel_path, "wb") as out:
        out.write(data[kernel_offset : kernel_offset + kernel_size])
    print(f"Wrote {kernel_path} ({kernel_size} bytes)")

    if recovery_dtbo_size > 0 and recovery_dtbo_offset > 0:
        dtbo_bytes = data[recovery_dtbo_offset : recovery_dtbo_offset + recovery_dtbo_size]
        dtbo_magic = dtbo_bytes[:4].hex()
        dtbo_path = os.path.join(out_dir, "dtbo.img")
        with open(dtbo_path, "wb") as out:
            out.write(dtbo_bytes)
        print(f"Wrote {dtbo_path} ({recovery_dtbo_size} bytes, magic=0x{dtbo_magic})")
        if dtbo_magic != "d7b7ab1e":
            print(f"WARNING: Expected DTBO magic 0xd7b7ab1e, got 0x{dtbo_magic}", file=sys.stderr)
    else:
        print("WARNING: No recovery_dtbo found in image.", file=sys.stderr)


def main() -> None:
    parser = argparse.ArgumentParser(description="Extract kernel and recovery_dtbo from stock recovery.bin")
    parser.add_argument("recovery_bin", help="Path to stock x18pro backup/recovery.bin")
    parser.add_argument("-o", "--out-dir", default="prebuilt", help="Output directory (default: prebuilt)")
    args = parser.parse_args()
    extract_prebuilts(args.recovery_bin, args.out_dir)


if __name__ == "__main__":
    main()
