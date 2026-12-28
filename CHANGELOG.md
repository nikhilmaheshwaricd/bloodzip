# Changelog

All notable changes are recorded here. Format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/); versions use
SemVer-ish `0.0.x` numbering while pre-alpha.

## [0.1.0] — 2026-12-28

First complete usable preview: native desktop archive manager plus hardened CLI.

### Added

- Native macOS desktop app (`bloodzip.desktop.main`): open/browse ZIP archives,
  create ZIPs via native dialogs, extract all or selected entries,
  integrity test, entry preview for text files, sorting by name/size,
  light/dark themes, recent archives, opening archives via CLI arg / Finder "Open With".
- Archive Health & Insights in the desktop app: file/folder counts,
  original/compressed sizes, percent saved, largest entry, unsafe-path
  and extreme-ratio warnings (`bloodzip.core.health_report`).
- CLI: compress multiple files/directories in one invocation;
  `-f/--force` overwrite and `--skip-existing` extraction policies;
  duplicate-input detection; unknown-option errors.

### Fixed

- Compressed-size reporting now uses actual stored payload sizes
  throughout listing and health views.

## [0.0.1] — 2026-12-28 (untagged foundation)

Research and foundation milestone.

### Added

- Verified research notes (`docs/RESEARCH.md`): Blood 0.0.25 toolchain,
  `pkg/zip`/`pkg/tar`/`std.compress` limits, native `ui`/`ui.app`/
  `ui.desktop` APIs, and blockers (no streaming ZIP writer, no
  Finder drag-and-drop path API in 0.0.25).
- Architecture, roadmap, agent/contributor, security and build docs.
- `bloodzip` CLI proof of concept on `pkg/zip`:
  `compress` (file or directory tree, DEFLATE), `extract`, `list`,
  `test`, `info`, `--help`, `--version`, with documented exit codes.
- Safe extraction: full-archive path validation before writes,
  no-overwrite refusals, symlink-free input walking, `pkg/zip` size
  guards surfaced as errors.
- Native desktop window probe (`bloodzip.desktop.main`) built on
  `pkg/ui`/`ui.app.run` with the BloodZip palette; verified to launch
  and respond on macOS ARM64.
- Tests: 26 passing — core round-trips (deflated/stored, Unicode,
  empty files), MemFs compress/extract round-trips, empty dirs,
  selective extraction, overwrite refusals, ZIP-Slip and absolute-path
  refusals, corrupt and missing archive handling.
- Interop verified both directions against system `zip`/`unzip`.

## Known limitations

- In-memory engine with `pkg/zip` default caps (256 MiB archive /
  64 MiB entry); streaming deferred.
- No overwrite flags, no Archive Explorer UI, no TAR/ZSTD yet.
- Desktop binary was a probe at that stage.
