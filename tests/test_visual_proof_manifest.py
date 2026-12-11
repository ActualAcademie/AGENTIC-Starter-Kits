import json
import subprocess
import tempfile
import unittest
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
EXPECTED = "a" * 40


class VisualProofManifestTests(unittest.TestCase):
    def run_proof(self, kit, mutate=None):
        script = ROOT / f"starter-kit-{kit}/.{kit}/scripts/validate-visual-proof.sh"
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            (root / "capture.png").write_bytes(b"playwright-capture")
            proof = {
                "source_sha": EXPECTED,
                "served_sha": EXPECTED,
                "image_digest": "sha256:" + "b" * 64,
                "build_artifact": "frontend:sha-" + EXPECTED,
                "service": "frontend",
                "service_observation": "reachable",
                "observer_context": "authorized-playwright-session",
                "test_result": "pass",
                "url": "http://127.0.0.1:4173/dashboard",
                "route": "/dashboard",
                "viewport": {"width": 1280, "height": 800},
                "capture_tool": "playwright",
                "capture_path": "capture.png",
                "captured_at": "2026-12-06T12:00:00Z",
                "claim": "visual",
                "data_mode": "synthetic",
                "auth_state": "not-claimed",
                "api_intercepts": 1,
                "business_path": "not-claimed",
            }
            if mutate:
                mutate(proof)
            manifest = root / "proof.json"
            manifest.write_text(json.dumps(proof), encoding="utf-8")
            return subprocess.run(
                ["bash", str(script), str(manifest), EXPECTED],
                text=True,
                capture_output=True,
                check=False,
            )

    def test_visual_proof_accepts_current_revision_and_marks_synthetic_scope(self):
        for kit in ("codex", "claude"):
            with self.subTest(kit=kit):
                result = self.run_proof(kit)
                self.assertEqual(result.returncode, 0, result.stderr)
                self.assertIn("VISUAL-PROOF PASS", result.stdout)
                self.assertIn("aucune preuve d'authentification", result.stdout)

    def test_stale_served_revision_is_not_proven(self):
        for kit in ("codex", "claude"):
            with self.subTest(kit=kit):
                result = self.run_proof(kit, lambda proof: proof.update(served_sha="f" * 40))
                self.assertNotEqual(result.returncode, 0)
                self.assertIn("NOT PROVEN: preuve périmée", result.stderr)

    def test_synthetic_or_intercepted_evidence_cannot_prove_authenticated_flow(self):
        for kit in ("codex", "claude"):
            with self.subTest(kit=kit):
                def claim_auth(proof):
                    proof.update(claim="authenticated-flow", auth_state="authenticated", business_path="completed")

                result = self.run_proof(kit, claim_auth)
                self.assertNotEqual(result.returncode, 0)
                self.assertIn("NOT PROVEN: un parcours authentifié", result.stderr)

    def test_missing_capture_is_not_proven(self):
        for kit in ("codex", "claude"):
            with self.subTest(kit=kit):
                result = self.run_proof(kit, lambda proof: proof.update(capture_path="missing.png"))
                self.assertNotEqual(result.returncode, 0)
                self.assertIn("NOT PROVEN: capture Playwright absente", result.stderr)


if __name__ == "__main__":
    unittest.main()
