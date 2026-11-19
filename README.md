# nvim-config

Personal Neovim config built on [NvChad](https://github.com/NvChad/NvChad) v2.5,
used for Rust, Zig, C/C++, Python and Terraform/OpenTofu.

## Setup

```sh
git clone git@github.com:cloud-admin-maprium/nvim-config.git ~/.config/nvim
nvim
```

lazy.nvim installs the plugins on first launch. Then, inside nvim:

- `:MasonInstallAll` installs LSP servers, formatters and debug adapters
- `:TSInstallAll` installs treesitter parsers

## External dependencies

- `rust-analyzer` from rustup (`rustup component add rust-analyzer`);
  rustaceanvim uses it and Mason does not manage it
- `zig`, `terragrunt` and `tofu` on `PATH`
- `ripgrep` for Telescope

If running nvim inside tmux, add this to `~/.tmux.conf` so `autoread` works:

```tmux
set -g focus-events on
```

## Custom mappings

| Keys | Action |
| --- | --- |
| `<F5>` / `<F10>` / `<F11>` / `<F12>` | Debug: continue / step over / into / out |
| `<leader>db` | Debug: toggle breakpoint |
| `<leader>du` | Debug: toggle UI |
| `<leader>dt` | Debug: terminate |
| `<leader>sp` | Toggle spell check (en_gb) |
| `<leader>n` | Toggle line numbers |
| `<leader>tz` | Zig: test current file (errors to quickfix) |
| `<leader>rz` | Zig: `zig build run` in a terminal split |
