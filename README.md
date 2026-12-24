# YUI

A truly minimal color scheme inspired by the [Field Notes "Rams" Notebook](https://fieldnotesbrand.com/products/rams).

## Documentation

Please check [the documentation in the help text](./doc/yui.txt) with `:h yui.txt`

## Supported Plugins

- `nvim-hlslens`
- `lightline`
- `fugitive`
- `dirvish`
- `vim-sneak`
- `gitsigns`
- `conflict-marker.vim`
- `which-key`
- `leap`

## Other Applications

Besides Vim and Neovim, YUI generates themes for a few other programs. All of them are built from the same source in `src/` and checked into this repository, so you can either copy the files from the folders below or use the Nix flake.

| Application                                           | Files                                                                                                                                                                       | Nix package               |
| ----------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------- |
| Neovim / Vim                                          | `colors/`, `autoload/lightline/`, `doc/`                                                                                                                                    | `neovim` (default)        |
| [lightline](https://github.com/itchyny/lightline.vim) | `autoload/lightline/colorscheme/yui.vim`, `yui_dark.vim`                                                                                                                    | included in `neovim`      |
| [Alacritty](https://alacritty.org/)                   | `alacritty/yui_{light,dark}.toml`, `alacritty/yui_{light,dark}.yml` (legacy YAML config), `alacritty/yui_{light,dark}_msg.sh` (switch theme at runtime via `alacritty msg`) | `alacritty`               |
| [Ghostty](https://ghostty.org/)                       | `ghostty/yui_light`, `ghostty/yui_dark`                                                                                                                                     | `ghostty`                 |
| herdr                                                 | `herdr/yui.toml` (light and dark in one file)                                                                                                                               | `herdr`                   |
| [micro](https://micro-editor.github.io/)             | `micro/yui_light.micro`, `micro/yui_dark.micro`                                                                                                                              | `micro`                   |
| [fish](https://fishshell.com/)                        | `fish/yui.fish` (light), `fish/yui_dark.fish`                                                                                                                               | `fish_light`, `fish_dark` |
| CSS                                                   | `css/yui.css` (uses `light-dark()`), `css/yui_light.css`, `css/yui_dark.css`                                                                                                | —                         |

The Nix packages for Alacritty, Ghostty, herdr and micro contain the respective folder (e.g. `$out/ghostty/yui_dark`), the fish packages are fish plugins that put the colors in `conf.d/`. For example, to build the Ghostty theme:

```sh
nix build github:cideM/yui#ghostty
```

For micro, copy the files to `~/.config/micro/colorschemes/` and run `set colorscheme yui_light` (or `yui_dark`). The theme needs a terminal with true color support; depending on the terminal you may have to set `MICRO_TRUECOLOR=1`.

## Contributing

Please see [CONTRIBUTING.md](./CONTRIBUTING.md)

## Screenshots

![Screenshot #1](screenshots/yui1.png)
![Screenshot #2](screenshots/yui2.png)
![Screenshot #3](screenshots/yui3.png)
![Screenshot #4](screenshots/yui4.png)
![Screenshot #5](screenshots/yui5.png)
![Screenshot #6](screenshots/yui6.png)
