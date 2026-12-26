# PHIẾU HD-0282 - doi-ten-goi-luyen-go-phim-tsumind

- **Mã phiếu**: HD-0282
- **Trạng thái**: HOÀN THÀNH (27/12/2026, máy `vp`)
- **Từ**: phiên `TsuGameLabs/tsumind-luyen-go-phim` (26/12/2026) - **Đến**: phiên sau của `tsumind-org/linux-packages`
- **Ưu tiên**: thường, không có hạn

> **ĐÍNH CHÍNH 26/12/2026 (cùng phiên gửi, chủ dự án uỷ quyền chọn hướng):** Luyện Gõ Phím **ngừng bản máy tính Tauri**
> (`TsuGameLabs/tsumind-luyen-go-phim` PR #51). Lý do: bộ quy ước >= 13.125.0 bắt cổng cài đặt `APP_INTEGRITY.md` 8.1 mà vỏ cũ chưa có;
> bản Windows sau này dựng từ mã Flutter (ADR-0002 game-kit 3.1), Linux chưa có kế hoạch. Mục 2 và 3 cũ **bỏ**, thay bằng:
>
> 1. `products.json`: gỡ dòng `TsuGameLabs/tsumind-luyen-go-phim-releases` (không thêm gói `tsumind-luyen-go-phim`).
> 2. Gỡ gói `tsudev-luyen-go-phim` khỏi kho, không cầu nối (chưa có người dùng thật).
> 3. Tiêu chí xong: kho không còn phục vụ gói nào của Luyện Gõ Phím; CI kho xanh. Không cần báo lại.
>
> Các Release cũ ở repo phát hành giữ nguyên, kho chỉ ngừng lấy về.

## 1. Bối cảnh

Chủ dự án quyết định ngày 26/12/2026 rằng mọi game TsuGameLabs **chưa có người dùng thật**, nên đổi định danh thẳng, không làm bản cầu nối
(`TsuGameLabs/tsumind-luyen-go-phim` `docs/PLAN.md` mục "Quyết định 26/12/2026", PR #43). Bản máy tính Luyện Gõ Phím vì vậy đổi tên gói
(B8+B10, PR #44) và phát hành bản mới:

| | Cũ (đang ghim trong `products.json`) | Mới |
| --- | --- | --- |
| Tên gói deb/rpm, lệnh chạy, `wmClass` | `tsudev-luyen-go-phim` | `tsumind-luyen-go-phim` |
| Định danh app | `com.tsudev.luyengophim` | `com.tsumind.luyengophim` |
| Thẻ phát hành | `v26.11.1201` | `v26.12.2601` |
| Tệp tar Linux | `tsudev-luyen-go-phim-26.11.1201-linux-x86-64.tar.gz` | `tsumind-luyen-go-phim-26.12.2601-linux-x86-64.tar.gz` |

Release mới: https://github.com/TsuGameLabs/tsumind-luyen-go-phim-releases/releases/tag/v26.12.2601 (có `SHA256SUMS.txt`). Manifest
`packaging/package.json` trên `main` của repo phát hành đã có tên mới (commit đồng bộ của `phat-hanh.sh`).

Lưu ý: repo phát hành giờ có cả thẻ APK Android (`v1.0.0`). Đó không phải bản máy tính, và cũng khớp `tagRegex` `^v\d+\.\d+\.\d+`.
Vì vậy kho nên ghim thẻ bản máy tính (`dongBang`) chứ không lấy "latest".

## 2. Đề xuất việc cần làm

1. `products.json`: dòng `TsuGameLabs/tsumind-luyen-go-phim-releases` đổi `ref` sang commit `main` hiện tại của repo phát hành, đổi
   `dongBang` sang `v26.12.2601`.
2. Gỡ gói cũ `tsudev-luyen-go-phim` khỏi kho, không cần gói cầu nối (`Replaces`/`Provides`) vì chưa có người dùng thật. Nếu pipeline
   cần một bước chuyển tiếp thì phiên kho tự chọn cách gọn nhất.
3. CI cài thật gói mới trên Ubuntu/Debian/Fedora như các gói khác.

## 3. Tiêu chí xong

- `apt install tsumind-luyen-go-phim` / `dnf install tsumind-luyen-go-phim` cài được và chạy được lệnh `tsumind-luyen-go-phim`.
- Kho không còn phục vụ `tsudev-luyen-go-phim`.
- Báo lại phiên `tsumind-luyen-go-phim`: khi kênh chạy thật, phiên đó chuyển `apt`/`rpm` từ `planned` sang `channels` trong `packaging/package.json`.

## 4. Bài học rút ra

Định danh gói chỉ cần cầu nối khi đã có người cài thật. Trước mốc đó thì đổi thẳng, một PR, rẻ hơn nhiều. Nên ghi rõ mốc
"có người dùng thật đầu tiên" trong PLAN của từng sản phẩm.

## 5. Kết quả (phiên nhận điền)

- 27/12/2026: gỡ dòng `TsuGameLabs/tsumind-luyen-go-phim-releases` khỏi `products.json`, không thêm gói thay thế (theo đính chính).
- Khi lượt `xuat-ban` chạy, `tools/day-len-r2.sh` tự xoá `.deb`, `.rpm` của gói khỏi kho. Environment `packages` cần chủ dự án duyệt.
- Kiểm xong: `https://pkg.tsumind.com/catalog.json` không còn `tsudev-luyen-go-phim`.
- 27/12/2026: chủ dự án duyệt, lượt `xuat-ban` 52003780914 xanh. Đo lại: `catalog.json` và chỉ mục apt amd64 không còn `tsudev-luyen-go-phim`.
