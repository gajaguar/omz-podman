# omz-podman

Oh My Zsh plugin: systematic podman aliases and completion, with an alias checker

## About

Oh My Zsh ships a `podman` plugin whose aliases were copied from its docker
plugin: short, irregular, and some of them shadow system binaries (`pr` hides
`/usr/bin/pr`). This plugin replaces it with one naming rule and a checker
that keeps the aliases honest as podman changes.

It is a rewrite of the bundled plugin (MIT) and is meant to be dropped into
`$ZSH_CUSTOM/plugins/podman`, where Oh My Zsh prefers it over its own copy.

## Key features

- **One naming rule** — `p` + first letter of the group + full subcommand;
  a `!` suffix means `--force` and an `a` suffix means `--all`.
- **No shadowed binaries** — `pr` is `prun`, `pmset` is `pmachineset`.
- **Checked aliases** — `make alias-check` fails on an alias that shadows a
  binary or uses a podman subcommand or flag that does not exist.
- **Completion** — generated from `podman completion zsh` in the background
  and cached in `$ZSH_CACHE_DIR/completions`.

## Requirements

- [Oh My Zsh](https://ohmyz.sh)
- [podman](https://podman.io); the plugin does nothing when it is absent

## Usage

```bash
git clone https://github.com/gajaguar/omz-podman \
  "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/podman"
```

Add `podman` to the plugins array in `~/.zshrc`:

```zsh
plugins=(... podman)
```

## Aliases

| Group     | Letter | Examples                                                                                 |
| --------- | ------ | ---------------------------------------------------------------------------------------- |
| top-level |        | `pps` `ppsa` `ppsf` `ppsq` `pbuild` `ppull` `ppush` `plogs` `pexec` `prun` `prit` `pxit` |
| container | `c`    | `pcls` `pclsa` `pcrm!` `pcprune!` `pcstopa` `pcrma`                                      |
| image     | `i`    | `pils` `pirm!` `piprune!` `piprunea`                                                     |
| volume    | `v`    | `pvls` `pvprune` `pvprune!`                                                              |
| network   | `n`    | `pnls` `pnconnect` `pnrm!`                                                               |
| system    | `s`    | `psdf` `psprune!`                                                                        |
| machine   | `m`    | `pmls` `pminit` `pmstart` `pmrm!`                                                        |
| kube      | `k`    | `pkplay` `pkdown`                                                                        |
| pod       | `pod`  | `ppodls` `ppodrm!`                                                                       |
| compose   | `co`   | `pcoup` `pcoupd` `pcodown` `pcorun`                                                      |

The full list is in [`podman.plugin.zsh`](podman.plugin.zsh).

## Platform notes

- `pr` is `/usr/bin/pr`, so top-level run is `prun`.
- `pmset` is a macOS binary, so `podman machine set` is `pmachineset`.
- Compose and container share the letter `c`, so compose is `pco*`.
- Pod and top-level share `pp*`, so pod is `ppod*`.
- `pvcreate` is an LVM binary on Linux, so `podman volume create` is `pvolumecreate`.
- `podman system reset` is absent from the macOS remote client: no alias.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md).

## License

See [LICENSE](LICENSE).
