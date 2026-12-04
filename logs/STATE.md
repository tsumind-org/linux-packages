# STATE.md - Trạng thái linux-packages

> Agent đọc tệp này ở đầu mỗi phiên và cập nhật ở cuối mỗi phiên. Kế hoạch: `docs/PLAN.md`.

## Chờ chủ dự án

- (không có)

## Hàng đợi (làm từ trên xuống)

- [ ] Phase HH (hạn 10/12), KL (hạn 18/12), LP2, LP3, WEB, DUY - xem `docs/PLAN.md`.

## Đã hoàn thành (mới nhất trên cùng)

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
