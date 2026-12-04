# OpenSSF Best Practices - linux-packages

Câu trả lời tự chứng nhận mức _passing_ trên [bestpractices.dev](https://www.bestpractices.dev/), theo `.standards/docs/CERTIFICATION.md`.
Nguồn sự thật là [`openssf-best-practices.json`](openssf-best-practices.json); tệp này là bản cho người đọc.

- Hồ sơ: [17474](https://www.bestpractices.dev/projects/17474)
- Đối chiếu: 04/12/2026, bộ quy ước 13.29.0
- **Kết quả**: tạo và điền thử 04/12/2026, trang chấm 100% mức passing; chưa nộp (chờ PR có CONTRIBUTING/CHANGELOG gộp vào `main` và
  chủ dự án ủy quyền nộp, ADR-0012 mục 2.5)

| Tiêu chí | Trạng thái | Bằng chứng |
| --- | --- | --- |
| `description_good` | Met | README.md has an English summary: the official APT/RPM repository for TsuMIND apps on Linux, served at https://pkg.tsumind.com, with the setup commands: https://github.com/tsumind-org/linux-packages/blob/main/README.md |
| `interact` | Met | README.md explains how to add the repository and install packages; CONTRIBUTING.md explains how to contribute; the issue forms explain how to report bugs and request features: https://github.com/tsumind-org/linux-packages/blob/main/CONTRIBUTING.md |
| `contribution` | Met | CONTRIBUTING.md, together with the organization guide it links to, describes the pull request process: https://github.com/tsumind-org/linux-packages/blob/main/CONTRIBUTING.md |
| `contribution_requirements` | Met | CONTRIBUTING.md lists the requirements: packages only from released files checked by SHA-256, no private keys, tests for behaviour changes, zero warnings: https://github.com/tsumind-org/linux-packages/blob/main/CONTRIBUTING.md#requirements-for-a-pull-request |
| `floss_license` | Met | Apache-2.0: https://github.com/tsumind-org/linux-packages/blob/main/LICENSE |
| `floss_license_osi` | Met | Apache-2.0 is approved by the Open Source Initiative. |
| `license_location` | Met | LICENSE at the repository root: https://github.com/tsumind-org/linux-packages/blob/main/LICENSE |
| `documentation_basics` | Met | README.md covers adding the repository on Debian/Ubuntu and Fedora, how packages are built and signed, the keys, and how to add a product: https://github.com/tsumind-org/linux-packages/blob/main/README.md |
| `documentation_interface` | Met | The external interface is the APT/RPM repository layout and catalog.json (schema 1); README.md documents both: https://github.com/tsumind-org/linux-packages/blob/main/README.md |
| `sites_https` | Met | The project site https://pkg.tsumind.com (HSTS), the repository and the downloads on GitHub are served over HTTPS only. |
| `discussion` | Met | GitHub Issues and pull requests are public, searchable and URL-addressable: https://github.com/tsumind-org/linux-packages/issues |
| `english` | Met | README.md has an English summary, CONTRIBUTING.md and CHANGELOG.md are in English, SECURITY.md has an English section, and reports are accepted in English: https://github.com/tsumind-org/linux-packages/blob/main/CONTRIBUTING.md |
| `maintained` | Met | Actively maintained, with pull requests merged in December 2026 (move to pkg.tsumind.com): https://github.com/tsumind-org/linux-packages/commits/main |
| `repo_public` | Met | Public git repository: https://github.com/tsumind-org/linux-packages |
| `repo_track` | Met | git records what changed, who changed it and when: https://github.com/tsumind-org/linux-packages/commits/main |
| `repo_interim` | Met | Work in progress is pushed to public branches and reviewed in pull requests before it reaches main: https://github.com/tsumind-org/linux-packages/pulls?q=is%3Apr |
| `repo_distributed` | Met | git. |
| `version_unique` | Met | The repository is published from main, so each state is identified by its commit SHA; every package carries the unique version of the app release it was made from: https://github.com/tsumind-org/linux-packages/blob/main/products.json |
| `version_semver` | Unmet | The repository has no numbered releases; it is published from main. |
| `version_tags` | Unmet | The repository has no numbered releases, so there are no release tags. |
| `release_notes` | Met | CHANGELOG.md has dated, human-readable notes of the changes that affect users: https://github.com/tsumind-org/linux-packages/blob/main/CHANGELOG.md |
| `release_notes_vulns` | N/A | No publicly known vulnerability (CVE or similar) has been fixed in this project. |
| `report_process` | Met | Bugs are reported with the bug report form in GitHub Issues: https://github.com/tsumind-org/linux-packages/issues/new/choose |
| `report_tracker` | Met | GitHub Issues: https://github.com/tsumind-org/linux-packages/issues |
| `report_responses` | Met | Both issues filed so far (#3 and #5, opened by the publish workflow when a real install failed) were answered by a maintainer within 2 days: https://github.com/tsumind-org/linux-packages/issues?q=is%3Aissue |
| `enhancement_responses` | Met | No enhancement request has been filed so far (checked 4 December 2026). |
| `report_archive` | Met | GitHub Issues are public and searchable: https://github.com/tsumind-org/linux-packages/issues?q=is%3Aissue |
| `vulnerability_report_process` | Met | SECURITY.md explains how to report a vulnerability privately: https://github.com/tsumind-org/linux-packages/blob/main/SECURITY.md |
| `vulnerability_report_private` | Met | GitHub private vulnerability reporting is enabled: https://github.com/tsumind-org/linux-packages/security/advisories/new |
| `vulnerability_report_response` | Met | No vulnerability report was received in the last 6 months. The organization policy commits to a first reply within 7 days: https://github.com/tsumind-org/.github/blob/main/SECURITY.md |
| `build` | Met | python3 tools/dung_kho.py build builds the whole repository (packages, signed metadata, catalog.json); CI runs it on every pull request: https://github.com/tsumind-org/linux-packages/blob/main/.github/workflows/ci.yml |
| `build_common_tools` | Met | The build uses nfpm, apt-ftparchive, createrepo_c, rpmsign and GnuPG, installed by tools/cai-cong-cu.sh. |
| `build_floss_tools` | Met | nfpm, apt-ftparchive, createrepo_c, rpm, GnuPG, Python and Node.js are FLOSS. |
| `test` | Met | Automated tests are in the repository under its FLOSS license and CONTRIBUTING.md shows how to run them: https://github.com/tsumind-org/linux-packages/blob/main/CONTRIBUTING.md#checks |
| `test_invocation` | Met | Standard commands (python3, npm test, node --test), listed in CONTRIBUTING.md: https://github.com/tsumind-org/linux-packages/blob/main/CONTRIBUTING.md#checks |
| `test_most` | Met | Unit tests cover the release data filters, HTML escaping, upload content types, the Worker routes (Range, 304, 404, methods) and the licence gate; every pull request also builds the full repository and installs every package for real on 5 distributions and ARM64: https://github.com/tsumind-org/linux-packages/blob/main/.github/workflows/ci.yml |
| `test_continuous_integration` | Met | GitHub Actions runs the tests, a full build and real installs on every pull request: https://github.com/tsumind-org/linux-packages/blob/main/.github/workflows/ci.yml |
| `test_policy` | Met | CONTRIBUTING.md: a change in script behaviour MUST come with a test in the same pull request: https://github.com/tsumind-org/linux-packages/blob/main/CONTRIBUTING.md#requirements-for-a-pull-request |
| `tests_are_added` | Met | The most recent behaviour changes added tests in the same pull request: the release data filter added tools/test_dung_kho.py and Worker tests: https://github.com/tsumind-org/linux-packages/pull/37 |
| `tests_documented_added` | Met | The policy is part of the pull request requirements: https://github.com/tsumind-org/linux-packages/blob/main/CONTRIBUTING.md#requirements-for-a-pull-request |
| `warnings` | Met | ruff for the Python tools and shellcheck for the shell scripts, listed in CONTRIBUTING.md, plus CodeQL for Python, JavaScript and workflows: https://github.com/tsumind-org/linux-packages/blob/main/CONTRIBUTING.md#checks |
| `warnings_fixed` | Met | ruff 0.17.6 and shellcheck report 0 findings in tools/, and there are 0 open CodeQL alerts (checked 4 December 2026). |
| `warnings_strict` | Unmet | ruff and shellcheck run with their default rule sets, not the strictest ones. |
| `know_secure_design` | Met | The threat model documents assets, threats, least privilege for automation (offline primary key, signing subkey behind a protected environment) and validation of untrusted input: https://github.com/tsumind-org/linux-packages/blob/main/docs/THREAT_MODEL.md |
| `know_common_errors` | Met | The threat model covers the errors relevant here (injection through release data and package metadata, tampered downloads, path traversal in the Worker, key compromise) and the mitigation of each: https://github.com/tsumind-org/linux-packages/blob/main/docs/THREAT_MODEL.md |
| `crypto_published` | Met | Only published algorithms are used: OpenPGP signatures (RSA, RFC 9580/4880) with SHA-256/SHA-512, and SHA-256 (FIPS 180-4) to verify downloads. |
| `crypto_call` | Met | Signing is done by GnuPG and rpmsign; hashing by the Python standard library (hashlib): https://github.com/tsumind-org/linux-packages/blob/main/tools/dung_kho.py |
| `crypto_floss` | Met | GnuPG, rpm and Python hashlib are FLOSS. |
| `crypto_keylength` | Met | The signing keys are RSA-4096 (primary certification key and signing subkey): https://github.com/tsumind-org/linux-packages/blob/main/tools/tao-khoa-gpg-kho.sh |
| `crypto_working` | Met | Only RSA-4096, SHA-256 and SHA-512 are used. |
| `crypto_weaknesses` | Met | Signatures use SHA-256/SHA-512 digests; no SHA-1 or MD5. |
| `crypto_pfs` | N/A | The project implements no network protocol; HTTPS for pkg.tsumind.com is terminated by Cloudflare. |
| `crypto_password_storage` | N/A | The project stores no passwords. |
| `crypto_random` | Met | The only keys are the GPG signing keys, generated by GnuPG with its cryptographically secure random number generator: https://github.com/tsumind-org/linux-packages/blob/main/tools/tao-khoa-gpg-kho.sh |
| `delivery_mitm` | Met | The repository is served over HTTPS, and apt and dnf verify the GPG signatures of the metadata and packages, so a man in the middle cannot substitute packages. |
| `delivery_unsigned` | Met | Hashes of the source files are retrieved over HTTPS only (GitHub Releases) and repository metadata is GPG-signed. |
| `vulnerabilities_fixed_60_days` | Met | No known unpatched vulnerability: 0 open Dependabot alerts and 0 open CodeQL alerts (checked 4 December 2026). |
| `vulnerabilities_critical_fixed` | Met | No critical vulnerability has been reported. |
| `no_leaked_credentials` | Met | 0 open secret scanning alerts and 0 gitleaks findings over the full history (checked 4 December 2026). Only public keys are in keys/. |
| `static_analysis` | Met | CodeQL default setup (Python, JavaScript, GitHub Actions): https://github.com/tsumind-org/linux-packages/actions/workflows/github-code-scanning/codeql |
| `static_analysis_common_vulnerabilities` | Met | The CodeQL security queries look for common vulnerabilities such as injection, path traversal and unsafe workflows. |
| `static_analysis_fixed` | Met | 0 open CodeQL alerts. The open OpenSSF Scorecard findings are about repository process (review, branch protection), not exploitable code. |
| `static_analysis_often` | Met | CodeQL runs on pull requests, on pushes to main and weekly. |
| `dynamic_analysis` | Unmet | No dynamic analysis tool is run; the reason is recorded in the threat model: https://github.com/tsumind-org/linux-packages/blob/main/docs/THREAT_MODEL.md |
| `dynamic_analysis_unsafe` | N/A | No memory-unsafe language is used (Python, JavaScript, shell). |
| `dynamic_analysis_enable_assertions` | Unmet | No dynamic analysis is run. |
| `dynamic_analysis_fixed` | N/A | No dynamic analysis is run, so there are no findings. |

Tổng: 57 Met, 5 N/A, 5 Unmet.
