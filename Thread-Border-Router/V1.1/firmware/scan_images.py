# SPDX-FileCopyrightText: 2026 RamsetTV
# SPDX-License-Identifier: Apache-2.0
"""Searches firmware images for private strings.

Usage: python scan_images.py [--patterns <file>] <file> [<file> ...]

Exit code 0 when no pattern was found in any file, 1 otherwise. Patterns are searched
case-insensitively as ASCII and as UTF-16LE. The built-in list covers user folders and
private address ranges; further patterns (own names, host names, own address ranges) are
read from the file given with --patterns, one pattern per line, lines starting with # are
ignored. Build-path markers are reported separately as information.
"""
import re
import sys

PRIVATE = [
    "192.168.",
    "c:\\users",
    "c:/users",
    "/users/",
    "\\users\\",
    "/home/",
]
INFO = ["c:\\", "c:/", "d:\\", "d:/"]


def find(data: bytes, pattern: str):
    hits = []
    low = data.lower()
    for enc in ("ascii", "utf-16-le"):
        p = pattern.encode(enc)
        for m in re.finditer(re.escape(p), low):
            start = max(0, m.start() - 24)
            ctx = data[start:m.end() + 24]
            hits.append((enc, m.start(), ctx))
    return hits


def printable(b: bytes) -> str:
    return "".join(chr(c) if 32 <= c < 127 else "." for c in b)


def main(files):
    total = 0
    for f in files:
        data = open(f, "rb").read()
        print(f"== {f} ({len(data)} bytes)")
        for p in PRIVATE:
            for enc, off, ctx in find(data, p):
                total += 1
                print(f"  HIT  {p!r} {enc} @0x{off:x}: {printable(ctx)}")
        for p in INFO:
            n = len(find(data, p))
            if n:
                print(f"  info {p!r}: {n}x")
    print(f"private hits: {total}")
    return 0 if total == 0 else 1


if __name__ == "__main__":
    args = sys.argv[1:]
    if len(args) >= 2 and args[0] == "--patterns":
        with open(args[1], encoding="utf-8") as fh:
            PRIVATE += [ln.strip().lower() for ln in fh if ln.strip() and not ln.startswith("#")]
        args = args[2:]
    sys.exit(main(args))
