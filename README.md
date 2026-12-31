# disable-tracker

<small>by [alanjmrt94](https://github.com/alanjmrt94) · Launchpad: [~alanjmrt94](https://launchpad.net/~alanjmrt94) · PPA: [ubuntu-tools](https://launchpad.net/~alanjmrt94/+archive/ubuntu/ubuntu-tools) · umbrella: [ubuntu-tools](https://github.com/alanjmrt94/ubuntu-tools) · <a href="README-es.md">Leer en Español</a></small>

Disable or restore GNOME Tracker / LocalSearch / TinySPARQL indexing.

**Version:** 0.2.3 — published on the Ubuntu PPA. Part of the [ubuntu-tools](https://github.com/alanjmrt94/ubuntu-tools) umbrella.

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

Install from the PPA:

```bash
sudo add-apt-repository ppa:alanjmrt94/ubuntu-tools
sudo apt update
sudo apt install disable-tracker
```

## Donations

If this tool helps you, you can support the work here:

[https://cafecito.app/alanjmrt94](https://cafecito.app/alanjmrt94)

## Changelog

All versions, changes and fixes: **[CHANGELOG.md](CHANGELOG.md)**. Spanish notes: [CHANGELOG-es.md](CHANGELOG-es.md).

## License

[MIT](LICENSE)
