"""Check 64-bit native ELF load-segment alignment in a built APK."""

import struct
import sys
import zipfile


def verify(path):
    count = 0
    failed = []
    with zipfile.ZipFile(path) as apk:
        for entry in apk.infolist():
            if not entry.filename.endswith(".so"):
                continue
            if not entry.filename.startswith(("lib/arm64-v8a/", "lib/x86_64/")):
                continue
            data = apk.read(entry)
            if data[:6] != b"\x7fELF\x02\x01":
                raise ValueError(f"Not a little-endian ELF64 library: {entry.filename}")
            phoff = struct.unpack_from("<Q", data, 32)[0]
            entry_size, entries = struct.unpack_from("<HH", data, 54)
            alignments = []
            for index in range(entries):
                offset = phoff + index * entry_size
                kind = struct.unpack_from("<I", data, offset)[0]
                if kind != 1:  # PT_LOAD
                    continue
                file_offset, address = struct.unpack_from("<QQ", data, offset + 8)
                alignment = struct.unpack_from("<Q", data, offset + 48)[0]
                alignments.append(alignment)
                if alignment < 16384 or (address - file_offset) % 16384 != 0:
                    failed.append(entry.filename)
            if not alignments:
                raise ValueError(f"No PT_LOAD segments: {entry.filename}")
            count += 1
            print(f"{entry.filename}: minimum PT_LOAD alignment {min(alignments)}")
    if count == 0:
        raise ValueError("No 64-bit native libraries found; nothing was verified")
    if failed:
        raise ValueError(f"16 KB ELF alignment failed: {sorted(set(failed))}")
    print(f"PASS: {count} ELF64 libraries meet static 16 KB load-segment alignment.")
    print("This does not replace execution on a 16 KB Android device/emulator.")


if __name__ == "__main__":
    if len(sys.argv) != 2:
        raise SystemExit("Usage: python tool\\verify_apk.py <apk>")
    verify(sys.argv[1])
