"""Chay: python3 tools/test_dung_kho.py"""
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


if __name__ == "__main__":
    unittest.main()
