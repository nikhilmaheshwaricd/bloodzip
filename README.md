# BloodZip

**Your files. Your machine. No bloat.**

A lightweight, native archive manager built with the Blood programming language.
No Electron, no webview, no account, no telemetry — fully offline.
BloodZip is an independent open-source project, not affiliated with the Blood language maintainers.

## v0.1.0

First complete usable preview: native desktop archive manager for macOS Apple Silicon.

## Features (verified)

- Native macOS desktop app: open/browse ZIP archives, create ZIPs, extract all or selected entries, integrity test, entry preview for text files, sorting by name/size, light/dark themes, recent archives
- Archive Health & Insights: file/folder counts, original/compressed sizes, percent saved, largest entry, unsafe-path and extreme-ratio warnings (structural inspection, not antivirus)
- CLI: compress multiple files/directories in one invocation; `-f` overwrite and `--skip-existing` extraction policies; duplicate-input detection
- Unicode filenames, empty files/directories, nested folders
- Clear CLI errors with documented exit codes

## Formats & platforms

| | |
|---|---|
| Formats | ZIP (create + extract) |
| Platform | macOS 15+ on Apple Silicon |

## Download

Download `BloodZip-0.1.0.dmg` from GitHub Releases, open it, and drag `BloodZip.app` to Applications. Builds are ad-hoc signed but **not notarized** — on first launch, right-click the app → **Open**. Verify downloads with the attached `SHA256SUMS.txt` (`shasum -a 256 -c`).

## Build

Requires Blood 0.0.25 and macOS 15+ on Apple Silicon:

```sh
curl -fsSL https://blood-lang.org/install.sh | sh
export PATH="$HOME/.blood/bin:$PATH"

blood check && blood lint && blood test
blood build bloodzip.main -o bin/bloodzip
blood build bloodzip.desktop.main -o bin/bloodzip-desktop
./scripts/package-macos.sh   # BloodZip.app + DMG + tarball (ad-hoc signed)
```

## CLI usage

```sh
bloodzip compress ./documents -o documents.zip
bloodzip extract documents.zip -o ./output
bloodzip extract documents.zip --entry notes.txt -o ./output
bloodzip list documents.zip
bloodzip test documents.zip
```

## Known limitations

- Archives are processed in memory (ZIP archives up to 256 MiB, entries up to 64 MiB); streaming support is not implemented yet.
- Desktop operations run synchronously (no background progress bar yet); very large archives may briefly freeze the window.
- No Finder drag-and-drop yet — use Open/Create dialogs, or pass a ZIP path as a CLI argument / Finder "Open With".
- Encrypted archives and compression methods other than Stored/DEFLATE are refused.

## License

MIT — see [LICENSE](LICENSE).

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). Security reports:
[SECURITY.md](SECURITY.md).
