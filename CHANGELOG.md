# Changelog

Changes that affect users of the repository `pkg.tsumind.com`. The repository has no numbered releases: it is published from `main`, so
entries are dated. Notes for each app version are in the GitHub Releases of that app.

_Tiếng Việt: thay đổi ảnh hưởng người dùng kho, ghi theo ngày; ghi chú từng phiên bản app nằm ở Release của app đó._

## 30/12/2026

- `https://pkg.tsumind.com/security` and `security.txt` no longer link to GitHub. Report a vulnerability to `security@tsumind.com`. The OpenSSF
  Scorecard row was removed because its result page is only addressable by source repository.

## 27/12/2026

- Removed package: `tsudev-luyen-go-phim`. The desktop version is discontinued, and there is no replacement package. To uninstall it:
  `sudo apt remove tsudev-luyen-go-phim` or `sudo dnf remove tsudev-luyen-go-phim`.

## 05/12/2026

- `catalog.json` adds `paused` to each package: `true` when Linux releases of that app are paused (the package stays installable
  but gets no new versions). Currently `tsudev-files`, `tsudev-luyen-go-phim` and `tsudev-sound-db`.
- New page `https://pkg.tsumind.com/security`: how to report a vulnerability, third-party evidence with links and dates (OpenSSF, SSL Labs,
  HTTP Observatory, VirusTotal, Safe Browsing) and how to check the signing key. `security.txt` now points `Policy:` to it.
- The old setup files (`tsudev-archive-keyring.gpg`, `.asc`, `rpm/tsudev.repo`) are no longer stored in the repository or listed in
  its directory pages. Their URLs still answer with the same content as the new files, so machines set up before 04/12/2026 keep
  working, including `dnf` re-downloading the key after `dnf clean all`. New setups use the `tsumind-*` files.
- HSTS header adds `preload`. The front page links to `/security` and no longer scrolls sideways on narrow phones.

## 04/12/2026

- The repository moved to `https://pkg.tsumind.com`. New setup files: `tsumind-archive-keyring.gpg`, `tsumind-archive-keyring.asc` and
  `rpm/tsumind.repo`; the signing key is unchanged, byte for byte. `pkg.tsudev.com` and the old file names keep working.
- Linux builds other than Lotus Share are paused: their last published packages stay installable.
- `security.txt` is published at `https://pkg.tsumind.com/.well-known/security.txt`.
- Release data is filtered before it is written into package metadata.
- Uploads label `Release.gpg` as a detached signature (`application/pgp-signature`) instead of a key.

## 17/11/2026

- New package: `tsudev-sound-db` (Sound Db).

## 13/11/2026

- New package: `tsudev-files`, for x64 and ARM64.
- New package: `tsudev-luyen-go-phim`.
- A Worker now serves the site, so `/`, `/apt/` and `/rpm/` show an index instead of an error page.
- `catalog.json`: machine-readable list of every package in the repository.

## 12/11/2026

- New package: `lotus-share`, which replaces `tsudev-lotus` (`apt upgrade` and `dnf upgrade` switch automatically).

## 11/11/2026

- First release of the APT/RPM repository.
