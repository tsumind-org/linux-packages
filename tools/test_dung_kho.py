"""Chay: python3 tools/test_dung_kho.py"""
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import dung_kho


class TestLocDuLieuRelease(unittest.TestCase):
    def test_phien_ban_that(self):
        for v in ("26.11.1901", "2.4.1-vn.1", "2.0.0"):
            dung_kho.kiem_phien_ban(v, "1", "v" + v)

    def test_tu_choi_chen_ma(self):
        for v in ("1/../../x", "1;id", "1$(id)", "1\nDepends: x", "1\n", "", "v1", "1" * 65):
            with self.subTest(v), self.assertRaises(SystemExit):
                dung_kho.kiem_phien_ban(v, "1", "the")
        with self.assertRaises(SystemExit):
            dung_kho.kiem_phien_ban("1.0", "1/x", "the")

    def test_index_thoat_html(self):
        m = {"name": "tsux", "description": {"vi": "<script>x</script>"}, "homepage": "https://x/\"><b>", "linux": {}}
        with tempfile.TemporaryDirectory() as d:
            dung_kho.write_index(Path(d), [m], "F" * 40)
            html = (Path(d) / "index.html").read_text(encoding="utf-8")
        self.assertNotIn("<script>", html)
        self.assertNotIn('"><b>', html)
        self.assertIn('<a href="/security">', html)
        self.assertIn("FFFF FFFF", html)


class TestCatalog(unittest.TestCase):
    """catalog.json: goi co dongBang (Linux tam dung) mang paused true - phieu HD-0024."""

    def sp(self, ten: str, dong_bang: str | None) -> dict:
        return {"name": ten, "release": {"repo": "o/" + ten}, "homepage": "https://x", "license": "MIT",
                "description": {"vi": "x"}, "linux": {"command": ten}, "dongBang": dong_bang}

    def goi(self, ten: str) -> dict:
        return {"name": ten, "version": "1.0", "revision": "1", "arch": "x64", "tag": "v1.0",
                "published": "2026-11-01T00:00:00Z", "deb": f"{ten}_1.0-1_amd64.deb",
                "rpm": f"{ten}-1.0-1.x86_64.rpm", "deb_arch": "amd64", "rpm_arch": "x86_64"}

    def test_paused(self):
        cat = dung_kho.build_catalog([self.sp("a", "v1.0"), self.sp("b", None)], [self.goi("a"), self.goi("b")], "f" * 40)
        self.assertEqual({p["name"]: p["paused"] for p in cat["packages"]}, {"a": True, "b": False})
        self.assertEqual(cat["schema"], 1)


class TestKhoaCongKhai(unittest.TestCase):
    def test_chi_xuat_ten_moi_trung_tung_byte(self):
        kd = dung_kho.GOC / "keys"
        goc = kd / f"{dung_kho.TEP_KHOA_GIT}.gpg"
        cot = subprocess.run(["gpg", "--show-keys", "--with-colons", str(goc)],
                             capture_output=True, text=True, check=True).stdout
        fpr = next(d.split(":")[9] for d in cot.splitlines() if d.startswith("fpr:"))
        with tempfile.TemporaryDirectory() as d:
            out = Path(d)
            dung_kho.publish_keys(out, fpr)
            self.assertEqual(sorted(f.name for f in out.iterdir()),
                             [f"{dung_kho.TEN_KHOA}.asc", f"{dung_kho.TEN_KHOA}.gpg"])
            for duoi in ("gpg", "asc"):
                self.assertEqual((out / f"{dung_kho.TEN_KHOA}.{duoi}").read_bytes(),
                                 (kd / f"{dung_kho.TEP_KHOA_GIT}.{duoi}").read_bytes())


class TestKieuNoiDungR2(unittest.TestCase):
    """tools/day-len-r2.sh: kieu noi dung ghi kem moi object khi day len R2."""

    def loai(self, tep: str) -> str:
        sh = Path(__file__).resolve().parent / "day-len-r2.sh"
        return subprocess.run(["bash", str(sh), "--loai", tep], capture_output=True, text=True, check=True).stdout.strip()

    def test_kieu(self):
        mong = {
            "apt/dists/stable/Release.gpg": "application/pgp-signature",  # truoc day bi mau *.gpg nuot thanh pgp-keys
            "rpm/repodata/repomd.xml.asc": "application/pgp-signature",
            "tsumind-archive-keyring.gpg": "application/pgp-keys",
            "tsumind-archive-keyring.asc": "application/pgp-keys",
            "apt/pool/main/l/lotus-share/lotus-share_1.0_amd64.deb": "application/vnd.debian.binary-package",
            "rpm/x86_64/lotus-share-1.0.x86_64.rpm": "application/x-rpm",
            "apt/dists/stable/InRelease": "text/plain; charset=utf-8",
            "catalog.json": "application/json",
            "index.html": "text/html; charset=utf-8",
        }
        for tep, kieu in mong.items():
            with self.subTest(tep):
                self.assertEqual(self.loai(tep), kieu)


if __name__ == "__main__":
    unittest.main()
