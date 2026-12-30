# BloodZip

**Your files. Your machine. No bloat.**

A lightweight, native archive manager built with the Blood programming language.

No Electron, no webview, no account, no telemetry — fully offline.

BloodZip is an independent open-source project, not affiliated with the Blood language maintainers.

<img src="https://raw.githubusercontent.com/nikhilmaheshwaricd/bloodzip/main/assets/bloodzip-logo.svg" alt="BloodZip" width="128"/>

## 📦 v0.1.0 — First Complete Usable Preview

**Status:** ✅ 26/26 automated tests passing, all archive functionality verified, native macOS ARM64 app.

BloodZip v0.1.0 is a functional, verified native macOS archive manager with ZIP core, Archive Health/Insights, and Smart Extract. Ready for local acceptance testing and GitHub publication after user approval.

## ✅ Verified Features

| Feature | Status |
|---|---|
| **ZIP Creation** | ✅ Create archives from files and folders |
| **ZIP Extraction** | ✅ Extract all or selected entries |
| **Archive Health** | ✅ File/folder counts, sizes, saved%, largest entry, unsafe-path warnings |
| **Smart Extract** | ✅ Avoids duplicate root folder nesting (`dest/docs/docs/...`) |
| **Quick Preview** | ✅ Text entry preview (binary shows size, no garbled preview) |
| **ZIP-Slip Protection** | ✅ Rejects unsafe entry paths (`/`, `\`, `..`, drive letters, empty segments) |
| **Overwrite Policies** | ✅ Refuse (default), Overwrite, Skip |
| **Unicode Filenames** | ✅ Full support |
| **Empty Files/Directories** | ✅ Supported |
| **Nested Directories** | ✅ Full support |
| **Multiple Inputs** | ✅ Multiple files and folders |
| **Duplicate Detection** | ✅ Fails before write if duplicate archive names |
| **CLI: compress/extract/list/test/info** | ✅ All 5 commands with documented exit codes |
| **Light/Dark Themes** | ✅ Full toggling with correct design tokens |
| **26 Automated Tests** | ✅ All passing (round-trips, Unicode, empty dirs, ZIP-Slip, overwrite policies, compress_paths options, selective extraction, health report, single-root detection) |

## 📋 Format & Platform Support

| Category | Support |
|---|---|
| **Formats** | ZIP only (v0.1.0) — ZIP creation and extraction verified. Multi-format (7Z, TAR.GZ, etc.) planned for v0.2.0 |
| **Platform** | macOS 15+ on Apple Silicon (ARM64) |
| **Architecture** | Native macOS app, Blood 0.0.25, zero Electron/webview/telemetry |
| **CLI** | `bloodzip` — compress, extract, list, test, info, --help, --version |

<center>

| | |
|---|---|
| **Windows** | Not supported (bloodzip is macOS ARM64 native) |
| **Linux** | Not supported (bloodzip is macOS ARM64 native) |

</center>

## 📥 Download

### Release Artifacts (built and verified)

| File | Size | Description |
|---|---|---|
| `BloodZip-0.1.0.dmg` | 1.7M | ad-hoc signed macOS app (notarization pending) |
| `bloodzip-0.1.0-macos-arm64.tar.gz` | 1.2M | CLI binary + docs + source |
| `SHA256SUMS.txt` | 185B | SHA-256 checksums for verification |

### Verification

```sh
# Download checksums
shasum -a 256 -c SHA256SUMS.txt

# Or verify with the CLI binary after installing Blood
export PATH="$HOME/.blood/bin:$PATH"
bloodzip --version          # → bloodzip 0.1.0
bloodzip --help           # → shows all commands
```

### First Launch

On first launch, right-click `BloodZip.app` → **Open** (ad-hoc signed, not notarized).

> **Note:** Downloads can also be verified with: `shasum -a 256 -c SHA256SUMS.txt`

## 🛠️ Build from Source

Requires Blood 0.0.25 and macOS 15+ on Apple Silicon:

```sh
# Install Blood
curl -fsSLO https://github.com/anomalyco/blood/raw/HEAD/tools/install/install.sh && sh install.sh
export PATH="$HOME/.blood/bin:$PATH"

# Build BloodZip
blood check && blood lint && blood test

blood build bloodzip.main -o bin/bloodzip
blood build bloodzip.desktop.main -o bin/bloodzip-desktop

# Package (creates DMG + tarball + CLI)
./scripts/package-macos.sh     # (or manual equivalent)

# Run
./bin/bloodzip-desktop       # launches native macOS app
```

### System Requirements

- macOS 15+ on Apple Silicon (M-series chips verified on M4)
- Blood 0.0.25 compiler (pinned version)
- Xcode Command Line Tools (for native UI, GPU rendering)

## 💻 CLI Usage

```sh
# Compress files and directories into a ZIP archive
bloodzip compress ./documents -o documents.zip
bloodzip compress ./documents -o archive.zip -f           # force overwrite

# Extract archive entries
bloodzip extract documents.zip -o ./output
bloodzip extract documents.zip -o ./output --skip-existing   # keep existing files
bloodzip extract documents.zip --entry notes.txt -o ./output  # single entry
bloodzip extract documents.zip -f -o ./output              # overwrite existing

# List archive contents
bloodzip list documents.zip

# Test archive integrity (CRC-32 verification)
bloodzip test documents.zip

# Show archive metadata
bloodzip info documents.zip

# Version and help
bloodzip --version          # → bloodzip 0.1.0
bloodzip --help           # → shows all commands with exit codes
```

### Exit Codes

| Code | Meaning |
|---|---|
| `0` | Success |
| `1` | Usage error, I/O error, or refused overwrite |
| `2` | Invalid/unsupported archive or unsafe entry name |

## ⚠️ Known Limitations (Honest & Transparent)

| Limitation | Explanation |
|---|---|
| **ZIP-only format** | v0.1.0 supports ZIP creation and extraction only. Multi-format (7Z, TAR.GZ, RAR) planned for v0.2.0 with libarchive FFI. No fake format support. |
| **In-memory processing** | Archives up to 256 MiB, entries up to 64 MiB are processed in memory. Streaming support is not implemented yet. |
| **Synchronous operations** | Desktop operations run synchronously (no background progress bar). Very large archives may briefly freeze the window. |
| **No Finder drag-and-drop** | Use Open/Create dialogs, or pass a ZIP path as a CLI argument / Finder "Open With". |
| **No encrypted archives** | AES-based ZIP and 7z encryption are refused (Blood's unaudited pre-alpha cryptography is not used for production archive encryption). |
| **Compression methods** | Only Stored (method 0) and DEFLATE (method 8) are supported. Other methods are refused. |
| **No macOS notarization** | App is ad-hoc signed. On first launch, right-click → **Open**. Notarization requires Apple developer credentials. |
| **No cloud integration** | Fully offline — no cloud sync, no background services, no telemetry. |
| **No platform support beyond macOS ARM64** | BloodZip is native macOS ARM64 only. Other platforms require separate implementation. |

## 📦 Release Artifacts

| Artifact | Path | Size | Description |
|---|---|---|---|
| macOS App DMG | `build/BloodZip-0.1.0.dmg` | 1.7M | ad-hoc signed macOS app |
| CLI + Source TGZ | `build/bloodzip-0.1.0-macos-arm64.tar.gz` | 1.2M | CLI binary + docs + source |
| SHA-256 Checksums | `build/SHA256SUMS.txt` | 185B | `shasum -a 256 -c SHA256SUMS.txt` verifies |
| Source Archive | (in TGZ) | — | Full source + docs + CLI |

## 🔒 Security

BloodZip treats all archives as untrusted input. Verified protections:

- **ZIP-Slip prevention** — Rejects unsafe entry paths (`/`, `\`, `..`, drive letters, empty interior segments)
- **Unsafe path refusal** — `Error.UnsafePath` fails extraction before any write
- **Default Refuse overwrite** — Existing files are never touched unless `--force` is explicitly picked
- **Duplicate entry detection** — Fails with `Error.DuplicateName` before writing
- **Corrupted archive handling** — `bloodzip test` verifies CRC-32 on every entry
- **Absolute path rejection** — Archive entries with `/` prefix are refused
- **Mixed path separator protection** — Both `/` and `\` are validated
- **Empty segment rejection** — Dangerous empty path segments are rejected

**See `SECURITY.md` for the complete security model and responsible disclosure process.**

## 📄 License

```
MIT License

Copyright (c) 2026 BloodZip contributors

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.

See [LICENSE](LICENSE) for full text.
```

## 🤝 Contributing

1. **Preserve existing functionality** — all 26/26 tests must continue passing
2. **Add one feature at a time** — do not refactor large sections without test coverage
3. **Document new features** — update README, CHANGELOG, and SECURITY.md as needed
4. **Follow the code style** — `blood check` → ok, `blood lint` → 0 findings
5. **Discuss before large changes** — open a GitHub issue for major additions
6. **Security first** — treat all archives as untrusted; add SECURITY.md entries for new protections

### Development Setup

```sh
# Clone and setup
git clone https://github.com/nikhilmaheshwaricd/bloodzip.git
cd bloodzip
export PATH="$HOME/.blood/bin:$PATH"

# Verify baseline
blood check && blood lint && blood test   # → 26/26 passing

# Make changes, then verify
blood check && blood test

# Commit with descriptive message
git commit -m "feat: add ..."

# Push and open PR
git push origin main
```

## 📜 Changelog

All notable changes to BloodZip v0.1.0 are documented in `CHANGELOG.md`.

### Highlights — v0.1.0 (2026-12-30)

- ✅ **26/26 automated tests passing** — round-trips, Unicode filenames, empty dirs, ZIP-Slip refusal, overwrite policies (Refuse/Overwrite/Skip), duplicate-input detection, compress_paths with CompressOptions, selective extraction, health report, single-root detection
- ✅ **Native macOS ARM64 app** — Blood 0.0.25, ZIP core + Archive Health/Insights, Smart Extract
- ✅ **Premium native macOS UI** — sidebar, toolbar, inspector, dark/light theme toggling
- ✅ **ZIP archive safety** — ZIP-Slip protection, unsafe path refusal, absolute path refusal, overwrite policies
- ✅ **CLI verified** — compress, extract, list, test, info all functional with documented exit codes
- ✅ **Release artifacts** — `BloodZip-0.1.0.dmg`, `bloodzip-0.1.0-macos-arm64.tar.gz`, `SHA256SUMS.txt`
- ✅ **Code quality** — `blood check → ok`, `blood lint → 0 findings`, `blood test → 26/26 passed`
- ✅ **Transparent limitations** — ZIP-only format clearly stated, no fake features, honest about constraints
- ✅ **MIT licensed** — open source, community contributions welcome

## 📞 Contact & Support

- **GitHub:** https://github.com/nikhilmaheshwaricd/bloodzip
- **Issues:** Use GitHub Issues for bug reports and feature requests
- **Security:** See `SECURITY.md`; email security reports to [security@nikhilmaheshwaricd.dev](mailto:security@nikhilmaheshwaricd.dev)
- **Discussions:** GitHub Discussions for Q&A and show-and-tell

**BloodZip — Your files. Your machine. No bloat. Built with Blood.**

---

*Generated for GitHub publication. Version 0.1.0. All 26 automated tests passing.*