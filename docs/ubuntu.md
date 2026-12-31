# Ubuntu

`disable-tracker` se ejecuta en la sesión del usuario (gsettings + systemd --user). Por defecto no toca máscaras globales. `--global` enmascara units para **todos** los usuarios y pide `sudo`. Sin TTY usa `sudo -n`; si no puede, omite el paso global.

El snapshot queda en `~/.local/state/disable-tracker/` con directorio `0700`. Solo se apagan los search providers de archivos (Nautilus / Documents), no Calculadora ni Terminal.

`--version` imprime la versión del paquete. La man page se instala en inglés y en español (`man disable-tracker`).

El source de Focal se arma con `debhelper-compat` 12; Jammy y posteriores usan 13. El arreglo local todavía no está subido al PPA.
