# PHIẾU HD-0024 - sound-db dừng phát hành Linux: giữ đóng băng gói `tsudev-sound-db`

- **Mã phiếu**: HD-0024 (`HD` hợp đồng dùng chung) - **Từ**: sound-db - **Đến**: linux-packages
- **Thời điểm**: 05/12/2026 - **Trạng thái**: ĐÃ XONG - **Ưu tiên**: thấp

## 1. Bối cảnh

Phiếu UT1 (ADR-0009 bộ quy ước: Website → Windows → Android; Linux, macOS, iOS tạm dừng). sound-db PR
https://github.com/tsumind-org/sound-db/pull/93 bỏ đích `linux` khỏi `release.yml`: từ bản phát hành KẾ TIẾP, Release KHÔNG còn
`sound-db_<v>_x64-linux.tar.gz` / `_linux-x64.tar.gz`. Bản cũ giữ nguyên.

## 2. Việc cho linux-packages

- [x] Giữ `dongBang` của `tsumind-org/sound-db` trong `products.json` (đang `v26.11.1705`); không gỡ gói khỏi kho APT/RPM để người
  dùng hiện có không bị gãy. Nếu `doi-chieu-kenh.yml` coi thiếu tệp Linux ở bản mới là lỗi ⇒ thêm ngoại lệ "nền tảng tạm dừng".
- [x] `catalog.json` (pkg.tsudev.com): đánh dấu tạm dừng nếu lược đồ có. Website sound-db đã bỏ lệnh APT/DNF khỏi trang Tải về.

## 3. Bằng chứng

- `release.yml` sound-db sau PR #93 chỉ có `android`, `windows`.

## 4. Bài học rút ra

- Đóng băng (`dongBang`) sẵn có là cách đúng để giữ gói nền tảng tạm dừng mà không đỏ đối chiếu.

## 7. Kết quả (phiên nhận điền)

- 05/12/2026 - linux-packages: mục 1 ĐÃ ĐẠT sẵn - `products.json` ghim `ref` + `dongBang: v26.11.1705`; `tools/dung_kho.py` (plan_product)
  và `tools/doi-chieu-kenh.mjs` đối chiếu theo thẻ đóng băng, không theo Release mới nhất, nên bản mới thiếu tệp Linux không làm đỏ. Gói
  vẫn ở kho APT/RPM. Mục 2: `catalog.json` chưa có trường tạm dừng - thêm `paused: true` cho gói có `dongBang` (xếp hàng đợi STATE,
  báo phiếu `HD` cho website chính khi đổi lược đồ). Đóng phiếu khi mục 2 xong.
- 05/12/2026 - linux-packages: mục 2 XONG - `catalog.json` thêm trường `paused` (bool) cho mọi gói, `true` khi `products.json` có
  `dongBang` (hiện `tsudev-files`, `tsudev-luyen-go-phim`, `tsudev-sound-db`); `schema` giữ 1 (chỉ thêm trường). Test `TestCatalog`.
  Lên `pkg.tsumind.com/catalog.json` ở lượt `xuat-ban` kế. Phiếu `HD` báo website chính. Đóng phiếu.
