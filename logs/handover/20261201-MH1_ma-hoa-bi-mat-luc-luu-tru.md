# Phiếu MH1 - Mã hoá dữ liệu bí mật lúc lưu trữ (linux-packages)

- **Từ**: phiên điều phối tsumind-standards, 01/12/2026 (chủ dự án ủy quyền phát phiếu)
- **Phiếu gốc**: `~/projects/tsudev-standards/tsudev-standards/logs/handover/20261201-MH1_ma-hoa-du-lieu-bi-mat-luc-luu-tru-toan-he.md` (nhóm A-D, quy trình 6 bước, điều cấm). Mẫu đã làm: tsufiles PR #165 / XK1.
- **Nhóm áp dụng**: A

## 1. Tài sản phát hiện (khảo sát CHỈ siêu dữ liệu 01/12/2026)

- A: khoá GPG `~/.tsudev-pkg-gpg`.
- `PASSPHRASE-KHOA-CHINH.txt` là RAW_TOKEN (HARD STOP 4a) và nằm cạnh khoá: đổi sang KEY=VALUE (sửa mọi nơi đọc trước, rồi `noleak-inspect.py --to-env`), tách khỏi thư mục khoá hoặc mã hoá `age`.

## 2. Việc cần làm

1. Kiểm kê lại bằng `python3 ~/.claude/hooks/noleak-inspect.py <tệp>` (bản đã sửa #135) - KHÔNG đọc nội dung tệp bí mật.
2. Khoá ký phát hành (nhóm A): mã hoá lại bằng `age` với CÙNG khoá - **KHÔNG BAO GIỜ xoay khoá ký/updater**. Ký thử một tệp mẫu
   và kiểm chữ ký bằng khoá công khai TRƯỚC khi `shred -u` bản rõ. Mật khẩu không nằm cùng thư mục với khoá.
3. Tệp `.env`/token (nhóm B): đúng `KEY=VALUE`, quyền 600, thư mục 700, chỉ trên ổ Linux.
4. Sao lưu (nhóm C): chỉ `.age`; bản rõ đã có `.age` tương ứng (kiểm giải mã được) thì `shred -u`.
5. Dữ liệu người dùng (nhóm D): quyền 600, không bản rõ ngoài máy.
6. Cần `age`/`minisign`: máy chưa cài - chủ dự án chạy `sudo apt install age minisign` (đã ghi STATE điều phối).

## 3. Tiêu chí xong

- Không còn khoá/bí mật bản rõ ngoài chuẩn 12.2; mọi tệp RAW_TOKEN đã KEY=VALUE; ký thử đạt; ghi kết quả + ngày giờ vào mục 4.
- Phát hiện nguy cơ lộ mới: phiếu XK theo `.standards/docs/templates/XOAY_KHOA.md`, báo chủ dự án.

## 4. Kết quả (agent repo điền)

- 02/12/2026 (phiên điều phối, chỉ siêu dữ liệu):
  - Khoá GPG `~/.tsudev-pkg-gpg` (700, tệp 600, ổ Linux): khoá chính `9745B6AF3EA33C74` (cert) và khoá con ký `051C9393F5F697D0` đều có cờ
    `P` (đã bảo vệ bằng passphrase) theo `gpg-connect-agent KEYINFO` - nhóm A ĐẠT, không xoay, không đổi khoá.
  - ⛔ **HARD STOP 4a**: `PASSPHRASE-KHOA-CHINH.txt` (44 byte, 600) là RAW_TOKEN nằm CÙNG thư mục với khoá ⇒ passphrase vô nghĩa nếu thư mục bị chép.
    Đã dừng mọi thao tác với tệp. Không có script nào đọc tệp này lúc chạy: chỉ `tools/tao-khoa-gpg-kho.sh` (chạy một lần lúc tạo khoá 11/11,
    tự từ chối khi khoá đã có); CI ký bằng secret `PKG_GPG_SIGNING_KEY` (Environment `packages`), không cần tệp này.
  - 👤 Chủ dự án (đúng như script đã in lúc tạo khoá, làm ở terminal riêng, không qua agent):
    1. Chép passphrase vào trình quản lý mật khẩu, rồi `shred -u ~/.tsudev-pkg-gpg/PASSPHRASE-KHOA-CHINH.txt`.
    2. Sao lưu thư mục khoá ra USB/ổ ngoại tuyến (2 bản; nếu ra ổ có thể lên mạng thì `age -p`), rồi xoá khỏi máy này.
    3. Gia hạn khoá con trước 10/2028 theo bước 3 của script.
- 02/12/2026 (sau khi chủ dự án báo đã sao lưu ra USB): bản sao thấy được từ máy `/mnt/e/disk-D/.vscode/.tsudev-pkg-gpg` khớp sha256 toàn bộ
  với bản gốc. Tạo thêm bản mã hoá `/mnt/e/tsudev-sao-luu/tsudev-pkg-gpg-20261202.tar.age` (người nhận `AGE_RECIPIENT` ở
  `~/.config/tsumind/backup-age.env`), giải mã thử khớp từng byte, `gpg --list-secret-keys` thấy đủ `9745B6AF3EA33C74` + `051C9393F5F697D0`.
  Sau đó `shred -u` mọi tệp + xoá `~/.tsudev-pkg-gpg` khỏi máy. CI không bị ảnh hưởng (ký bằng secret `PKG_GPG_SIGNING_KEY`).
  - Gia hạn khoá con (trước 10/2028): giải mã `.tar.age` vào thư mục tạm trên ổ Linux (700), làm bước 3 của `tools/tao-khoa-gpg-kho.sh`, xong `shred`.
  - Bản rõ `/mnt/e/disk-D/.vscode/.tsudev-pkg-gpg`: so khớp với `.age` rồi ghi đè + xoá (02/12, chủ dự án ủy quyền).
- **Trạng thái: XONG**.
