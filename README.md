# dotfiles

My config files for macOS (and Arch Linux).

## Contents

| Path | Tool | Linked to |
| --- | --- | --- |
| `nvim/` | Neovim (plugins via built-in `vim.pack`, gruvbox) | `~/.config/nvim` |
| `ghostty/` | Ghostty terminal | `~/.config/ghostty` |
| `btop/` | btop resource monitor | `~/.config/btop` |
| `fastfetch/` | fastfetch system info + logos | `~/.config/fastfetch` |
| `.zshrc` | zsh + oh-my-zsh | `~/.zshrc` |
| `.p10k.zsh` | Powerlevel10k prompt | `~/.p10k.zsh` |
| `.gitconfig` | git | `~/.gitconfig` |
| `Brewfile` | Homebrew packages and apps | — |
| `fonts/` | RobotoMono Nerd Font | install manually |

## Setup

Clone into `~/dotfiles` (the Makefile assumes this path):

```sh
git clone https://github.com/irudite/dotfiles ~/dotfiles
cd ~/dotfiles
```

macOS:

```sh
make all_mac     # brew bundle + symlinks
```

Arch Linux:

```sh
make all_linux   # zsh, pacman/yay packages + symlinks
```

To only (re)create symlinks:

```sh
make link
```

`make link` deletes the existing configs at the target paths before linking, including Ghostty's
`~/Library/Application Support/com.mitchellh.ghostty/config.ghostty` on macOS (it would otherwise
override `~/.config/ghostty`). Back up anything you want to keep first.

## Notes

- `.zshrc` needs oh-my-zsh, with Powerlevel10k cloned into its custom themes:
  `git clone --depth=1 https://github.com/romkatv/powerlevel10k.git ~/.oh-my-zsh/custom/themes/powerlevel10k`
- Fonts in `fonts/` are not installed by the Makefile; on macOS open them with Font Book.
