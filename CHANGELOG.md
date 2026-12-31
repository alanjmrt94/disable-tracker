# Changelog

Spanish notes: [CHANGELOG-es.md](CHANGELOG-es.md).

## 0.2.3 — 2026-12-30

- `--version` also reads `VERSION` from `$prefix/share/doc/disable-tracker/VERSION`.
- Published on the `ubuntu-tools` PPA.
- Next local packaging: `debhelper-compat` 13 by default and 12 only on the Focal source (`0.2.3-2`). Not uploaded yet.
- Release notes: English in `CHANGELOG.md`, Spanish in `CHANGELOG-es.md`.

## 0.2.2 — 2026-12-30

- Logs and dry-run interpolate unit names, paths and the unknown argument.
- `--version` / `-V`.
- Man pages in English and Spanish.
- CLI tests that do not mutate the host (`make check`).
- Makefile with Debian/PPA targets (`deb`, `deb-src`, `sign`, `ppa-series`). No upload.

## 0.2.1 — 2026-12-29

- `disable` masks `--user` only by default. `--global` affects every user and asks for extra confirmation.
- `pkill -x` with concrete process names; no longer uses a broad `-f`.
- Only file search providers are disabled (Nautilus / Documents).
- Snapshot in a `0700` directory and a `0600` file.
- `sudo -n` if there is no TTY. Depends: `procps`; Recommends: `sudo`.
- Help and README: `restore` also asks for confirmation.

## 0.2.0 — 2026-12-28

- `disable` asks for confirmation; `--yes`, `--dry-run` and `status`.
- Depends: gsettings (`libglib2.0-bin`) and systemd.

## 0.1.0 — 2026-12-24

- Repo skeleton: existing script, README, Makefile and debian stub.
- Not published on the PPA yet.
