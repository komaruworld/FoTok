import base64
import importlib.util
import json
from pathlib import Path
import subprocess
import tempfile
from types import SimpleNamespace
import unittest
from unittest import mock


SPEC = importlib.util.spec_from_file_location(
    "ota_release", Path(__file__).with_name("ota-release.py"))
OTA = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(OTA)


class OtaReleaseTest(unittest.TestCase):
    def setUp(self):
        directory = tempfile.TemporaryDirectory()
        self.addCleanup(directory.cleanup)
        self.root = Path(directory.name)
        self.repo = "owner/project"
        self.key = self.root / "key.pem"
        self.public = self.root / "public.der"
        subprocess.run(["openssl", "genpkey", "-algorithm", "RSA", "-pkeyopt",
                        "rsa_keygen_bits:2048", "-out", self.key], check=True,
                       stderr=subprocess.DEVNULL)
        self.public.write_bytes(OTA.command(
            "openssl", "pkey", "-in", self.key, "-pubout", "-outform", "DER"))

    def args(self, tag, sequence, apk):
        return SimpleNamespace(
            apk=apk, repo=self.repo, tag=tag, order=sequence, sequence=sequence,
            version="1.0", version_code=100, profile="48.0.4", build="a" * 40,
            channel="beta", notes_file=None, output=self.root / tag,
            public_key=self.public, fotok="fotok")

    def test_signed_inventory_rejects_modified_payload(self):
        apk = self.root / "app.apk"
        apk.write_bytes(b"APK" * 100)
        args = self.args("ota-beta-1", 1, apk)
        OTA.prepare(args, [], [], self.key)
        serialized = (args.output / OTA.MANIFEST).read_bytes()
        payload = OTA.verify(serialized, self.public, self.repo)
        self.assertEqual(payload["latest"]["size"], 300)
        self.assertEqual(payload["latest"]["order"], 1)
        modified = json.loads(serialized)
        payload["sequence"] = 2
        modified["payload"] = base64.b64encode(OTA.json_bytes(payload)).decode()
        with self.assertRaises(subprocess.CalledProcessError):
            OTA.verify(OTA.json_bytes(modified), self.public, self.repo)

    def test_reads_both_apksigner_certificate_formats(self):
        digest = "d" * 64
        for signer in ("Signer #1", "V3.0 Signer:"):
            output = f"{signer} certificate SHA-256 digest: {digest}\n".encode()
            with mock.patch.object(OTA, "command", return_value=output):
                self.assertEqual(OTA.certificate_digests(self.root / "sample.apk"), [digest])

    def test_patch_edges_reconstruct_exact_target(self):
        base = self.root / "base.apk"
        base.write_bytes(b"APK1" * 100)
        args = self.args("ota-beta-1", 1, base)
        OTA.prepare(args, [], [], self.key)
        previous = OTA.verify((args.output / OTA.MANIFEST).read_bytes(),
                              self.public, self.repo)
        target = self.root / "target.apk"
        target.write_bytes(b"APK2" * 100)
        args = self.args("ota-beta-2", 2, target)
        original_command = OTA.command

        def fake_cli(*argv, data=None):
            if argv[0] != "fotok":
                return original_command(*argv, data=data)
            path = argv[argv.index("--out") + 1]
            path.write_bytes(b"delta" if argv[1] == "ota-create" else target.read_bytes())

        with mock.patch.object(OTA, "command", side_effect=fake_cli):
            OTA.prepare(args, [previous], [(previous["latest"], base)], self.key)
        payload = OTA.verify((args.output / OTA.MANIFEST).read_bytes(),
                             self.public, self.repo)
        edge, = payload["patches"]
        self.assertEqual(edge["from_sha256"], previous["latest"]["sha256"])
        self.assertEqual(edge["to_sha256"], payload["latest"]["sha256"])
        self.assertEqual(edge["target_size"], 400)
        self.assertEqual(edge["size"], 5)

        base.write_bytes(b"tampered")
        args = self.args("ota-beta-3", 3, target)
        with self.assertRaisesRegex(ValueError, "differs from signed"):
            OTA.prepare(args, [previous], [(previous["latest"], base)], self.key)


if __name__ == "__main__":
    unittest.main()
