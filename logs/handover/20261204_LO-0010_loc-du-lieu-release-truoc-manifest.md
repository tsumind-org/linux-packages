# PHIẾU LO-0010 - Kiểm việc lọc phiên bản và mã băm của Release trước khi sinh manifest

- **Mã phiếu**: LO-0010
- **Từ**: bộ quy ước `tsumind-standards` - **Đến**: `linux-packages`
- **Thời điểm**: 04/12/2026
- **Trạng thái**: ĐÓNG
- **Ưu tiên**: cao (bảo mật chuỗi cung ứng)
- **Căn cứ**: `PACKAGING.md` v1.6.0 mục 4 điểm 2, phiếu `KN-0019`, bản vá mẫu `tsumind-org/homebrew-tap#20`

## 1. Bối cảnh

Công cụ của homebrew-tap từng chèn thẳng `tag_name` của Release vào cask Ruby. Chưa kiểm `linux-packages` có lỗi tương tự hay không.

## 2. Việc

- [ ] Tìm mọi chỗ chèn phiên bản, tên tệp, URL hoặc mã băm lấy từ Release vào manifest, script hay gói.
- [ ] Lọc: phiên bản khớp trọn `[0-9][0-9A-Za-z.-]{0,63}`, mã băm khớp trọn `[0-9a-f]{64}`; sai thì dừng, không ghi. Thêm test ca chèn mã.
- [ ] Không có chỗ nào thì ghi rõ đã kiểm tệp nào.

## 3. Kết quả (phiên nhận điền)

-

## Kết quả `linux-packages` (04/12/2026)

Có thiếu sót, đã sửa ở PR #37: `tools/dung_kho.py` lọc phiên bản, số đóng gói và tên tệp, thoát HTML ở trang chính; test `tools/test_dung_kho.py`. Mã băm được so với tệp tải về từ trước.
