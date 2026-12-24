# PLAN - linux-packages

Một ngữ cảnh làm một Phase. Nguồn sự thật: tệp này và `logs/STATE.md`. Linux đang tạm dừng trừ Lotus Share (ADR-0009 bộ quy ước): kho giữ
gói đã phát hành, chỉ Lotus Share có bản mới.

## Phase LP1 - Địa chỉ mới `pkg.tsumind.com` (phiếu HD-0007, LO-0008, TMD1, TM7, LO-0010)

- [x] Worker phục vụ `pkg.tsumind.com`, giữ `pkg.tsudev.com` (PR #36).
- [x] Công cụ dựng kho dùng địa chỉ và tên tệp mới, vẫn xuất bản tên tệp cũ. Đóng băng bản Linux tạm dừng (PR #37).
- [x] Lọc dữ liệu Release, thêm `security.txt`, `SECURITY.md` (PR #37).
- [x] Triển khai Worker lần hai (`security.txt`).
- [x] Đồng bộ bộ quy ước v13.29.0, lập PLAN, STATE, THREAT_MODEL.

## Phase LP2 - Workflow và README (chủ sở hữu duyệt)

- [x] PR #39 (workflow, README) gộp sau lần xuất bản có tên tệp mới.
- [x] Đóng PR Dependabot #34 (đã gộp phần nâng action vào PR trên).
- [x] Chạy `tools/test_dung_kho.py` trong `ci.yml`.
- [x] Chạy `check-standards.sh` và cổng tên (`NAMING_LEGACY=full NAMING_STRICT=1`) trong `ci.yml`, job `cong-kiem`.

## Phase LP3 - Dọn tên cũ (sau khi website đổi xong, phiếu WEB-0005)

- [x] Bỏ `tsudev-archive-keyring.*` và `rpm/tsudev.repo` khỏi kho (`dung_kho.py` chỉ xuất tên mới); Worker trả bí danh cùng nội dung
      cho ba URL cũ (máy RPM cũ tải lại `gpgkey` sau `dnf clean all`). `keys/` giữ tên tệp (cổng bản quyền bảo vệ). Siết `allowlist-legacy.txt`
      (bỏ `^worker/`, `^tools/`, từng dòng ghi `TMNC-EXCEPTION`).
- [x] `NAMING_LEGACY=full NAMING_STRICT=1 .standards/scripts/check-naming.sh` đạt.
- [x] Triển khai: lượt `worker` 47484530613 trước, rồi `xuat-ban` 47484530662 (xoá 3 object tên cũ trên R2); 3 URL cũ vẫn 200 trên cả hai host, khoá trùng từng byte.
- Bật cổng tên trong CI: chuyển sang mục cuối LP2 (`ci.yml`, PR chủ sở hữu duyệt).

## Phase KL - Tuyên bố liên tục khoá ký (phiếu DP-0005, hạn 18/12/2026)

- [x] `docs/key-continuity/linux-packages.json` cho khoá GPG kho gói (`kiem-lien-tuc-khoa.py --nhap` thoát 3), PR riêng.
- [x] Workflow `ky-tuyen-bo-lien-tuc-khoa.yml` (Environment `packages`, khoá con sẵn có), PR riêng - chủ dự án duyệt.
- [x] Lượt 47356722974 ký với SHA-256 đã chốt; thêm `.sig` vào repo, cổng thoát 0; gửi phiếu `WEB` tới repo website chính.

## Phase HH - Kế hoạch huy hiệu (phiếu HH1, HD4R, hạn 10/12/2026)

- [x] Lập bảng `## Kế hoạch huy hiệu` (cuối tệp này).
- [x] Hồ sơ `docs/certification/openssf-best-practices.{json,md}`; thêm `CONTRIBUTING.md`, `CHANGELOG.md`, phần tiếng Anh của README;
      ruff và shellcheck 0 cảnh báo (sửa kiểu nội dung `Release.gpg` khi đẩy R2, kèm test). Tạo hồ sơ 17474, điền thử đạt 100% (04/12/2026).
- [x] Nộp hồ sơ 17474 (04/12/2026): đạt `passing` 100%; huy hiệu đã gắn vào README.

## Phase DUY - Nâng cổng bản quyền lên bản chuẩn (phiếu DUY1R)

- [x] Chép nguyên văn bản chuẩn (`.mjs`, test, 2 workflow), thêm `doi_ten_duoc_phep`, giữ `keys/`; test riêng ở
      `scripts/bao-ve-ban-quyen-rieng.test.mjs` (chạy trong `ci.yml`). 28/28 test đạt, `check-standards.sh` 5d đạt.
- [ ] PR riêng gộp (làn C, ADR-0020).

## Phase WEB - Trang kho (phiếu SEC2, UI2, AV1)

- [x] Đo 04/12/2026: SSL Labs A+ 4/4, Observatory A+ 110, Scorecard 7, BP passing, VirusTotal 0/92, Safe Browsing sạch.
- [x] Trang `/security` trong Worker (dữ liệu `worker/security/trust.json`, test chặn khuôn sai và ngày đo quá 120 ngày), HSTS `preload`,
      `security.txt` `Policy:` trỏ về trang; rà giao diện trang chính (sửa tràn ngang 360px), liên kết chân trang.
- [x] PR #46 gộp, lượt `worker` 47467637323 triển khai; production kiểm theo nội dung trên cả hai tên miền (05/12/2026). Trang chính
      (liên kết `/security`, hết tràn ngang) đổi ở lần `xuat-ban` kế.

## Kế hoạch huy hiệu

| Mã | Huy hiệu | Trạng thái | Hồ sơ | Hạn | Người làm |
| --- | --- | --- | --- | --- | --- |
| C1 | OpenSSF Best Practices | đạt passing (17474) ⇒ silver | `docs/certification/openssf-best-practices.md` | 31/03/2027 | agent |
| C2 | OpenSSF Scorecard | đang chạy (`scorecard.yml`) | `docs/THREAT_MODEL.md` mục 2 | theo lịch | agent |
| C3 | Chữ ký bản phát hành | không áp dụng: repo không có Release (gói và siêu dữ liệu kho đã ký GPG) | `README.md` mục "Khóa và bí mật" | - | - |
| C9 | Search Console + Bing | không áp dụng: `pkg.tsumind.com` là kho gói, không phải website sản phẩm | - | - | - |
| C10 | Nhãn hiệu | không áp dụng: có phí (nguyên tắc chi phí 0) | - | - | - |
| C11 | Quyền tác giả | không áp dụng: có phí (nguyên tắc chi phí 0) | - | - | - |

C4-C8 dành cho app Windows và Android nên không áp dụng cho kho gói Linux. Linux đang dừng (ADR-0009) nên không lập hồ sơ nền tảng mới.
