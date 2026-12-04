# Chính sách bảo mật

Không mở issue công khai cho lỗ hổng. Báo riêng qua
[GitHub Security Advisories](https://github.com/tsumind-org/linux-packages/security/advisories/new) hoặc thư
`security@tsumind.com`. Lỗi của một ứng dụng trong kho thì báo ở repo của ứng dụng đó.

Phạm vi repo này: công cụ dựng kho (`tools/`), Worker phục vụ `pkg.tsumind.com` (`worker/`), chữ ký và siêu dữ liệu APT/RPM.

## Kiểm khoá ký

Siêu dữ liệu kho ký bằng khoá GPG ở [`keys/`](keys/). So vân tay với [tsumind.com/apps](https://tsumind.com/apps):

```bash
gpg --show-keys --with-fingerprint keys/tsudev-archive-keyring.gpg
```

## English

Report vulnerabilities privately through GitHub Security Advisories (link above) or `security@tsumind.com`.
Please do not open a public issue.
