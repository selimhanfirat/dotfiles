# dotfiles

My personal dotfiles for CachyOS — managed with GNU Stow.

## Setup

```bash
git clone https://github.com/selimhanfirat/dotfiles ~/dotfiles
cd ~/dotfiles
stow .
```

## Contents

- **zsh** — zsh config with autosuggestions, syntax highlighting, fzf, zoxide, and custom keybinds
- **starship** — powerline prompt with Catppuccin Mocha palette
- **kitty** — terminal emulator config with Catppuccin Mocha colors and powerline tabs
- **fastfetch** — system info with custom ascii art logo

## Dependencies

**Arch / CachyOS**
```bash
sudo pacman -S stow zsh kitty starship fastfetch zoxide fzf \
  zsh-autosuggestions zsh-syntax-highlighting
```

**Ubuntu / Debian**
```bash
sudo apt install zsh kitty stow fzf
# starship
curl -sS https://starship.rs/install.sh | sh
# fastfetch — via ppa or build from source
sudo add-apt-repository ppa:zhangsongcui3371/fastfetch
sudo apt update && sudo apt install fastfetch
# zoxide
curl -sSfL https://raw.githubusercontent.com/ajeetdsouza/zoxide/main/install.sh | sh
# zsh plugins
sudo apt install zsh-autosuggestions zsh-syntax-highlighting
```

**Fedora**
```bash
sudo dnf install zsh kitty stow fzf zoxide fastfetch
curl -sS https://starship.rs/install.sh | sh
sudo dnf install zsh-autosuggestions zsh-syntax-highlighting
```

**macOS**
```bash
brew install zsh kitty stow fzf zoxide fastfetch starship \
  zsh-autosuggestions zsh-syntax-highlighting
```

## Notes

- Zsh plugins are sourced from `/usr/share/zsh/plugins/` on Arch. On other distros the path may differ — update the source lines in `.zshrc` accordingly.
- Starship config lives at `~/.config/starship.toml`
- Fastfetch logo is a custom ascii art file at `~/.config/fastfetch/logo.txt`
