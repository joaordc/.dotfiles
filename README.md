# Dotfiles

A collection of my personal configuration files, managed with [GNU Stow](https://www.gnu.org/software/stow/).

## Overview

This repository centralizes my development environment settings. It utilizes GNU Stow, a symlink farm manager, to organize configuration files into logical packages. This approach allows files to be stored in a single directory while being mapped to their expected locations in the home directory via symbolic links.

### Stack
* Tiling Window Manager: i3wm
* Terminal: Alacritty
* Editor: Neovim with lazy.nvim as a plugin manager
* Shell: Bash with Starship prompt
* Symlink Management: GNU Stow 

## Use

### 1. Prerequisites
Ensure GNU Stow is installed on your system:
- Ubuntu/Debian: sudo apt install stow
- Arch Linux: sudo pacman -S stow
- Fedora: sudo dnf install stow

For the Tmux configuration to work, also ensure the [Tmux Plugin Manager (TPM)](https://github.com/tmux-plugins/tpm) is installed.

You should have some (Nerd Font)[https://www.nerdfonts.com/font-downloads] installed as well. In this config, I'm using the MesloLGM Nerd Font, as configured in [alacritty.toml](/alacritty/.config/alacritty/alacritty.toml)

### 2. Installation
Clone this repository to your home directory:
```bash
git clone https://github.com/joaordc/.dotfiles ~/.dotfiles

cd ~/.dotfiles
```

### 3. Applying Configurations

To deploy a specific configuration package, run the stow command from the dotfiles directory:
```bash
# Apply only Neovim configuration
stow nvim

# Apply Shell and Git configurations
stow shell
stow git
```

Or you can apply all available packages at once:
```
stow */
```

Optionally, start a Neovim session and run `:checkhealth` to ensure all Neovim plugins are working properly.

### 4. Maintenance

If you have forked this repository to create your own version, follow these steps to maintain and update your dots:

**Modifying Configurations:**
Since the files in your home directory are symbolic links, you can edit them directly in their standard locations (e.g., `~/.config/nvim/init.lua`) or inside `~/dotfiles/`. Changes are active immediately.

**Adding New Packages:**
1. Create a new directory inside `~/dotfiles/` (e.g., `mkdir -p ~/dotfiles/tmux/.config/tmux`).
2. Mirror the target structure (e.g., `mv ~/.config/tmux/tmux.conf ~/dotfiles/tmux/.config/tmux/`).
3. Run `stow tmux` from the root of your dotfiles to link it.

**Versioning Your Changes:**
To keep your fork up to date and sync changes across your own machines, remember to push them to your fork repo.
