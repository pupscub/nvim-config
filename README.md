# nvim-config

My Neovim configuration, extracted from `~/.config/nvim` and kept in a standalone git repo so it can be pushed to GitHub and reused across machines.

## What's here

- `init.lua`: entrypoint
- `lua/config`: core options, keymaps, autocmds, Lazy bootstrap
- `lua/plugins`: plugin overrides and custom plugin config
- `lazy-lock.json`: pinned plugin versions

## Install on a machine

Clone this repo anywhere, then run:

```bash
./install.sh
```

The script:

1. Backs up any existing `~/.config/nvim`
2. Symlinks this repo to `~/.config/nvim`
3. Leaves the repo itself as the source of truth

On first launch, Neovim/LazyVim will install missing plugins automatically.

## Notes

- This config is based on LazyVim.
- Some custom keybindings in `lua/config/keymaps.lua` assume terminal support for macOS-style `Cmd` bindings and Ghostty-style movement sequences. For identical behavior on another machine, use Ghostty or mirror the same terminal key behavior.
