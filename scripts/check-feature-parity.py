"""Compare FoTok bridge definitions and preference literals across two APKs."""

import argparse
import re
import struct
import zipfile
from pathlib import Path


def read_uint(data, offset):
    return struct.unpack_from("<I", data, offset)[0]


def read_string(data, offset):
    # DEX strings start with a ULEB128 length in UTF-16 code units.
    while data[offset] & 0x80:
        offset += 1
    start = offset + 1
    return data[start:data.index(0, start)]


def bridge_classes(data):
    strings = read_uint(data, 60)
    types = read_uint(data, 68)
    count, start = struct.unpack_from("<II", data, 96)
    for offset in range(start, start + count * 32, 32):
        type_id = read_uint(data, offset)
        name_id = read_uint(data, types + 4 * type_id)
        name = read_string(data, read_uint(data, strings + 4 * name_id))
        if name.startswith(b"Ldev/fotok/bridge/"):
            yield name.decode("ascii")


def inventory(path):
    classes = set()
    literals = set()
    with zipfile.ZipFile(path) as apk:
        for entry in apk.namelist():
            if not re.fullmatch(r"classes\d*\.dex", entry):
                continue
            data = apk.read(entry)
            if b"Ldev/fotok/bridge/" not in data:
                continue
            classes.update(bridge_classes(data))
            count, start = struct.unpack_from("<II", data, 56)
            for offset in range(start, start + 4 * count, 4):
                value = read_string(data, read_uint(data, offset))
                if re.fullmatch(rb"fotok\.[\w.]+", value):
                    literals.add(value.decode("ascii"))
    return {"bridge_classes": classes, "fotok_literals": literals}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("baseline", type=Path)
    parser.add_argument("candidate", type=Path)
    args = parser.parse_args()
    baseline = inventory(args.baseline)
    candidate = inventory(args.candidate)
    if not baseline["bridge_classes"]:
        parser.error("baseline has no FoTok bridge classes")
    failed = False
    for label, expected in baseline.items():
        actual = candidate[label]
        missing = expected - actual
        print(f"{label}: {len(expected)} baseline, {len(actual)} candidate, "
              f"{len(missing)} missing")
        for item in sorted(missing):
            print(f"  {item}")
        failed |= bool(missing)
    return int(failed)


if __name__ == "__main__":
    raise SystemExit(main())
