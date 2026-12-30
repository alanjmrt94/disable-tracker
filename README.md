# disable-tracker

<small>by [alanjmrt94](https://github.com/alanjmrt94) · Launchpad: [~alanjmrt94](https://launchpad.net/~alanjmrt94) · PPA: [ubuntu-tools](https://launchpad.net/~alanjmrt94/+archive/ubuntu/ubuntu-tools) · umbrella: [ubuntu-tools](https://github.com/alanjmrt94/ubuntu-tools) · <a href="README-es.md">Leer en Español</a></small>

Disable or restore GNOME Tracker / LocalSearch / TinySPARQL indexing.

**Status:** WIP. Packaging is prepared locally. Not published to the Ubuntu PPA yet. Part of the [ubuntu-tools](https://github.com/alanjmrt94/ubuntu-tools) umbrella.

## Usage

```bash
disable-tracker              # disable (asks confirmation)
disable-tracker disable --yes
disable-tracker --dry-run disable
disable-tracker disable --global
disable-tracker status
disable-tracker restore      # asks confirmation
disable-tracker enable       # alias of restore
disable-tracker --version
disable-tracker help
```

UI language: Spanish and English. Default `auto` (system locale). Override with `UI_LANG=es|en|auto`.

Man page: `man disable-tracker`.

## Install (from source)

```bash
sudo make install
```

PPA packaging is prepared. The destination PPA is `ppa:alanjmrt94/ubuntu-tools`. Do not upload yet.

## Donations

If this tool helps you, you can support the work here:

[https://cafecito.app/alanjmrt94](https://cafecito.app/alanjmrt94)

## License

[MIT](LICENSE)
