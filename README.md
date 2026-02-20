# dotfiles

macOS development environment. One command to set up a fresh Mac.

## Quick Start

```bash
git clone https://github.com/cleydson/dotfiles.git ~/dotfiles
cd ~/dotfiles
./setup.sh
```

## What's Included

| File/Dir | Description |
|---|---|
| `setup.sh` | Bootstrap script — installs everything from scratch |
| `macos-defaults.sh` | macOS system preferences (Dock, trackpad, Finder, keyboard, etc.) |
| `Brewfile` | Homebrew packages, casks, Mac App Store apps, and VS Code extensions |
| `zshrc` | Zsh config with oh-my-zsh, lazy-loaded NVM, fzf, zoxide, direnv |
| `gitconfig` | Git config with useful aliases and defaults |
| `tmux.conf` | Tmux config with catppuccin theme and vim-style navigation |
| `ghostty/` | Ghostty terminal config with Rose Pine theme and tmux keybindings |
| `zed/` | Zed editor settings |

## Highlights

- **Dock**: right side, tiny icons with magnification, auto-hide
- **Trackpad**: tap to click, three-finger drag, 2.5x speed
- **Keyboard**: fast key repeat, press-and-hold disabled
- **Finder**: show hidden files, path bar, status bar, list view
- **Terminal**: Ghostty + tmux with Cmd keybindings mapped to tmux
- **Theme**: Rose Pine (dark/light) in Ghostty, Catppuccin in tmux

## Post-Setup Steps

After running `setup.sh`, there are a few things that can't be automated:

1. **Set your git identity:**
   ```bash
   git config --global user.name "Your Name"
   git config --global user.email "you@example.com"
   ```

2. **Generate a new SSH key:**
   ```bash
   ssh-keygen -t ed25519
   ```
   Then add it to GitHub: https://github.com/settings/keys

3. **Set up signed commits:**
   ```bash
   # Generate a GPG key
   gpg --full-generate-key

   # Get your key ID
   gpg --list-secret-keys --keyid-format=long

   # Configure git to sign commits (replace KEY_ID with yours)
   git config --global user.signingkey KEY_ID
   git config --global commit.gpgsign true

   # Export your public key and add it to GitHub
   gpg --armor --export KEY_ID
   ```
   Paste the output at: https://github.com/settings/gpg/new

4. **Sign into the Mac App Store** (needed for `mas` installs like Amphetamine, Hidden Bar, etc.)

5. **Install LazyVim:**
   ```bash
   git clone https://github.com/LazyVim/starter ~/.config/nvim
   rm -rf ~/.config/nvim/.git
   nvim
   ```

6. **Install tmux plugins:** open tmux, then press `prefix + I`

7. **Raycast:** if not using the paid version, export settings from your old machine (Raycast → Settings → Advanced → Export) and import on the new one

8. **Restart or log out** for keyboard and trackpad changes to fully take effect

## Customization

Machine-specific config goes in `~/.zshrc.local` (sourced automatically, not tracked by this repo). Use it for things like work aliases, extra PATH entries, or tool integrations specific to your machine.
