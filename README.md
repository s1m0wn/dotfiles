# dotfiles

Personal Linux config files.

## Contents

- `.zshrc` — Zsh config (Starship prompt, aliases for eza/bat, zoxide, fzf, HTB helpers)
- `.config/ghostty/config` — Ghostty terminal (JetBrainsMono Nerd Font, "Carbon & Sage" palette)
- `.config/starship/starship.toml` — Starship prompt (matching "Carbon & Sage" palette)
- `.config/fastfetch/config.jsonc` — Fastfetch (trigger with `ff`)

## Install

```bash
cp .zshrc ~/.zshrc
mkdir -p ~/.config/ghostty ~/.config/starship ~/.config/fastfetch
cp .config/ghostty/config ~/.config/ghostty/config
cp .config/starship/starship.toml ~/.config/starship/starship.toml
cp .config/fastfetch/config.jsonc ~/.config/fastfetch/config.jsonc
```

## Dependencies

- Ghostty
- Zsh, zsh-syntax-highlighting, zsh-autosuggestions
- Starship
- Go (`~/go/bin` added to `PATH`)
- eza, bat (installed as `batcat`), zoxide, fzf, fastfetch, btop
- xclip (for `extractPorts`)
- JetBrainsMono Nerd Font (or any Nerd Font)
