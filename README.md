# .files

Personal configuration and package inventories for three machines.

| Machine | System | Inventory |
| --- | --- | --- |
| Ashers-iMac | Intel macOS | [Homebrew](packages/imac.Brewfile) |
| Virtual Mac Pro | Intel macOS | [Homebrew](packages/virtual-mac.Brewfile) |
| Observatory | Ubuntu VM | [APT](packages/observatory.apt.txt) |

## Layout

- [`.agents/`](.agents/) holds shared agent instructions and the two custom skills found on Observatory.
- [`packages/`](packages/) holds per-machine Homebrew and APT inventories.
- [`profiles/cachyos/`](profiles/cachyos/) keeps the old CachyOS dotfiles as reference material.
- [`profiles/imac/AGENTS.md`](profiles/imac/AGENTS.md) preserves the iMac's previous local agent preferences.

## Use

Compare and back up any existing `~/.agents` directory before using the shared copy. After merging its contents, move the existing path aside. Run this from the repository root:

```sh
if [ -e "$HOME/.agents" ] || [ -L "$HOME/.agents" ]; then
  printf '%s\\n' "$HOME/.agents exists; back it up and move it aside first." >&2
  exit 1
fi
ln -s "$PWD/.agents" "$HOME/.agents"
```

Observatory already has a separate `~/.agents` Git checkout with local changes and custom skills. Back it up and merge those changes before switching it to this copy. The Virtual Mac currently has no `~/.agents` directory. The iMac has local preferences and a Rex-generated skill stub; the preferences are kept under `profiles/imac/`, and the generated stub is omitted.

Install a Homebrew inventory with `brew bundle --file=packages/imac.Brewfile` or `brew bundle --file=packages/virtual-mac.Brewfile`. Install the Observatory APT list with:

```sh
grep -Ev '^[[:space:]]*(#|$)' packages/observatory.apt.txt | xargs -r -o sudo apt-get install
```

These are snapshots, not full machine images. The APT list omits OS baseline packages and does not include repository configuration. Review the lists before installing.

The CachyOS profile is not an active default or an installer. Review its README and each file before using it. Its `codex --yolo` alias enables unrestricted Codex execution.
