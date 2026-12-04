# THREAT_MODEL - linux-packages

Phạm vi: kho APT/RPM `pkg.tsumind.com`, gồm công cụ dựng kho (`tools/`), Worker (`worker/`) và workflow. Kho không giữ dữ liệu người
dùng và không có đăng nhập.

## 1. Tài sản và mối đe doạ

| Tài sản | Mối đe doạ | Biện pháp |
| --- | --- | --- |
| Khoá GPG ký kho | Lộ khoá, ký gói giả | Khoá chính để ngoại tuyến. CI chỉ có khoá con ký, nằm trong Environment `packages` (bắt buộc duyệt) và xoá khỏi runner sau mỗi lần chạy |
| Gói `.deb`/`.rpm` | Tệp nguồn bị tráo | Đối chiếu SHA-256 với tệp tổng kiểm của Release; gói và siêu dữ liệu đều ký GPG |
| Bucket R2 | Ghi đè nội dung kho | Token R2 chỉ ghi được bucket này; apt và dnf từ chối siêu dữ liệu sai chữ ký |
| Worker | Đọc tệp ngoài ý muốn | Khoá R2 lọc bằng biểu thức chặt, không cho `..`; chỉ nhận `GET`/`HEAD`/`OPTIONS`; Worker không ghi R2 |
| `package.json` của repo sản phẩm | Chèn lệnh qua tên gói hay đường dẫn | `validate()` trong `tools/dung_kho.py` lọc tên, lệnh, đường dẫn |
| Bản Linux tạm dừng | Gói đã phát hành bị xoá khi repo sản phẩm bỏ kênh apt/rpm | `products.json` ghim `ref` và `dongBang` |
| Workflow, giấy phép, khoá công khai | Sửa trái phép | Check bắt buộc `Bảo vệ bản quyền`, chỉ chủ sở hữu duyệt |

## 2. Cảnh báo Scorecard còn mở

| Cảnh báo | Xử lý |
| --- | --- |
| `Maintained` | Repo tạo 11/2026, tự hết sau 90 ngày |
| `Fuzzing` | Chưa có bộ phân tích dữ liệu nhị phân trong repo này (cũng là lý do chưa chạy phân tích động). Xem lại khi thêm |
| `Pinned-Dependencies` | Đã sửa ở PR workflow (`docs/PLAN.md` Phase LP2) |
| `SAST` | CodeQL chạy mọi PR, điểm tăng dần |
| `Code-Review`, `Branch-Protection` | Phiên điều phối áp ruleset theo ADR-0011 |
| `CII-Best-Practices` | Đạt passing (hồ sơ 17474, 04/12/2026); Scorecard cập nhật ở lần quét kế |
