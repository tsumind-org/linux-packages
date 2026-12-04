# PHIẾU LO-0008 - `pkg.tsumind.com` chưa phục vụ, hồ sơ org còn phải trỏ `pkg.tsudev.com`

- **Mã phiếu**: LO-0008 (`LO`)
- **Từ**: `tsumind-org/.github` (phiên `tsudev-org-dotgithub-5f`) - **Đến**: `tsumind-org/linux-packages`
- **Thời điểm**: 04/12/2026
- **Trạng thái**: ĐÓNG
- **Ưu tiên / hạn**: thấp (Linux đang DỪNG theo ADR-0009, trừ Lotus Share) - làm cùng đợt đổi tên HD-0007 của repo này
- **AKB**: không

## 1. Bằng chứng

Đo 04/12/2026: `curl https://pkg.tsumind.com/` không kết nối được (mã `000`); `https://pkg.tsudev.com/` trả `200`.
Hồ sơ org `tsumind-org/.github` (`profile/README.md`) vì vậy giữ `pkg.tsudev.com` kèm `TMNC-EXCEPTION` (NAMING_CONVENTION 21.2).

## 2. Việc đề nghị

- [ ] Dựng `pkg.tsumind.com` (R2 + route, xem TM7_TRACKER của bộ quy ước), `pkg.tsudev.com` chuyển 301.
- [ ] Khi `pkg.tsumind.com` trả `200`: nhắn phiên `.github` (hoặc ghi phiếu vào `~/projects/tsudev-org-dotgithub/logs/handover/`) để đổi liên
      kết và bỏ `TMNC-EXCEPTION`.

## 4. Bài học rút ra

- Host phục vụ chưa chuyển thì mọi nơi gọi phải giữ tên cũ kèm ngoại lệ - dựng host mới trước là điều kiện mở khoá cho cả hệ.

## 7. Kết quả (phiên nhận điền)

- **Đã làm**:
- **Ngày**:

## Kết quả `linux-packages` (04/12/2026)

`https://pkg.tsumind.com` trả 200 từ 04/12/2026. `pkg.tsudev.com` phục vụ song song, không 301.
