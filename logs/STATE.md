# STATE.md - Trạng thái linux-packages

> Agent đọc tệp này ở đầu mỗi phiên và cập nhật ở cuối mỗi phiên. Kế hoạch: `docs/PLAN.md`.

## Chờ chủ dự án

- Phase KL: duyệt PR workflow `ky-tuyen-bo-lien-tuc-khoa.yml`, rồi chạy tay workflow với
  `sha256=9be9236656ec2385c268de5989fc2b28e4a0912b636413b28bc4f41f99d89968` và duyệt Environment `packages` (hạn 18/12/2026).

## Hàng đợi (làm từ trên xuống)

- [ ] Phase KL (hạn 18/12), LP2, LP3, WEB, DUY - xem `docs/PLAN.md`.

## Đã hoàn thành (mới nhất trên cùng)

- 04/12/2026 - Phase KL bước 1-2: soạn `docs/key-continuity/linux-packages.json` (khoá OpenPGP kho, vân tay
  `388310F47FA8224D76C0A9C79745B6AF3EA33C74`), cổng `--nhap` thoát 3. PR #42 gộp, SHA-256 chốt `9be92366…9968`. Thử luồng ký bằng khoá giả chỉ nạp khoá con: cổng thoát 0.

- 04/12/2026 - Phase HH xong: PR #40 gộp qua `duyet-pr.py` (ADR-0020); chủ dự án nộp hồ sơ OpenSSF 17474, đạt `passing` 100%, gắn huy hiệu.

- 04/12/2026 - Phase HH: Kế hoạch huy hiệu, `CONTRIBUTING.md`, `CHANGELOG.md`, phần tiếng Anh của README, hồ sơ OpenSSF 17474 (điền thử 100%).
  Sửa `day-len-r2.sh` gắn nhầm kiểu `application/pgp-keys` cho `Release.gpg`, kèm test. Phiếu LO-0013 (tên gói `tsumind-<ten>` trong
  PACKAGING.md) gửi bộ quy ước, đã xử lý ở PR tsumind-standards #282.

- 04/12/2026 - Lượt `xuat-ban` 47337042729 (chủ dự án duyệt) ký và đẩy kho; `tsumind-archive-keyring.gpg`, `rpm/tsumind.repo` trả 200, khoá giống
  từng byte bản cũ. Lượt `worker` 47337042681: token CI đủ quyền với cả hai zone. PR #39 gộp (workflow, README), PR #34 đóng.

- 04/12/2026 - Phase LP1: PR #36 gộp, triển khai Worker tay bằng `wrangler` (chủ dự án ủy quyền), `pkg.tsumind.com` trả 200. PR #37 gộp, triển khai Worker lần hai.

## Vấn đề đã biết

- Gói `tsudev-files` 2.4.x (đóng băng) không khai báo `libxkbcommon`; Fedora 45 tối giản cài xong thiếu thư viện này. Sửa cần phát hành bản Linux
  mới, trái ADR-0009, nên `tools/kiem-cai.sh` chỉ cảnh báo.

## Quyết định quan trọng

- 04/12/2026 - Sản phẩm Linux tạm dừng ghim `ref` + `dongBang` ở `products.json`, vì repo sản phẩm bỏ kênh apt/rpm là gói bị xoá khỏi kho.
- 04/12/2026 - Email người duy trì gói là `contact@tsumind.com`: `pkg@tsumind.com` chưa nhận thư.
- 04/12/2026 - Worker dùng `custom_domain` cho host mới, không gắn tên miền R2.
