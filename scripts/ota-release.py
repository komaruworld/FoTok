#!/usr/bin/env python3
"""Prepare signed FoTok OTA inventories and publish immutable release assets."""

import argparse
import base64
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import tempfile


MANIFEST = "ota.json"
CHANNELS = ("stable", "beta")
MAX_HISTORY = 4
MAX_PATCHES = 24
HASH = re.compile(r"[0-9a-f]{64}")
TAG = re.compile(r"(?:v[0-9][0-9A-Za-z._-]*|ota-beta-[0-9]+)")
REPOSITORY = re.compile(r"[0-9A-Za-z_.-]+/[0-9A-Za-z_.-]+")


def command(*args, data=None):
    return subprocess.run(args, input=data, stdout=subprocess.PIPE, check=True).stdout


def json_bytes(value):
    return (json.dumps(value, ensure_ascii=False, sort_keys=True, separators=(",", ":"))
            + "\n").encode()


def file_metadata(path):
    with path.open("rb") as stream:
        return {
            "sha256": hashlib.file_digest(stream, "sha256").hexdigest(),
            "size": stream.tell(),
        }


def asset_url(repo, tag, name):
    return f"https://github.com/{repo}/releases/download/{tag}/{name}"


def validate_asset(repo, asset, extension):
    digest = asset["sha256"]
    if not HASH.fullmatch(digest) or type(asset["size"]) is not int or asset["size"] <= 0:
        raise ValueError("Invalid asset digest or size")
    prefix = f"https://github.com/{repo}/releases/download/"
    if not asset["url"].startswith(prefix):
        raise ValueError("Unexpected OTA download host")
    tag, _, filename = asset["url"][len(prefix):].partition("/")
    if not TAG.fullmatch(tag) or filename != f"fotok-{digest}.{extension}":
        raise ValueError("Unexpected OTA release tag or asset name")
    return tag, filename


def sign(payload, key):
    serialized = json_bytes(payload)
    signature = command("openssl", "dgst", "-sha256", "-sign", key, data=serialized)
    return json_bytes({
        "payload": base64.b64encode(serialized).decode(),
        "signature": base64.b64encode(signature).decode(),
    })


def verify(envelope, public_key, repo):
    document = json.loads(envelope)
    serialized = base64.b64decode(document["payload"], validate=True)
    signature = base64.b64decode(document["signature"], validate=True)
    with tempfile.TemporaryDirectory() as directory:
        signature_path = Path(directory) / "signature"
        signature_path.write_bytes(signature)
        command("openssl", "dgst", "-sha256", "-keyform", "DER", "-verify",
                public_key, "-signature", signature_path, data=serialized)
    payload = json.loads(serialized)
    if (payload["schema"] != 1 or payload["channel"] not in CHANNELS
            or type(payload["sequence"]) is not int or payload["sequence"] <= 0):
        raise ValueError("Invalid OTA inventory")
    latest = payload["latest"]
    validate_asset(repo, latest, "apk")
    if (any(type(latest[key]) is not int or latest[key] <= 0
            for key in ("order", "version_code"))
            or not re.fullmatch(r"[0-9a-f]{40}", latest["build"])
            or not isinstance(latest["notes"], str)
            or not isinstance(latest["version"], str)):
        raise ValueError("Invalid OTA build")
    patches = payload["patches"]
    if not isinstance(patches, list) or len(patches) > MAX_PATCHES:
        raise ValueError("Invalid patch history")
    for patch in patches:
        validate_asset(repo, patch, "patch")
        if (not HASH.fullmatch(patch["from_sha256"]) or not HASH.fullmatch(patch["to_sha256"])
                or patch["from_sha256"] == patch["to_sha256"]
                or type(patch["target_size"]) is not int or patch["target_size"] <= 0):
            raise ValueError("Invalid OTA patch edge")
    return payload


def gh_download(repo, tag, name, path):
    command("gh", "release", "download", tag, "--repo", repo, "--pattern", name,
            "--output", path)


def release_history(repo, work, public_key):
    releases = json.loads(command("gh", "api", "--paginate", "--slurp",
                                 f"repos/{repo}/releases?per_page=100"))
    history = []
    for release in (item for page in releases for item in page):
        tag = release["tag_name"]
        if (not release.get("immutable") or release["draft"] or not TAG.fullmatch(tag)
                or not any(a["name"] == MANIFEST for a in release["assets"])):
            continue
        path = work / f"{tag}.json"
        path.unlink(missing_ok=True)
        gh_download(repo, tag, MANIFEST, path)
        envelope = path.read_bytes()
        payload = verify(envelope, public_key, repo)
        channel = "beta" if tag.startswith("ota-beta-") else "stable"
        if payload["channel"] != channel or validate_asset(repo, payload["latest"], "apk")[0] != tag:
            raise ValueError(f"Inventory does not belong to release {tag}")
        history.append((payload, envelope))
    return sorted(history, key=lambda pair: pair[0]["sequence"], reverse=True)


def release_asset(path, metadata, args, extension):
    name = f"fotok-{metadata['sha256']}.{extension}"
    destination = args.output / name
    if path != destination:
        shutil.copyfile(path, destination)
    return {**metadata, "url": asset_url(args.repo, args.tag, name)}


def prepare(args, history, bases, key):
    args.output.mkdir(parents=True, exist_ok=False)
    latest = release_asset(args.apk, file_metadata(args.apk), args, "apk")
    latest.update(version=args.version, version_code=args.version_code, order=args.order,
                  build=args.build, profile=args.profile,
                  notes=args.notes_file.read_text()[:4096] if args.notes_file else "")
    edges = {}
    with tempfile.TemporaryDirectory() as directory:
        patch = Path(directory) / "update.patch"
        reconstructed = Path(directory) / "reconstructed.apk"
        for older, apk in bases:
            if file_metadata(apk) != {key: older[key] for key in ("sha256", "size")}:
                raise ValueError("Downloaded base differs from signed OTA metadata")
            if older["sha256"] == latest["sha256"]:
                continue
            patch.unlink(missing_ok=True)
            command(args.fotok, "ota-create", "--base", apk, "--target", args.apk, "--out", patch)
            metadata = file_metadata(patch)
            if metadata["size"] >= latest["size"]:
                continue
            reconstructed.unlink(missing_ok=True)
            command(args.fotok, "ota-apply", "--base", apk, "--patch", patch,
                    "--out", reconstructed)
            if file_metadata(reconstructed) != {key: latest[key] for key in ("sha256", "size")}:
                raise ValueError("OTA patch reconstructed a different APK")
            edge = release_asset(patch, metadata, args, "patch")
            edge.update(from_sha256=older["sha256"], to_sha256=latest["sha256"],
                        target_size=latest["size"])
            edges[(edge["from_sha256"], edge["to_sha256"])] = edge
    for payload in history[:MAX_HISTORY]:
        for edge in payload["patches"]:
            edges.setdefault((edge["from_sha256"], edge["to_sha256"]), edge)
    reachable = {latest["sha256"]}
    selected = []
    # Keep only useful edges and prioritize the paths nearest the current build.
    while len(selected) < MAX_PATCHES:
        next_edge = next((edge for edge in edges.values()
                          if edge["to_sha256"] in reachable and edge not in selected), None)
        if next_edge is None:
            break
        selected.append(next_edge)
        reachable.add(next_edge["from_sha256"])
    payload = {"schema": 1, "channel": args.channel, "sequence": args.sequence,
               "latest": latest, "patches": selected}
    envelope = sign(payload, key)
    verify(envelope, args.public_key, args.repo)
    (args.output / MANIFEST).write_bytes(envelope)


def eligible_bases(args, history, work):
    seen = set()
    bases = []
    for payload in history:
        latest = payload["latest"]
        digest = latest["sha256"]
        if (digest in seen or latest["order"] >= args.order
                or latest["version_code"] > args.version_code):
            continue
        tag, name = validate_asset(args.repo, latest, "apk")
        path = work / name
        gh_download(args.repo, tag, name, path)
        bases.append((latest, path))
        seen.add(digest)
        if len(bases) == MAX_HISTORY:
            break
    return bases


def certificate_digests(apk):
    output = command("apksigner", "verify", "--min-sdk-version", "24", "--print-certs", apk).decode()
    digests = sorted(set(re.findall(
        r"^(?:Signer #[0-9]+|V[0-9.]+ Signer:) certificate SHA-256 digest: ([0-9a-f]{64})$",
        output, re.MULTILINE)))
    if not digests:
        raise ValueError("APK certificate digest missing")
    return digests


def promote_beta(args, history, work):
    for payload in history:
        latest = payload["latest"]
        if (payload["channel"] != "beta" or latest["build"] != args.build
                or latest.get("profile") != args.profile
                or latest["version_code"] != args.version_code):
            continue
        tag, name = validate_asset(args.repo, latest, "apk")
        promoted = work / "promoted.apk"
        gh_download(args.repo, tag, name, promoted)
        if file_metadata(promoted) != {key: latest[key] for key in ("sha256", "size")}:
            raise ValueError("Promoted APK differs from signed OTA metadata")
        if certificate_digests(promoted) != certificate_digests(args.apk):
            raise ValueError("Promoted beta APK uses a different signing certificate")
        args.apk = promoted
        args.order = latest["order"]
        return


def publish(args, key, work):
    history = release_history(args.repo, work, args.public_key)
    current = next((entry for entry in history if entry[0]["channel"] == args.channel), None)
    if current and current[0]["sequence"] >= args.sequence:
        print("Skipping superseded or already published OTA build.")
    else:
        inventories = [payload for payload, _ in history]
        if args.channel == "stable":
            promote_beta(args, inventories, work)
            beta = next((p["latest"] for p in inventories if p["channel"] == "beta"), None)
            if (args.order == args.sequence and beta and beta["build"] != args.build
                    and is_ancestor(args.build, beta["build"])):
                raise ValueError("An older stable commit requires its original beta APK")
        if current and (current[0]["latest"]["version_code"] > args.version_code
                        or current[0]["latest"]["order"] > args.order):
            raise ValueError("OTA build would go backwards within the channel")
        if current and current[0]["latest"]["build"] != args.build:
            if is_ancestor(args.build, current[0]["latest"]["build"]):
                raise ValueError("OTA commit predates the current channel release")
        prepare(args, inventories, eligible_bases(args, inventories, work), key)
        release_args = ("--repo", args.repo)
        # A failed upload leaves a draft. Upload again before making it visible.
        existing = subprocess.run(
            ("gh", "release", "view", args.tag, *release_args, "--json", "isDraft"),
            stdout=subprocess.PIPE, stderr=subprocess.PIPE, check=False)
        if existing.returncode == 0:
            if not json.loads(existing.stdout)["isDraft"]:
                raise ValueError("Select an unpublished immutable release tag for OTA")
        else:
            flags = ("--prerelease", "--target", args.build) if args.channel == "beta" else ("--verify-tag",)
            command("gh", "release", "create", args.tag, *release_args, "--draft", *flags,
                    "--title", args.tag, "--notes", args.notes_file.read_text()[:4096] if args.notes_file else "")
        command("gh", "release", "upload", args.tag, *sorted(args.output.iterdir()),
                *release_args, "--clobber")
        command("gh", "release", "edit", args.tag, *release_args, "--draft=false",
                "--latest=" + ("false" if args.channel == "beta" else "true"))
        history = release_history(args.repo, work, args.public_key)
        if not any(payload["channel"] == args.channel and payload["sequence"] == args.sequence
                   for payload, _ in history):
            raise ValueError("Enable immutable releases before publishing FoTok OTA")
    args.pages.mkdir(parents=True, exist_ok=False)
    for channel in CHANNELS:
        current = next((envelope for payload, envelope in history if payload["channel"] == channel), None)
        if current is not None:
            (args.pages / f"{channel}.json").write_bytes(current)


def is_ancestor(ancestor, descendant):
    status = subprocess.run(
        ("git", "merge-base", "--is-ancestor", ancestor, descendant), check=False).returncode
    if status not in (0, 1):
        raise ValueError("Could not compare OTA commit history")
    return status == 0


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("mode", choices=("prepare", "publish"))
    parser.add_argument("--repo", required=True)
    parser.add_argument("--channel", choices=CHANNELS, required=True)
    parser.add_argument("--tag", required=True)
    parser.add_argument("--sequence", type=int, required=True)
    parser.add_argument("--build", required=True)
    parser.add_argument("--version", required=True)
    parser.add_argument("--profile", required=True)
    parser.add_argument("--version-code", type=int, required=True)
    parser.add_argument("--apk", type=Path, required=True)
    parser.add_argument("--base", type=Path)
    parser.add_argument("--history", type=Path)
    parser.add_argument("--fotok", type=Path, default=Path("target/release/fotok"))
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--notes-file", type=Path)
    parser.add_argument("--pages", type=Path)
    args = parser.parse_args()
    args.order = args.sequence
    if (not REPOSITORY.fullmatch(args.repo) or not TAG.fullmatch(args.tag)
            or (args.channel == "beta") != args.tag.startswith("ota-beta-")
            or args.mode == "publish" and (not args.pages or args.base or args.history)
            or args.mode == "prepare" and bool(args.base) != bool(args.history)):
        parser.error("Invalid repository, channel tag or mode arguments")
    with tempfile.TemporaryDirectory() as directory:
        work = Path(directory)
        key = work / "private.pem"
        key.write_bytes(base64.b64decode(os.environ["FOTOK_OTA_PRIVATE_KEY"], validate=True))
        args.public_key = work / "public.der"
        args.public_key.write_bytes(base64.b64decode(os.environ["FOTOK_OTA_PUBLIC_KEY"], validate=True))
        if command("openssl", "pkey", "-in", key, "-pubout", "-outform", "DER") != args.public_key.read_bytes():
            raise ValueError("OTA private key differs from the APK's public key")
        if args.mode == "publish":
            publish(args, key, work)
        elif args.history:
            history = verify(args.history.read_bytes(), args.public_key, args.repo)
            if (history["latest"]["order"] >= args.sequence
                    or history["latest"]["version_code"] > args.version_code):
                raise ValueError("OTA build must be newer than its base")
            prepare(args, [history], [(history["latest"], args.base)], key)
        else:
            prepare(args, [], [], key)


if __name__ == "__main__":
    main()
