"""Build a ResourcesLoader table for TikTok theme bags that use wallpaper colors."""

import argparse
import struct
import zipfile
from pathlib import Path


def u16(data, offset):
    return struct.unpack_from("<H", data, offset)[0]


def u32(data, offset):
    return struct.unpack_from("<I", data, offset)[0]


def chunks(data):
    offset = u16(data, 2)
    while offset < len(data):
        size = u32(data, offset + 4)
        if size < 8 or offset + size > len(data):
            raise ValueError("Invalid resource chunk size")
        yield data[offset:offset + size]
        offset += size


def assemble(header, children):
    result = bytearray(header) + b"".join(children)
    struct.pack_into("<I", result, 4, len(result))
    return result


def system_color(tone):
    family, shade = tone.rsplit("_", 1)
    first = {"neutral1": 0x0106001d, "neutral2": 0x0106002a,
             "accent1": 0x01060037, "accent2": 0x01060044, "accent3": 0x01060051}
    shades = (0, 10, 50, 100, 200, 300, 400, 500, 600, 700, 800, 900, 1000)
    return first[family] + shades.index(int(shade))


def bags(chunk):
    if chunk[9] != 0:
        raise ValueError("Unsupported style offset encoding")
    header = u16(chunk, 2)
    for index in range(u32(chunk, 12)):
        offset = u32(chunk, header + 4 * index)
        if offset == 0xffffffff:
            continue
        start = u32(chunk, 16) + offset
        if not u16(chunk, start + 2) & 1:
            raise ValueError("Expected complex style")
        count = u32(chunk, start + 12)
        end = start + u16(chunk, start) + count * 12
        yield index, bytearray(chunk[start:end])


def members(bag):
    for i in range(u16(bag, 0), len(bag), 12):
        yield u32(bag, i), bag[i + 7], u32(bag, i + 8), i


def window_tones(version, page_tones):
    # The manifest's application theme sets a light window and an AppCompat
    # accent. The stock light and dark window themes also set opaque system bars.
    app, light_window, dark_window, accent = {
        "47.1.3": (0x364, 0x3aa, 0x3ab, 0x7f060c25),
        "48.0.4": (0x35b, 0x3a1, 0x3a2, 0x7f060c2f),
        "48.4.2": (0x35f, 0x3a5, 0x3a6, 0x7f060c3f),
    }[version]
    color_background = 0x01010031
    window_background = 0x01010054
    status_bar_color = 0x01010451
    navigation_bar_color = 0x01010452
    white = 0x7f080008
    return {
        app: {
            (color_background, 1, white): page_tones[0],
            (window_background, 1, white): page_tones[0],
            (navigation_bar_color, 1, white): page_tones[0],
            (accent, 0x1d, 0xffff4081): system_color("accent1_600"),
        },
        light_window: {
            (status_bar_color, 1, 0x0106000b): page_tones[0],
            (navigation_bar_color, 1, 0x0106000b): page_tones[0],
        },
        dark_window: {
            (status_bar_color, 1, 0x0106000c): page_tones[1],
            (navigation_bar_color, 1, 0x0106000c): page_tones[1],
        },
    }


def make_table(data, version, roles_file):
    dark, light, column = {
        "47.1.3": (0x3a0, 0x3a4, 1),
        "48.0.4": (0x397, 0x39b, 2),
        "48.4.2": (0x39d, 0x3a1, 3),
    }[version]
    root = list(chunks(data))
    package = next(c for c in root if u16(c, 0) == 0x200 and u32(c, 8) == 0x7f)
    children = list(chunks(package))
    styles = [c for c in children if u16(c, 0) == 0x201 and c[8] == 0x12]
    baseline = dict(bags(styles[0]))
    roles = {}
    tonal_container = None
    for line in roles_file.read_text().splitlines():
        if line.startswith("#") or not line.strip():
            continue
        columns = line.split()
        name, day, night = columns[0], columns[4], columns[5]
        attr = int(columns[column], 16)
        roles[attr] = (system_color(day), system_color(night))
        if name == "UIPageFlat1":
            page = attr
        if name == "InboxFilterSelectedBackground":
            tonal_container = attr
    aliases = {}
    tonal_container_aliases = set()
    for mode, index in enumerate((light, dark)):
        for attr, kind, value, _ in members(baseline[index]):
            if attr in roles and kind == 2:
                aliases[value] = roles[attr][mode]
                if attr == tonal_container:
                    tonal_container_aliases.add(value)
    if len(aliases) < len(roles):
        raise ValueError("Input APK does not match the selected TikTok theme")

    # Older layouts alias compatibility attrs back to the same semantic roles.
    # Propagate backwards only for unambiguous aliases; protect fixed light/dark IDs.
    links = {}
    for _, bag in baseline.items():
        for attr, kind, value, _ in members(bag):
            if kind == 2:
                links.setdefault(attr, set()).add(value)
    for _ in range(4):
        for attr, targets in links.items():
            parents = {roles[t] for t in targets if t in roles}
            if len(parents) == 1 and attr not in aliases and attr not in roles:
                roles[attr] = parents.pop()
    legacy_page = 0x7f06001c
    roles[legacy_page] = roles[page]
    page_attrs = {a for a, pair in roles.items() if pair == roles[page]}
    windows = window_tones(version, roles[page])
    tables = []
    replaced = 0
    for style in styles:
        head = bytearray(style[:u32(style, 16)])
        head[u16(head, 2):] = b"\xff" * (len(head) - u16(head, 2))
        entries = bytearray()
        for index, bag in bags(style):
            window = windows.get(index, {})
            mode = None
            for attr, kind, value, _ in members(bag):
                if attr in page_attrs and 0x1c <= kind <= 0x1f and value >> 24 == 255:
                    mode = int((value >> 8 & 255) < 128)
                    break
            changed = False
            for attr, kind, value, i in members(bag):
                # The selected filter uses a tonal container in place of its translucent fill.
                tone = window.get((attr, kind, value))
                if tone is None and 0x1c <= kind <= 0x1f and (
                    value >> 24 == 255 or attr in tonal_container_aliases
                ):
                    tone = aliases.get(attr)
                    if tone is None and mode is not None and attr in roles:
                        tone = roles[attr][mode]
                if tone is not None:
                    bag[i + 7] = 1  # TYPE_REFERENCE
                    struct.pack_into("<I", bag, i + 8, tone)
                    replaced += 1
                    changed = True
            if changed:
                struct.pack_into("<I", head, u16(head, 2) + 4 * index, len(entries))
                entries.extend(bag)
        if entries:
            tables.append(assemble(head, [entries]))
    if not replaced:
        raise ValueError("No matching theme entries")
    # Retain the original string-pool indices used by the copied style bags.
    pkg_header = bytearray(package[:u16(package, 2)])
    pools = [c for c in children if u16(c, 0) == 1]
    struct.pack_into("<I", pkg_header, 268, len(pkg_header))
    struct.pack_into("<I", pkg_header, 276, len(pkg_header) + len(pools[0]))
    spec = next(c for c in children if u16(c, 0) == 0x202 and c[8] == 0x12)
    pkg = assemble(pkg_header, [*pools, spec, *tables])
    header = bytearray(data[:u16(data, 2)])
    struct.pack_into("<I", header, 8, 1)
    return assemble(header, [next(c for c in root if u16(c, 0) == 1), pkg])


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("apk", type=Path)
    parser.add_argument("version")
    parser.add_argument("out", type=Path)
    args = parser.parse_args()
    with zipfile.ZipFile(args.apk) as archive:
        table = archive.read("resources.arsc")
    roles_path = Path(__file__).resolve().parents[1] / "compat/wallpaper-colors.txt"
    args.out.write_bytes(make_table(table, args.version, roles_path))
