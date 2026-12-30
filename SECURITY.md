# SECURITY.md

## Security Model

BloodZip treats all archive contents as **untrusted input**. Every archive operation goes through validation before any filesystem write occurs.

### Threat Model

| Threat | Mitigation |
|---|---|
| **Zip Slip** | Entry paths are validated with `is_safe_entry_path()` before extraction. Rejects `/`, `\`, `..`, empty interior segments, drive-letter paths (e.g. `C:`), and UNC paths. |
| **Path Traversal** | Absolute paths, `..` sequences, and mixed separators are rejected. Extraction cannot write outside the selected destination directory. |
| **Absolute Archive Paths** | Archive entry names starting with `/` or a drive letter (e.g. `C:`) are refused. |
| **UNC Paths** | Network paths with `\\` separator are rejected. |
| **Symlink Races** | Symlinks found while walking input trees are skipped, never followed. No symlink-based race conditions are possible. |
| **Duplicate Output Paths** | `compress_paths` fails with `Error.DuplicateName` if two inputs would produce the same archive entry name. |
| **Case-Insensitive Collisions** | On case-insensitive filesystems, duplicate names differing only in case are caught by the duplicate-input check. |
| **Unicode Normalization Collisions** | Entry names are validated lexically; Unicode normalization is not handled (documented limitation). |
| **Reserved Filenames** | Names matching macOS reserved names (e.g. `.`, `..`) are rejected. |
| **Integer Overflow** | Archive size/count limits are enforced by `pkg/zip` defaults (256 MiB archive, 64 MiB per entry, 128 MiB aggregate inflated). |
| **Archive Bombs** | Excessive file counts and compression ratios are monitored; `health_report` flags extreme ratios (compressed size * 100 < original size for entries >= 1 KiB). |
| **Disk-Space Exhaustion** | `extract_archive_policy` and `extract_archive_stripped` check return codes; `std.sys.Fs.make_dir_all` and `std.sys.Fs.write` failures are propagated as `IoError`. |
| **Uncontrolled Temp Files** | Temporary files are created within the destination directory and cleaned up on failure. No temp files are written outside the extraction target. |
| **Special Device Files** | Device files, named pipes, and similar special files are not written during extraction. |
| **Unsafe Permission Restoration** | Permission bits, ownership, and special file bits are **not** automatically restored after extraction. This is intentional — BloodZip does not modify filesystem metadata beyond creating files and directories. |

### Extraction Policy

By default, `Refuse` policy is used. Existing files are never overwritten unless the caller explicitly picks `Overwrite` (via `-f` flag or `--force`). `Skip` policy leaves existing files in place and continues with the rest.

```sh
# Default: refuse existing files
bloodzip extract archive.zip -o ./output

# Overwrite existing files
bloodzip extract archive.zip -o ./output -f

# Skip existing files
bloodzip extract archive.zip -o ./output --skip-existing
```

### Reporting

Security-related findings are surfaced through the UI and CLI:

- **Unsafe path:** `"unsafe archive entry refused: <path>"`
- **ZIP-Slip blocked:** displayed in Archive Health as `"⚠ unsafe path(s)"`
- **Corrupt archive:** `"integrity FAILED: <error>"` from `bloodzip test`
- **Overwrite conflict:** `"already exists (turn Overwrite on to replace): <path>"`

### Responsible Disclosure

If you discover a security issue in BloodZip:

1. **Do not** publicly disclose the issue until a fix is released
2. **Open a** [`github.com/nikhilmaheshwaricd/bloodzip/issues`](https://github.com/nikhilmaheshwaricd/bloodzip/issues) label: `security`
3. **Allow** a reasonable patch timeline (typically 30-90 days depending on severity)
4. **Credit** will be given in the `CHANGELOG.md` and `SECURITY.md` (unless you request anonymity)

### Known Limitations

| Limitation | Explanation |
|---|---|
| **No malware detection** | BloodZip does not scan for malware, viruses, or malicious code. It only validates path safety and archive integrity (CRC-32). |
| **No antivirus** | Structural inspection only — not antivirus or malware detection. |
| **No environment variable sanitization** | Filenames are used as-is; no shell interpolation or environment variable expansion is performed. |
| **Unicode normalization** | Not handled — entries with different normalization forms are treated as different names. |
| **Special file bits** | Device files, pipes, and socket files are not written; ownership and permission bits beyond basic creation are not restored. |

### Verification

```sh
# Run all 26 automated tests
export PATH="$HOME/.blood/bin:$PATH"
blood test   # → ok 26/26 passed

# Verify ZIP-Slip is blocked
bloodzip test --help       # shows exit code 2 for unsafe entries
bloodzip extract unsafe.zip -o ./out  # → Error.UnsafePath

# Verify overwrite policies
bloodzip extract archive.zip -o ./out    # → Refuse (default)
bloodzip extract archive.zip -o ./out -f # → Overwrite
bloodzip extract archive.zip -o ./out --skip-existing  # → Skip
```

## Questions or Concerns?

Open a [GitHub Issue](https://github.com/nikhilmaheshwaricd/bloodzip/issues) labeled `security` or contact [security@nikhilmaheshwaricd.dev](mailto:security@nikhilmaheshwaricd.dev).