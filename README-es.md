# disable-tracker

<small>por [alanjmrt94](https://github.com/alanjmrt94) · Launchpad: [~alanjmrt94](https://launchpad.net/~alanjmrt94) · PPA: [ubuntu-tools](https://launchpad.net/~alanjmrt94/+archive/ubuntu/ubuntu-tools) · paraguas: [ubuntu-tools](https://github.com/alanjmrt94/ubuntu-tools) · <a href="README.md">Read in English</a></small>

Desactiva o restaura el indexador Tracker / LocalSearch / TinySPARQL de GNOME.

**Estado:** WIP. El empaquetado está preparado en local. Todavía no está publicado en el PPA. Forma parte del paraguas [ubuntu-tools](https://github.com/alanjmrt94/ubuntu-tools).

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

El empaquetado PPA está preparado. El PPA destino es `ppa:alanjmrt94/ubuntu-tools`. Todavía no subir.

## Donaciones

Si esta herramienta te sirve, podés apoyar el trabajo acá:

[https://cafecito.app/alanjmrt94](https://cafecito.app/alanjmrt94)

## Licencia

[MIT](LICENSE)
