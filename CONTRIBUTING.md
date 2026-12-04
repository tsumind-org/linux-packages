# Contributing to linux-packages

The [TsuMIND contribution guide](https://github.com/tsumind-org/.github/blob/main/CONTRIBUTING.md) applies (issues, pull requests,
Conventional Commits, code of conduct). This file adds what is specific to the APT/RPM repository `pkg.tsumind.com`.

_Tiếng Việt: theo hướng dẫn chung ở liên kết trên; tệp này chỉ thêm phần riêng của kho gói. Issue viết tiếng Việt hoặc tiếng Anh đều được._

## Requirements for a pull request

- Packages are built only from files published in a GitHub Release of `tsumind-org`, checked against the release's SHA-256 sums. Nothing is
  rebuilt from source here.
- Never commit a private key. CI signs with a subkey stored in the `packages` environment; pull requests build the whole repository with a
  throwaway key.
- A change in the behaviour of a script in `tools/`, `scripts/` or `worker/` MUST come with a test in the same pull request; a bug fix comes
  with a regression test.
- All checks below pass with zero warnings. Fix a warning; do not silence it without a written reason.
- Add a line to `CHANGELOG.md` when users of the repository (people running `apt`/`dnf`, or sites reading `catalog.json`) are affected.
- Changes to `LICENSE`, `NOTICE`, `keys/` or `.github/workflows/` need the owner's approval (the `Bảo vệ bản quyền` check, see `AGENTS.md`).

## Checks

```bash
python3 -I tools/test_dung_kho.py                              # repository builder and upload script
(cd worker && npm test)                                        # Worker serving pkg.tsumind.com
node --test scripts/bao-ve-ban-quyen.test.mjs                  # licence protection gate
uvx ruff@0.17.6 check tools                                    # Python linter
uvx --from shellcheck-py shellcheck tools/*.sh                 # shell linter
```

Every pull request also builds the full repository with a temporary key and installs the packages for real on Ubuntu 22.04/24.04,
Debian 12/13 and Fedora, plus ARM64 (`.github/workflows/ci.yml`).

Vulnerabilities: never in a public issue, see [SECURITY.md](SECURITY.md).
