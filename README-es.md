# disable-tracker

<small>por [alanjmrt94](https://github.com/alanjmrt94) · Launchpad: [~alanjmrt94](https://launchpad.net/~alanjmrt94) · PPA: [ubuntu-tools](https://launchpad.net/~alanjmrt94/+archive/ubuntu/ubuntu-tools) · paraguas: [ubuntu-tools](https://github.com/alanjmrt94/ubuntu-tools) · <a href="README.md">Read in English</a></small>

Desactiva o restaura el indexador Tracker / LocalSearch / TinySPARQL de GNOME.

**Versión:** 0.2.3 — publicado en el PPA de Ubuntu. Forma parte del paraguas [ubuntu-tools](https://github.com/alanjmrt94/ubuntu-tools).

## Uso

```bash
disable-tracker              # desactiva (pide confirmación)
disable-tracker disable --yes
disable-tracker --dry-run disable
disable-tracker disable --global
disable-tracker status
disable-tracker restore      # pide confirmación
disable-tracker enable       # alias de restore
disable-tracker --version
disable-tracker help
```

Idioma de la UI: español e inglés. Por defecto `auto` (locale del sistema). Forzar con `UI_LANG=es|en|auto`.

Man page: `man disable-tracker`.

## Instalar (desde fuente)

```bash
sudo make install
```

Instalar desde el PPA:

```bash
sudo add-apt-repository ppa:alanjmrt94/ubuntu-tools
sudo apt update
sudo apt install disable-tracker
```

## Donaciones

Si esta herramienta te sirve, podés apoyar el trabajo acá:

[https://cafecito.app/alanjmrt94](https://cafecito.app/alanjmrt94)

## Novedades

Todas las versiones, cambios y correcciones: **[CHANGELOG-es.md](CHANGELOG-es.md)**. Inglés: [CHANGELOG.md](CHANGELOG.md).

## Licencia

[MIT](LICENSE)
