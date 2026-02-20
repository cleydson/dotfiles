#!/bin/bash
# Bootstrap a fresh macOS machine with this dotfiles setup.
# Usage: curl -fsSL <raw-github-url>/setup.sh | bash
#   or:  cd ~/dotfiles && ./setup.sh

set -e

DOTFILES_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "Setting up macOS..."

# ─── Homebrew ────────────────────────────────────────────────────────────────
if ! command -v brew &>/dev/null; then
  echo "Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

# ─── Brew packages ───────────────────────────────────────────────────────────
echo "Installing packages from Brewfile..."
brew bundle --file="$DOTFILES_DIR/Brewfile" --no-lock

# ─── Oh My Zsh ───────────────────────────────────────────────────────────────
if [ ! -d "$HOME/.oh-my-zsh" ]; then
  echo "Installing Oh My Zsh..."
  sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
fi

# ─── Dotfiles ────────────────────────────────────────────────────────────────
echo "Linking dotfiles..."

link_file() {
  local src="$1" dst="$2"
  if [ -f "$dst" ] || [ -L "$dst" ]; then
    mv "$dst" "${dst}.backup.$(date +%s)"
  fi
  ln -sf "$src" "$dst"
  echo "  $dst → $src"
}

link_file "$DOTFILES_DIR/zshrc"      "$HOME/.zshrc"
link_file "$DOTFILES_DIR/gitconfig"  "$HOME/.gitconfig"
link_file "$DOTFILES_DIR/tmux.conf"  "$HOME/.tmux.conf"

# Neovim (fresh LazyVim)
if [ ! -d "$HOME/.config/nvim" ]; then
  echo "Installing LazyVim..."
  git clone https://github.com/LazyVim/starter "$HOME/.config/nvim"
  rm -rf "$HOME/.config/nvim/.git"
fi

# Ghostty
mkdir -p "$HOME/Library/Application Support/com.mitchellh.ghostty"
link_file "$DOTFILES_DIR/ghostty/config" "$HOME/Library/Application Support/com.mitchellh.ghostty/config"

# Zed
mkdir -p "$HOME/.config/zed"
link_file "$DOTFILES_DIR/zed/settings.json" "$HOME/.config/zed/settings.json"

# gh CLI
gh alias set co 'pr checkout' 2>/dev/null || true

# ─── Tmux Plugin Manager ────────────────────────────────────────────────────
if [ ! -d "$HOME/.tmux/plugins/tpm" ]; then
  echo "Installing tmux plugin manager..."
  git clone https://github.com/tmux-plugins/tpm "$HOME/.tmux/plugins/tpm"
fi

# ─── macOS Defaults ──────────────────────────────────────────────────────────
echo "Applying macOS preferences..."
bash "$DOTFILES_DIR/macos-defaults.sh"

# ─── Git identity ────────────────────────────────────────────────────────────
echo ""
echo "Setup complete!"
echo ""
echo "Remaining manual steps:"
echo "  1. Set your git identity:"
echo "     git config --global user.name \"Your Name\""
echo "     git config --global user.email \"you@example.com\""
echo "  2. Generate SSH key:  ssh-keygen -t ed25519"
echo "  3. Install tmux plugins: open tmux, press prefix + I"
echo "  4. Restart your shell:  exec zsh"
