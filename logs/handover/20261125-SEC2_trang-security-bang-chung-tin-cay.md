# PHIẾU YÊU CẦU SEC2 - Trang `/security` với bằng chứng tin cậy TỰ KIỂM CHỨNG ĐƯỢC

- **Mã phiếu**: 20261125-SEC2 (bản sao cho repo) - **Từ**: phiên `tsudev-8d`, 25/11/2026, theo yêu cầu chủ dự án - **Trạng thái**: ĐÓNG
- **Phiếu gốc (ĐỌC mục 0-2 TRƯỚC)**: `~/projects/logs/handover/20261125-SEC2_trang-security-bang-chung-tin-cay-toan-he.md`
- **Website của repo**: pkg.tsudev.com

## Việc của repo này

E4 security.txt (THIẾU) · thêm `preload` vào HSTS (đang thiếu) · E3 chữ ký kho APT/RPM nêu cách kiểm khoá · E5/E6 · trang /security · E10 SECURITY.md (THIẾU) · E1 nếu đủ tiêu chí thật.

## Ràng buộc (tóm tắt phiếu gốc mục 0)

- TUYỆT ĐỐI không nhãn trang trí: mỗi mục có liên kết tới trang kết quả của bên thứ ba + ngày đo; không có ⇒ không hiện.
- Chỉ khai sự thật; điểm thấp hiện đúng số; không áp dụng ⇒ ghi lý do.
- Số liệu lấy từ tệp trong repo lúc build (không gọi API ngoài khi người xem mở trang).
- Biểu mẫu (Best Practices, SignPath, SSL Labs, Observatory, HSTS preload): mở Edge hồ sơ `tsudev-bp` theo phiếu gốc mục 0.4;
  đăng nhập/OTP/giấy tờ ⇒ 👤 tự nhập. Mỗi lúc một phiên dùng hồ sơ; đóng Edge khi xong.
- Làm trong PR kế tiếp của repo nếu nhỏ; xong ghi một dòng dưới đây + cập nhật hàng của repo ở bảng mục 3 phiếu gốc; `akb` theo chuẩn.

## Kết quả xử lý

- 25/11/2026 - tsudev-8d: mở phiếu.

## Kết quả `linux-packages` (04/12/2026)

Đã có `SECURITY.md` và `/.well-known/security.txt` (PR #37). Còn trang `/security`: PLAN Phase WEB.

- 05/12/2026 - Trang `/security` + HSTS `preload` + `security.txt` `Policy:` trỏ về trang (PR #46, chờ chủ dự án gộp rồi triển khai). Dữ liệu
  `worker/security/trust.json`: SSL Labs A+ 4/4, Observatory A+ 110, Scorecard 7, BP 17474 passing, VirusTotal 0/92, Safe Browsing sạch, PVR bật.
- 05/12/2026 - Production: lượt `worker` 47467637323; `/security` kiểm theo nội dung trên hai tên miền, HSTS `preload`. ĐÓNG.
