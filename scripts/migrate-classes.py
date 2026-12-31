#!/usr/bin/env python3
"""Migrate a FoTok class profile using verified unoc-rs class matches."""

import argparse
import csv
import json
import os
import re
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DEFAULT_PROFILE = ROOT / "compat" / "47.1.3.json"
DESCRIPTOR = re.compile(r"L[\w$-]+(?:/[\w$-]+)*;")


def descriptor(label):
    name, separator, _ = label.partition(" (")
    if not separator or not name.startswith("L") or not name.endswith(";"):
        raise ValueError(f"invalid unoc-rs class label: {label!r}")
    return name


def read_matches(report):
    with (report / "verified.txt").open(encoding="utf-8", newline="") as stream:
        rows = csv.DictReader(stream, delimiter="\t", quoting=csv.QUOTE_NONE)
        if rows.fieldnames != ["old", "new", "score", "status", "reasons"]:
            raise ValueError("unrecognized verified.txt header")
        for row in rows:
            if None in row or None in row.values():
                raise ValueError(
                    f"incomplete verified.txt entry at line {rows.line_num}"
                )
            if row["status"] != "Matched" or not any(
                reason.startswith("verified:") for reason in row["reasons"].split("; ")
            ):
                raise ValueError(
                    f"unverified entry in verified.txt at line {rows.line_num}"
                )
            old = descriptor(row["old"])
            yield old, descriptor(row["new"]), old


def fotok_matches(report):
    with report.open(encoding="utf-8") as stream:
        findings = json.load(stream)
    if not isinstance(findings, dict):
        raise TypeError("expected a FoTok match-classes JSON report")
    for old, finding in findings.items():
        if not isinstance(finding, dict):
            raise TypeError(f"{old}: invalid FoTok finding")
        if finding.get("status") == "role_recovered":
            origin = finding.get("source_role_class")
            target = finding.get("target")
            if not all(isinstance(s, str) and DESCRIPTOR.fullmatch(s) for s in (origin, target)):
                raise ValueError(f"{old}: invalid recovered FoTok class")
            yield old, target, origin
            continue
        if finding.get("status") in {
            "matched",
            "role_matched",
            "unique_member_shape",
            "unoc_verified",
            "unique_constructor",
            "unique_linked_return",
            "rss_getter_contract",
            "rss_protocol_contract",
        } and not finding.get("contract_error"):
            target = finding.get("target")
            if not isinstance(target, str) or not DESCRIPTOR.fullmatch(target):
                raise ValueError(f"{old}: invalid FoTok target")
            yield old, target, old


def source_hooks(profile, version):
    hooks = profile.get("hooks", {})
    if not isinstance(hooks, dict):
        raise ValueError("invalid hooks in source profile")
    if profile["tiktok_version"] == "48.0.4" or version == "48.4.2":
        # Hook roles are the original template descriptors. The first 48.x
        # profile stores their translations in a separate file.
        path = ROOT / "compat" / "48.0.4" / "hooks.json"
        bundled = json.loads(path.read_text(encoding="utf-8"))
        if not hooks and profile["tiktok_version"] == "48.0.4":
            hooks = bundled
        elif not hooks and profile["tiktok_version"] == "47.1.3":
            hooks = {role: role for role in bundled}
        if hooks.keys() != bundled.keys():
            raise ValueError("source hook roles do not match the bundled hooks")
    for role, name in hooks.items():
        if not (
            DESCRIPTOR.fullmatch(role)
            and isinstance(name, str)
            and DESCRIPTOR.fullmatch(name)
        ):
            raise ValueError(f"invalid source hook {role!r}")
    if len(set(hooks.values())) != len(hooks):
        raise ValueError("multiple hooks use the same source class")
    return hooks


def migrate(profile, pairs, version, reviewed):
    classes = profile["classes"]
    bundled = json.loads(DEFAULT_PROFILE.read_text(encoding="utf-8"))
    keys = set(bundled["classes"])
    # TikTok 48.4.2 has a single photo comment handler.
    if profile["tiktok_version"] == "48.4.2":
        keys.discard("photo_comment_like_v2")
    legacy = {key for key in keys if not DESCRIPTOR.fullmatch(key)}
    if not isinstance(classes, dict) or set(classes) not in (keys, legacy):
        raise ValueError("source class roles do not match the bundled profile")
    if set(classes) == legacy and profile["tiktok_version"] == bundled["tiktok_version"]:
        classes = {**bundled["classes"], **classes}
    if version == "48.4.2":
        classes = classes.copy()
        classes.pop("photo_comment_like_v2", None)
        legacy.discard("photo_comment_like_v2")
    elif "photo_comment_like_v2" not in classes:
        raise ValueError("target version requires photo_comment_like_v2")
    if not all(
        isinstance(value, str) and DESCRIPTOR.fullmatch(value)
        for value in classes.values()
    ):
        raise ValueError("invalid class descriptor in source profile")
    hooks = profile["hooks"]
    for role in hooks.keys() & classes.keys():
        if hooks[role] != classes[role]:
            raise ValueError(f"hook and template disagree for {role}")
    roles = {**classes, **hooks}
    if not isinstance(reviewed, dict) or reviewed.keys() - roles.keys():
        raise ValueError(
            "manual decisions must map known class roles to target descriptors"
        )
    wanted = set(roles.values())
    matches = {}
    seen_targets = {}
    ambiguous_targets = set()
    for old, new, origin in pairs:
        if seen_targets.setdefault(new, origin) != origin:
            ambiguous_targets.add(new)
        if old in wanted:
            matches[old] = None if old in matches else (new, origin)

    updated = {}
    failures = []
    for role, old in roles.items():
        if role in reviewed:
            target = reviewed[role]
            if not isinstance(target, str) or not DESCRIPTOR.fullmatch(target):
                raise ValueError(f"{role}: invalid reviewed descriptor {target!r}")
            updated[role] = target
        elif old not in matches:
            failures.append(f"{role} ({old}): no verified match")
        elif matches[old] is None or matches[old][0] in ambiguous_targets:
            failures.append(f"{role} ({old}): ambiguous verified match")
        elif matches[old][1] != old and not DESCRIPTOR.fullmatch(role):
            failures.append(f"{role} ({old}): recovered template role requires review")
        else:
            updated[role] = matches[old][0]
    if failures:
        raise ValueError("\n".join(failures))
    for role, name in updated.items():
        if not DESCRIPTOR.fullmatch(name):
            raise ValueError(f"{role}: unsupported target class descriptor {name!r}")
    if len({updated[role] for role in legacy}) != len(legacy):
        raise ValueError("multiple roles resolve to the same target class")
    migrated = {
        "tiktok_version": version,
        "classes": {role: updated[role] for role in classes},
    }
    if hooks:
        if len(set(updated.values())) != len(updated):
            raise ValueError("multiple hook or class roles resolve to the same target")
        migrated["hooks"] = {role: updated[role] for role in hooks}
    if version == "48.4.2":
        migrated["bridge_adapter"] = version
    elif "bridge_adapter" in profile:
        migrated["bridge_adapter"] = profile["bridge_adapter"]
    return migrated


def write_profile(path, profile):
    path.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.NamedTemporaryFile(
        dir=path.parent, mode="w", encoding="utf-8"
    ) as temp:
        json.dump(profile, temp, indent=2, ensure_ascii=False)
        temp.write("\n")
        temp.flush()
        os.link(temp.name, path)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--profile", type=Path, default=DEFAULT_PROFILE, help="source class profile"
    )
    parser.add_argument(
        "--to-version", required=True, help="TikTok version of the new APK"
    )
    parser.add_argument(
        "--out", type=Path, required=True, help="new profile path (must not exist)"
    )
    source = parser.add_mutually_exclusive_group(required=True)
    source.add_argument(
        "--apks", nargs=2, metavar=("OLD", "NEW"), help="APKs or split bundles"
    )
    source.add_argument("--report", type=Path, help="existing unoc-rs report directory")
    source.add_argument(
        "--fotok-report",
        type=Path,
        help="JSON produced by fotok match-classes --profile SOURCE_PROFILE",
    )
    parser.add_argument(
        "--reviewed",
        type=Path,
        help="JSON object of manually verified role-to-descriptor mappings",
    )
    parser.add_argument(
        "--unoc",
        default=os.environ.get("UNOC_BIN", "unoc-rs"),
        help="unoc-rs executable",
    )
    args = parser.parse_args()
    if not args.to_version.strip():
        parser.error("--to-version must not be empty")
    if args.out.exists():
        parser.error(f"output already exists: {args.out}")
    with args.profile.open(encoding="utf-8") as stream:
        profile = json.load(stream)
    if (
        not isinstance(profile, dict)
        or not isinstance(profile.get("tiktok_version"), str)
        or not profile["tiktok_version"].strip()
    ):
        parser.error("missing TikTok version in source profile")
    reviewed = (
        json.loads(args.reviewed.read_text(encoding="utf-8")) if args.reviewed else {}
    )
    report = args.report
    if args.apks:
        build_dir = Path(os.environ.get("WORKDIR") or ROOT / "build")
        reports = build_dir / "reports" / "unoc"
        reports.mkdir(parents=True, exist_ok=True)
        report = Path(tempfile.mkdtemp(dir=reports, prefix="compare-"))
        print(f"unoc-rs report: {report}", file=sys.stderr, flush=True)
        subprocess.run(
            [
                args.unoc,
                *args.apks,
                "--verified-only",
                "--no-html",
                "--no-json",
                "--no-proguard",
                "--output",
                str(report),
            ],
            check=True,
        )
    pairs = (
        fotok_matches(args.fotok_report) if args.fotok_report else read_matches(report)
    )
    profile["hooks"] = source_hooks(profile, args.to_version)
    updated = migrate(profile, pairs, args.to_version, reviewed)
    write_profile(args.out, updated)
    old_roles = {**profile["classes"], **profile["hooks"]}
    for role, new in {**updated["classes"], **updated.get("hooks", {})}.items():
        source = (
            "manual"
            if role in reviewed
            else ("FoTok" if args.fotok_report else "unoc-rs")
        )
        print(f"{role}: {old_roles.get(role, role)} -> {new} ({source})")
    print(f"{profile['tiktok_version']} -> {args.to_version}: {args.out}")


if __name__ == "__main__":
    try:
        main()
    except (
        OSError,
        TypeError,
        ValueError,
        KeyError,
        subprocess.CalledProcessError,
    ) as error:
        sys.exit(f"class migration failed: {error}")
