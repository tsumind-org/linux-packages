# STATE.md - Trạng thái linux-packages

> Agent đọc tệp này ở đầu mỗi phiên và cập nhật ở cuối mỗi phiên. Kế hoạch: `docs/PLAN.md`.

## Chờ chủ dự án

- [OWNER] Phase DUY: PR #44 (nâng cổng bản quyền, làn C) - check xanh, rà độc lập opus ĐẠT; bộ phân loại Claude Code chặn
  `duyet-pr.py --gop` (`[Undermining Oversight]`) nên chờ chủ dự án duyệt + gộp.
- [OWNER] Duyệt Environment `packages` cho lượt `xuat-ban` 47471479930 (đưa `paused` của PR #48 lên `catalog.json`): máy chưa
  cài `duyet-moi-truong.py` (HD-0025), agent không duyệt tay bằng `gh api`.

- [OWNER] PR #50 (đồng bộ bộ quy ước v13.38.0, HD-0025 mục 1): check xanh; `scripts/check-standards.sh` trùng byte tag v13.38.0,
  `MANIFEST.sha256` trùng tag, diff chỉ thêm kiểm tra cho repo trung tâm. Bộ phân loại chặn `duyet-pr.py --gop` làn B
  (`[Undermining Oversight]`) ⇒ chờ chủ dự án duyệt + gộp.

## Hàng đợi (làm từ trên xuống)

- [ ] HD-0025 (ADR-0022): sau PR #50 và khi `duyet-moi-truong.py` đã cài ⇒ duyệt lượt `xuat-ban` 47471479930 qua công cụ kèm
  `--ra-doc-lap` (khoá ký), ghi một dòng STATE, đóng phiếu `20261205_HD-0025.linux-packages_quyen-agent-toan-phan.md`.

- [ ] LP3: SẴN SÀNG - tsumind #495, #496 lên production (deploy-2026.12.05.1); đã kiểm 05/12/2026: `install.sh` có `PKG_BASE="https://pkg.tsumind.com"`, `/apps` hết `pkg.tsudev.com`, `key-continuity/linux-packages.json(+.sig)` 200 trên tsumind.com và tsudev.com, trùng byte với repo. Rồi mục cuối LP2 - xem `docs/PLAN.md`.

## Đã hoàn thành (mới nhất trên cùng)

- 05/12/2026 - HD-0024 xong (PR #48 gộp qua `duyet-pr.py`): `catalog.json` thêm `paused` (true khi có `dongBang`), test `TestCatalog`, README/CHANGELOG; phiếu HD-0026
  gửi website chính `tsumind-org/tsumind`. Lên production ở lượt `xuat-ban` kế.

- 05/12/2026 - Phase WEB xong: PR #46 gộp (chủ dự án duyệt), lượt `worker` 47467637323 (chủ dự án duyệt, huỷ lượt cũ 47342270622 kẹt hàng đợi).
  `/security` 200 có "Báo lỗ hổng" trên pkg.tsumind.com và pkg.tsudev.com, HSTS có `preload`, `security.txt` `Policy:` đúng, Observatory A+ 110.
  Đóng phiếu SEC2, AV1; UI2 đóng phần A. Trang chính mới lên ở lần `xuat-ban` kế.

- 05/12/2026 - Phase WEB (mã): PR #46 trang `/security` + HSTS `preload` + sửa tràn ngang 360px trang chính. Đo 04/12: SSL Labs A+ 4/4,
  Observatory A+ 110, Scorecard 7, VirusTotal 0/92, Safe Browsing sạch. `tsumind.com` chưa nộp HSTS preload (việc website chính).

- 04/12/2026 - Phase KL xong: lượt ký 47356722974 (Environment `packages`, phiên điều phối duyệt) thành công; thêm
  `docs/key-continuity/linux-packages.json.linux-packages-archive.sig`, `kiem-lien-tuc-khoa.py` thoát 0; gửi phiếu WEB tới website chính.

- 04/12/2026 - Phase KL bước 1-2: soạn `docs/key-continuity/linux-packages.json` (khoá OpenPGP kho, vân tay
  `388310F47FA8224D76C0A9C79745B6AF3EA33C74`), cổng `--nhap` thoát 3. PR #42 gộp, SHA-256 chốt `9be92366…9968`. Thử luồng ký bằng khoá giả chỉ nạp khoá con: cổng thoát 0.

- 04/12/2026 - Phase HH xong: PR #40 gộp qua `duyet-pr.py` (ADR-0020); chủ dự án nộp hồ sơ OpenSSF 17474, đạt `passing` 100%, gắn huy hiệu.

- 04/12/2026 - Phase HH: Kế hoạch huy hiệu, `CONTRIBUTING.md`, `CHANGELOG.md`, phần tiếng Anh của README, hồ sơ OpenSSF 17474 (điền thử 100%).
  Sửa `day-len-r2.sh` gắn nhầm kiểu `application/pgp-keys` cho `Release.gpg`, kèm test. Phiếu LO-0013 (tên gói `tsumind-<ten>` trong
  PACKAGING.md) gửi bộ quy ước, đã xử lý ở PR tsumind-standards #282.

- 04/12/2026 - Lượt `xuat-ban` 47337042729 (chủ dự án duyệt) ký và đẩy kho; `tsumind-archive-keyring.gpg`, `rpm/tsumind.repo` trả 200, khoá giống
  từng byte bản cũ. Lượt `worker` 47337042681: token CI đủ quyền với cả hai zone. PR #39 gộp (workflow, README), PR #34 đóng.

- 04/12/2026 - Phase LP1: PR #36 gộp, triển khai Worker tay bằng `wrangler` (chủ dự án ủy quyền), `pkg.tsumind.com` trả 200. PR #37 gộp, triển khai Worker lần hai.

## Vấn đề đã biết

- Gói `tsudev-files` 2.4.x (đóng băng) không khai báo `libxkbcommon`; Fedora 45 tối giản cài xong thiếu thư viện này. Sửa cần phát hành bản Linux
  mới, trái ADR-0009, nên `tools/kiem-cai.sh` chỉ cảnh báo.

## Quyết định quan trọng

- 04/12/2026 - XD-0003 (phiên điều phối báo, chủ dự án chốt lần cuối): agent tự duyệt MỌI Environment kể cả khoá ký qua
  `duyet-moi-truong.py` (Phase AD22 bộ quy ước, kèm rà độc lập opus); trước khi công cụ phát hành, gửi run id cho phiên điều phối.

- 04/12/2026 - Sản phẩm Linux tạm dừng ghim `ref` + `dongBang` ở `products.json`, vì repo sản phẩm bỏ kênh apt/rpm là gói bị xoá khỏi kho.
- 04/12/2026 - Email người duy trì gói là `contact@tsumind.com`: `pkg@tsumind.com` chưa nhận thư.
- 04/12/2026 - Worker dùng `custom_domain` cho host mới, không gắn tên miền R2.
