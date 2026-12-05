# PHIẾU YÊU CẦU AV1 - Antivirus / báo nhầm (linux-packages)

- **Mã phiếu**: 20261122-AV1
- **Thời điểm**: 22/11/2026
- **Người gửi**: agent-tsuswico (phiên tsuswico-6e) theo uỷ quyền của chủ dự án
- **Phiếu điều phối**: `~/projects/logs/handover/20261122-AV1_bao-nham-antivirus-toan-he.md` (bảng kết quả cả hệ + thư soạn sẵn từng hãng)
- **Chuẩn**: `.standards/docs/DISTRIBUTION_TRUST.md` mục 3, 3.1
- **Trạng thái**: ĐÓNG

## 1. Hiện trạng 22/11/2026

Repo chưa phát hành tệp nhị phân trên GitHub Release (không có tệp để quét). Tên miền chung tsudev.com + swico./files./sound. sạch trên VirusTotal.

## 2. Việc cần làm (phòng ngừa)

1. Khi bắt đầu phát hành tệp chạy được (exe/msi/apk/dmg/AppImage/zip): Release NHÁP + job VirusTotal dùng chung (`tsudev-org/.github/.github/workflows/virustotal.yml`); sạch mới công bố; cờ ⇒ ghi `docs/store/antivirus.md` + nộp ≤ 48 giờ theo phiếu điều phối.
2. Repo có website riêng: kiểm tên miền trên VirusTotal (`/api/v3/domains/<tên miền>`) và Google Safe Browsing; bị gắn cờ ⇒ báo theo `DISTRIBUTION_TRUST.md` mục 3.
3. Không có việc khác ⇒ ghi kết quả kiểm vào phiếu rồi ĐÓNG.

## Kết quả `linux-packages` (04/12/2026)

Chưa kiểm `pkg.tsumind.com` trên VirusTotal và Safe Browsing. Xem PLAN Phase WEB.

- 04/12/2026 - `pkg.tsumind.com`: VirusTotal 0/92 hãng gắn cờ, Google Safe Browsing "No unsafe content found". Kho không phát hành tệp
  chạy Windows. Ghi trên `/security` (PR #46). Không còn việc ⇒ đóng sau khi trang lên production.
- 05/12/2026 - Trang `/security` lên production, ghi kết quả VirusTotal và Safe Browsing. ĐÓNG.
