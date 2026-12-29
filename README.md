# dotfiles

macOS (Apple Silicon) setup. Keep the repo at `~/dotfiles`.

## Installation

```bash
# Homebrew (if not installed)
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
eval "$(/opt/homebrew/bin/brew shellenv zsh)"

# Taps
brew tap FelixKratz/formulae
brew tap nikitabobko/tap
brew trust FelixKratz/formulae
brew trust nikitabobko/tap

# Apps
brew install --cask nikitabobko/tap/aerospace
brew install --cask ghostty zed
# Ghostty and Zed are skipped if the apps are already in /Applications

# CLI Tools
brew install stow zoxide neovim borders sketchybar \
  zsh-syntax-highlighting zsh-autosuggestions starship \
  yazi tmux eza kanata television sesh btop opencode fish herdr

# Search / Preview Tools
brew install fzf ripgrep fd bat exiftool ffmpeg mediainfo chafa \
  marksman rlwrap git-delta

# Fonts
brew install --cask font-blex-mono-nerd-font

# Tmux Plugin Manager
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm

# Task Manager
brew install taskwarrior-tui

# posting
curl -LsSf https://astral.sh/uv/install.sh | sh
uv tool install --python 3.13 posting

# New tools
brew install atuin direnv mise glow lazygit bottom dust procs \
  bandwhich docker colima httpie tokei hyperfine
brew install --cask hammerspoon
# karabiner-elements needs sudo for its pkg installer:
# sudo brew install --cask karabiner-elements
```

Notes:
- `delta` is the alias of the `git-delta` formula.
- `sf-symbols` installs a package to `/Library`, so it asks for your admin password.
- `aerospace@0.12.0` is not used. It conflicts with the latest AeroSpace.
- Ghostty, Zed and ZenNotes are installed as apps in `/Applications`. Ghostty and Zed come from Homebrew casks. ZenNotes is not in Homebrew, so install it by hand if needed.
- PureRef, basalt and sigit are not in Homebrew. Install them by hand if you use them.
- `bottom` (btm) is a lighter alternative to btop. Both are kept; use whichever you prefer.
- `karabiner-elements` requires sudo for its package installer. Run with `sudo brew install --cask karabiner-elements`.

## Link the configs

```bash
cd ~/dotfiles
stow -d ~/dotfiles -t ~ config zsh
```

If `~/.config/<app>` already exists with real files, stow aborts. Stow the apps one by one instead:

```bash
for app in ~/dotfiles/config/.config/*/; do
  app=$(basename "$app")
  ln -sfn "$HOME/dotfiles/config/.config/$app" "$HOME/.config/$app"
done
```

## Finish setup

```bash
# Zsh and tmux
source ~/.zshrc
~/.tmux/plugins/tpm/bin/install_plugins

# Neovim plugins
nvim --headless "+Lazy! sync" +qa

# Sketchybar at login
brew services start sketchybar

# AeroSpace at login (start-at-login = true in aerospace.toml)
open -a AeroSpace

# Kanata at login (needs sudo)
sudo brew services start kanata

# Atuin daemon (optional)
brew services start atuin

# Colima (Docker runtime)
colima start
```

Borders starts with AeroSpace from the `after-startup-command` line in `aerospace.toml`.
Sketchybar builds its helper on start with `make`, so it needs the Xcode command line tools.

## Used Tools

Tools that are not in this config anymore:

- WezTerm
- neofetch
- DankMono Nerd Font (paid font; Zed uses BlexMono Nerd Font now)
- karabiner-elements (not installed; kanata is used for keyboard remapping instead)
