"""Preserve the stock white title on the daily screen-time card."""

import argparse
import struct
import zipfile
from pathlib import Path


LAYOUTS = {
    "47.1.3": ("res/b/b_k.xml", 0x7F0A8893, 0x7F0603CE),
    "48.0.4": ("res/b/b9m.xml", 0x7F0A89BC, 0x7F0603D1),
    "48.4.2": ("res/b/buw.xml", 0x7F0A8605, 0x7F0603D4),
}


def patch_title(layout, title_id, original_color):
    offset = 8
    attribute_offsets = []
    resource_ids = ()
    while offset < len(layout):
        chunk_type, header_size, size = struct.unpack_from("<HHI", layout, offset)
        if size < header_size or header_size < 8 or offset + size > len(layout):
            raise ValueError("Invalid binary XML chunk")
        if chunk_type == 0x0180:
            resource_ids = struct.unpack_from(
                f"<{(size - header_size) // 4}I", layout, offset + header_size
            )
        elif chunk_type == 0x0102:
            extension = offset + header_size
            start, stride, count = struct.unpack_from("<HHH", layout, extension + 8)
            attributes = {}
            for index in range(count):
                position = extension + start + stride * index
                name = struct.unpack_from("<I", layout, position + 4)[0]
                if name < len(resource_ids):
                    attributes[resource_ids[name]] = position + 12

            view_id = attributes.get(0x010100D0)
            if view_id is not None and struct.unpack_from("<HBBI", layout, view_id) == (
                8, 0, 1, title_id
            ):
                attribute_offsets.append(attributes[0x01010098])
        offset += size

    if len(attribute_offsets) != 1:
        raise ValueError("Expected one daily screen-time title")
    color_offset = attribute_offsets[0]
    color = struct.unpack_from("<HBBI", layout, color_offset)
    if color == (8, 0, 0x1C, 0xFFFFFFFF):
        return layout
    if color != (8, 0, 2, original_color):
        raise ValueError("Unexpected daily screen-time title color")
    result = bytearray(layout)
    struct.pack_into("<HBBI", result, color_offset, 8, 0, 0x1C, 0xFFFFFFFF)
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("apk", type=Path)
    parser.add_argument("version", choices=LAYOUTS)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    entry, title_id, original_color = LAYOUTS[args.version]
    with zipfile.ZipFile(args.apk) as apk:
        args.output.write_bytes(patch_title(apk.read(entry), title_id, original_color))
    print(entry)


if __name__ == "__main__":
    main()
