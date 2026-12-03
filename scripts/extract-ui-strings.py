#!/usr/bin/env python3
"""Extract likely TikTok UI/button strings from decoded smali and resources."""

from __future__ import annotations

import argparse
import json
import os
import re
import sys
import xml.etree.ElementTree as ET
from dataclasses import asdict, dataclass
from pathlib import Path
from typing import Iterable


ROOT = Path(__file__).resolve().parents[1]
BUILD_DIR = Path(os.environ.get("WORKDIR") or ROOT / "build")
TMP_ROOT = Path(os.environ.get("TMP_ROOT") or BUILD_DIR / "tmp")

BUTTON_METHODS = {
    "setText",
    "setTitle",
    "setHint",
    "setContentDescription",
    "setLabel",
    "setSubtitle",
}

UI_CLASS_HINTS = (
    "Button",
    "TextView",
    "TuxTextView",
    "TuxButton",
    "ImageView",
    "View",
    "Menu",
    "Dialog",
    "Toast",
)

RESOURCE_NAME_HINT = re.compile(
    r"(button|btn|action|cta|menu|tab|title|subtitle|desc|label|hint|toast|dialog|"
    r"ok|cancel|confirm|close|continue|next|back|done|save|send|share|follow|like|"
    r"comment|profile|login|signup|search|settings)",
    re.IGNORECASE,
)
HEX_COLOR_RE = re.compile(r"^#[0-9a-fA-F]{6}(?:[0-9a-fA-F]{2})?$")
PRINTF_RE = re.compile(r"^%[,.0-9]*[a-zA-Z]$")
TECHNICAL_TEXT_RE = re.compile(
    r"(deepEquals|castValue|cachedValue|java\.|kotlin\.|android\.|"
    r"^[L]\w[\w/$]+;$|[\\^{}[\]<>])"
)

CONST_STRING_RE = re.compile(
    r"^\s*const-string(?:/jumbo)?\s+(?P<reg>[vp]\d+),\s+\"(?P<value>.*)\"\s*$"
)
INVOKE_RE = re.compile(
    r"^\s*invoke-\w+\s+\{(?P<args>[^}]*)\},\s+"
    r"(?P<class>L[^;]+;)->(?P<method>[^\(]+)\((?P<sig>[^\)]*)\).*$"
)
CLASS_RE = re.compile(r"^\.class\s+.*?\s+(?P<class>L[^;]+;)")
METHOD_RE = re.compile(r"^\.method\b")
END_METHOD_RE = re.compile(r"^\.end method\b")


@dataclass(frozen=True)
class UiString:
    kind: str
    text: str
    owner: str
    method: str
    source: str
    line: int
    resource_name: str = ""


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description=(
            "Extract likely UI/button labels from decoded TikTok smali and res files."
        )
    )
    parser.add_argument(
        "paths",
        nargs="*",
        type=Path,
        help="Decoded roots or files. Defaults to smali-* and apk-*/res under build/tmp.",
    )
    parser.add_argument(
        "-o",
        "--output",
        type=Path,
        default=BUILD_DIR / "reports" / "tiktok-buttons.tsv",
        help="Output path. Default: build/reports/tiktok-buttons.tsv",
    )
    parser.add_argument(
        "--json",
        action="store_true",
        help="Write JSON instead of TSV.",
    )
    parser.add_argument(
        "--all-res-strings",
        action="store_true",
        help="Include every res string, not just UI-looking resource names.",
    )
    parser.add_argument(
        "--min-len",
        type=int,
        default=2,
        help="Minimum text length. Default: 2.",
    )
    return parser.parse_args()


def count_files(path: Path, suffix: str) -> int:
    try:
        return sum(1 for _ in path.rglob(f"*{suffix}"))
    except OSError:
        return 0


def largest_dirs(pattern: str, suffix: str, limit: int = 2) -> list[Path]:
    candidates = [p for p in TMP_ROOT.glob(pattern) if p.is_dir()]
    return [
        path
        for path, count in sorted(
            ((p, count_files(p, suffix)) for p in candidates),
            key=lambda item: (item[1], item[0].stat().st_mtime),
            reverse=True,
        )[:limit]
        if count > 0
    ]


def default_paths() -> list[Path]:
    paths: list[Path] = []
    for root in largest_dirs("smali-*", ".smali", limit=1):
        paths.extend(p for p in root.iterdir() if p.is_dir() and p.name.startswith("smali"))
    for root in largest_dirs("apk-*", ".xml", limit=1):
        res = root / "res"
        if res.is_dir():
            paths.append(res)
    return paths


def iter_files(paths: Iterable[Path], suffixes: tuple[str, ...]) -> Iterable[Path]:
    for path in paths:
        if path.is_file() and path.name.endswith(suffixes):
            yield path
        elif path.is_dir():
            for suffix in suffixes:
                yield from path.rglob(f"*{suffix}")


def source_name(path: Path) -> str:
    return str(path.relative_to(ROOT) if path.is_relative_to(ROOT) else path)


def decode_smali_string(value: str) -> str:
    value = value.replace(r"\"", '"')
    value = value.replace(r"\n", "\n").replace(r"\t", "\t").replace(r"\r", "\r")

    def replace_unicode(match: re.Match[str]) -> str:
        try:
            return chr(int(match.group(1), 16))
        except ValueError:
            return match.group(0)

    return re.sub(r"\\u([0-9a-fA-F]{4})", replace_unicode, value).replace(r"\\", "\\")


def clean_text(value: str) -> str:
    return " ".join(value.replace("\t", " ").replace("\r", " ").split())


def is_useful_text(value: str, min_len: int) -> bool:
    if len(value) < min_len:
        return False
    if value[0] in "#%&*,.:;=+/":
        return False
    if "%" in value:
        return False
    if HEX_COLOR_RE.match(value) or PRINTF_RE.match(value):
        return False
    if value.startswith("L") and value.endswith(";"):
        return False
    if value.startswith(("http://", "https://", "content://", "file://")):
        return False
    if "/" in value and not any(ch.isspace() for ch in value):
        return False
    if TECHNICAL_TEXT_RE.search(value) and " " not in value:
        return False
    return any(ch.isalpha() for ch in value)


def extract_smali(paths: list[Path], min_len: int) -> list[UiString]:
    results: list[UiString] = []
    for file_path in iter_files(paths, (".smali",)):
        strings: dict[str, str] = {}
        owner = ""
        in_method = False
        try:
            handle = file_path.open(encoding="utf-8", errors="replace")
        except OSError:
            continue
        with handle:
            for line_no, line in enumerate(handle, start=1):
                class_match = CLASS_RE.match(line)
                if class_match:
                    owner = class_match.group("class")
                    continue
                if METHOD_RE.match(line):
                    strings.clear()
                    in_method = True
                    continue
                if END_METHOD_RE.match(line):
                    strings.clear()
                    in_method = False
                    continue
                if not in_method:
                    continue
                const_match = CONST_STRING_RE.match(line)
                if const_match:
                    strings[const_match.group("reg")] = clean_text(
                        decode_smali_string(const_match.group("value"))
                    )
                    continue
                invoke_match = INVOKE_RE.match(line)
                if not invoke_match:
                    continue
                method = invoke_match.group("method")
                target_class = invoke_match.group("class")
                if method not in BUTTON_METHODS:
                    continue
                if not any(hint in target_class for hint in UI_CLASS_HINTS):
                    continue
                args = [arg.strip() for arg in invoke_match.group("args").split(",")]
                for reg in reversed(args):
                    text = strings.get(reg)
                    if text and is_useful_text(text, min_len):
                        results.append(
                            UiString(
                                kind="smali",
                                text=text,
                                owner=owner or target_class,
                                method=method,
                                source=source_name(file_path),
                                line=line_no,
                            )
                        )
                        break
    return results


def xml_text(element: ET.Element) -> str:
    parts: list[str] = []
    if element.text:
        parts.append(element.text)
    for child in element:
        parts.append(xml_text(child))
        if child.tail:
            parts.append(child.tail)
    return clean_text("".join(parts))


def extract_resources(paths: list[Path], min_len: int, all_strings: bool) -> list[UiString]:
    results: list[UiString] = []
    for file_path in iter_files(paths, (".xml",)):
        if not file_path.name.endswith(".xml"):
            continue
        try:
            root = ET.parse(file_path).getroot()
        except (ET.ParseError, OSError):
            continue
        for element in root.iter():
            if element.tag not in {"string", "item"}:
                continue
            name = element.attrib.get("name", "")
            text = xml_text(element)
            if not text or not is_useful_text(text, min_len):
                continue
            if not all_strings and not RESOURCE_NAME_HINT.search(name):
                continue
            results.append(
                UiString(
                    kind="res",
                    text=text,
                    owner=element.tag,
                    method="resource",
                    source=source_name(file_path),
                    line=0,
                    resource_name=name,
                )
            )
    return results


def dedupe(items: Iterable[UiString]) -> list[UiString]:
    seen: set[tuple[str, str, str, str]] = set()
    unique: list[UiString] = []
    for item in items:
        key = (item.kind, item.text, item.owner, item.resource_name)
        if key in seen:
            continue
        seen.add(key)
        unique.append(item)
    return sorted(unique, key=lambda item: (item.text.casefold(), item.kind, item.source))


def write_output(items: list[UiString], output: Path, as_json: bool) -> None:
    output.parent.mkdir(parents=True, exist_ok=True)
    if as_json:
        output.write_text(
            json.dumps([asdict(item) for item in items], ensure_ascii=False, indent=2) + "\n",
            encoding="utf-8",
        )
        return
    header = "kind\ttext\tresource_name\towner\tmethod\tsource\tline\n"
    rows = [
        "\t".join(
            [
                item.kind,
                item.text.replace("\t", " "),
                item.resource_name,
                item.owner,
                item.method,
                item.source,
                str(item.line),
            ]
        )
        for item in items
    ]
    output.write_text(header + "\n".join(rows) + ("\n" if rows else ""), encoding="utf-8")


def main() -> int:
    args = parse_args()
    paths = args.paths or default_paths()
    if not paths:
        print(
            "No input paths found. Pass decoded smali/apktool roots explicitly.",
            file=sys.stderr,
        )
        return 2
    items = dedupe(
        [
            *extract_smali(paths, args.min_len),
            *extract_resources(paths, args.min_len, args.all_res_strings),
        ]
    )
    write_output(items, args.output, args.json)
    print(f"Wrote {len(items)} UI string candidates to {args.output}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
