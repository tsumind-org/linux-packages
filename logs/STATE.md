# STATE.md - Trạng thái linux-packages

> Agent đọc tệp này ở đầu mỗi phiên và cập nhật ở cuối mỗi phiên. Kế hoạch: `docs/PLAN.md`.

## Chờ chủ dự án

- [OWNER] **Hủy, ĐỪNG duyệt** lượt `xuat-ban` `45203674595` (23/11). Nó chặn cả hàng đợi và chạy mã cũ, sẽ xoá gói TsuFiles Linux khỏi kho.
- [OWNER] Duyệt Environment `packages` cho lượt `xuat-ban` `47337042729` (ký kho với địa chỉ và tên tệp mới). Không thêm, không bớt gói nào.
- [OWNER] Từ chối lượt `worker` `47333300242` (mã cũ, sẽ gỡ `security.txt`). Lượt `47337042681` giống bản đang chạy, duyệt để thử token CI.
- [OWNER] Duyệt PR #39 (workflow) bằng `nguyentrangtinhsu`, sau bước trên. Check `Bảo vệ bản quyền` đòi.
- [OWNER] Secret `CLOUDFLARE_API_TOKEN` của Environment `packages` cần quyền Workers Scripts:Edit, Workers Routes:Edit và DNS:Edit ở zone `tsumind.com`.
  Chưa xác nhận được. Thiếu thì `worker.yml` sẽ lỗi khi triển khai.

## Hàng đợi (làm từ trên xuống)

- [ ] Phase HH (hạn 10/12), KL (hạn 18/12), LP2, LP3, WEB, DUY - xem `docs/PLAN.md`.

## Đã hoàn thành (mới nhất trên cùng)

- 04/12/2026 - Phase LP1: PR #36 gộp, triển khai Worker tay bằng `wrangler` (chủ dự án ủy quyền), `pkg.tsumind.com` trả 200. PR #37 gộp, triển khai Worker lần hai.

## Vấn đề đã biết

- Gói `tsudev-files` 2.4.x (đóng băng) không khai báo `libxkbcommon`; Fedora 45 tối giản cài xong thiếu thư viện này. Sửa cần phát hành bản Linux
  mới, trái ADR-0009, nên `tools/kiem-cai.sh` chỉ cảnh báo.

## Quyết định quan trọng

- 04/12/2026 - Sản phẩm Linux tạm dừng ghim `ref` + `dongBang` ở `products.json`, vì repo sản phẩm bỏ kênh apt/rpm là gói bị xoá khỏi kho.
- 04/12/2026 - Email người duy trì gói là `contact@tsumind.com`: `pkg@tsumind.com` chưa nhận thư.
- 04/12/2026 - Worker dùng `custom_domain` cho host mới, không gắn tên miền R2.
