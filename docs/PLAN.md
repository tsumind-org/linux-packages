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

- [ ] PR `ci/ten-tsumind-can-duyet`: gộp SAU lần xuất bản đầu tiên có tên tệp mới, nếu không lệnh cài trong README sẽ hỏng.
- [ ] Đóng PR Dependabot #34 (đã gộp phần nâng action vào PR trên).
- [ ] Chạy `tools/test_dung_kho.py` và `check-standards.sh` trong `ci.yml`.

## Phase LP3 - Dọn tên cũ (sau khi website đổi xong, phiếu WEB-0005)

- [ ] Bỏ `tsudev-archive-keyring.*` và `rpm/tsudev.repo` khỏi kho. Siết `allowlist-legacy.txt`.
- [ ] `NAMING_LEGACY=full NAMING_STRICT=1 .standards/scripts/check-naming.sh` đạt và bật trong CI.

## Phase KL - Tuyên bố liên tục khoá ký (phiếu DP-0005, hạn 18/12/2026)

- [ ] `docs/key-continuity/linux-packages.json` cho khoá GPG kho gói. Bước ký chờ chủ dự án duyệt.

## Phase HH - Kế hoạch huy hiệu (phiếu HH1, HD4R, hạn 10/12/2026)

- [ ] Lập bảng `## Kế hoạch huy hiệu` và hồ sơ OpenSSF Best Practices, mẫu ở `homebrew-tap`.

## Phase DUY - Nâng cổng bản quyền lên bản chuẩn (phiếu DUY1R)

- [ ] PR riêng, chủ dự án duyệt.

## Phase WEB - Trang kho (phiếu SEC2, UI2, AV1)

- [ ] Trang `/security`, rà giao diện trang chính, kiểm tên miền trên VirusTotal và Safe Browsing.
