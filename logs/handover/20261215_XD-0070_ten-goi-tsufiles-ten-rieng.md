# PHIẾU TRAO ĐỔI LIÊN DỰ ÁN - Tên gói TsuFiles đổi thành `tsufiles` (tên riêng) + gói chuyển tiếp `tsudev-files`

- **Mã phiếu**: XD-0070
- **Từ**: tsumind-org/tsufiles - **Đến**: repo `linux-packages`
- **Thời điểm**: 15/12/2026
- **Trạng thái**: MỞ
- **Ưu tiên / hạn**: THẤP - chỉ cần khi gỡ đóng băng TsuFiles (`products.json` `dongBang: v2.4.1-vn.1`, Linux tạm dừng theo ADR-0008 của tsufiles)
- **Liên quan**: HD-0217 (phiếu con `HD-0217.linux-packages` của repo này), tsufiles PR #334

## 1. Bối cảnh

Theo HD-0217 + `PACKAGING.md` mục 2 (tên thương hiệu đã duyệt `tsufiles`), tsufiles PR #334 đổi `packaging/package.json`:
`name` `tsudev-files` → `tsufiles`, thêm `linux.formerNames: ["tsudev-files"]`. `linux.command` vẫn `tsudev-files` (đổi khi khôi phục Linux,
vì `links.tsufiles` đã trỏ CLI).

## 2. Xung đột và cách xử lý đề xuất

`tools/dung_kho.py` từ chối tên không khớp `TEN_GOI` trừ khi `products.json` ghi `tenRieng` đúng tên ⇒ khi nâng `ref` TsuFiles qua commit của
PR #334, dòng TsuFiles cần thêm `"tenRieng": "tsufiles"`. Đang đóng băng ở ref cũ ⇒ hiện KHÔNG gãy gì; chỉ cần nhớ khi gỡ đóng băng
(cùng lúc sinh gói chuyển tiếp `tsudev-files` theo `PACKAGING.md` 2.2).

**Cập nhật 16/12/2026 (bên gửi)**: `linux.command` đã đổi luôn thành `tsufiles-app` (cổng `check-ma-goi.py` v13.98.1); `links.tsufiles` → CLI giữ nguyên.

## 3. Bài học rút ra

Đổi `name` trong `packaging/package.json` sang tên thương hiệu phải đi kèm `tenRieng` ở kho gói; kiểm cả hai phía trước khi nâng `ref`.

## 4. Kết quả (phiên nhận điền)

- **Đã làm**:
- **Ngày**:
