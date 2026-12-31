# Changelog

Notas en inglés: [CHANGELOG.md](CHANGELOG.md).

## 0.2.3 — 2026-12-30

- `--version` también lee `VERSION` desde `$prefix/share/doc/disable-tracker/VERSION`.
- Publicado en el PPA `ubuntu-tools`.
- Empaquetado local siguiente: `debhelper-compat` 13 por defecto y 12 solo en el source de Focal (`0.2.3-2`). Todavía no subido.
- Notas de versión: inglés en `CHANGELOG.md`, español en `CHANGELOG-es.md`.

## 0.2.2 — 2026-12-30

- Los logs y el dry-run interpolan nombres de units, rutas y el argumento desconocido.
- `--version` / `-V`.
- Man pages en inglés y español.
- Tests de CLI que no mutan el host (`make check`).
- Makefile con targets Debian/PPA (`deb`, `deb-src`, `sign`, `ppa-series`). Sin upload.

## 0.2.1 — 2026-12-29

- `disable` enmascara solo `--user` por defecto. `--global` afecta a todos los usuarios y pide confirmación extra.
- `pkill -x` con nombres de proceso concretos; ya no usa `-f` amplio.
- Solo se desactivan search providers de archivos (Nautilus / Documents).
- Snapshot en directorio `0700` y archivo `0600`.
- `sudo -n` si no hay TTY. Depends: `procps`; Recommends: `sudo`.
- Help y README: `restore` también pide confirmación.

## 0.2.0 — 2026-12-28

- `disable` pide confirmación; `--yes`, `--dry-run` y `status`.
- Depends: gsettings (`libglib2.0-bin`) y systemd.

## 0.1.0 — 2026-12-24

- Esqueleto de repo: script existente, README, Makefile y debian stub.
- Todavía no publicado en el PPA.
