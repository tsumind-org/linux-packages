# PHIẾU YÊU CẦU - Đồng bộ tsudev-standards v4.3.0

- **Mã phiếu**: 20261121-STD43
- **Từ**: phiên tsudev-standards, 21/11/2026 - **Đến**: phiên kế tiếp của `linux-packages`
- **Trạng thái**: ĐÓNG
- **Nguồn**: https://github.com/tsudev-org/tsudev-standards/releases/tag/v4.3.0 (PR #66)

## Việc cần làm

1. `PACKAGING.md` v1.1.0 mục 2.1-2.2 chuẩn hoá đúng cách repo này đang làm (`tenRieng`, `formerNames`, gói chuyển tiếp `oldlibs`, RPM Provides+Obsoletes, CI kiểm nâng cấp từ bản cũ). Đối chiếu, không bắt buộc sửa.
2. Thêm nếu thiếu: `tenRieng` cho `tsufiles` không cần (gói vẫn `tsudev-files`). Sản phẩm sau này đổi tên gói: tên cũ giữ tối thiểu 12 tháng, không bao giờ dùng lại.
3. Báo phiên `scoop-bucket` / `homebrew-tap` (nếu chưa có CI kiểm `scoop update` / `brew upgrade` từ manifest tên cũ) - mục 2.2 yêu cầu.

## Kết quả xử lý

-

## Kết quả `linux-packages` (04/12/2026)

Bộ quy ước đã đồng bộ tới v13.29.0. Cách đổi tên gói khớp PACKAGING.md mục 2.1-2.2.
