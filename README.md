# ~/dotfiles

> macOS terminal setup — **Acid Mint** edition 🍃
> Managed with [chezmoi](https://www.chezmoi.io/).

Black, white and a single neon green-cyan accent (`#00ff9d`). Neovim, tmux,
Ghostty, Starship, Oh My Zsh and a few security-minded tools — all declarative,
all reproducible.

---

## Preview

| What | Config |
|---|---|
| Terminal | [Ghostty](https://ghostty.org/) — theme `acid-mint`, **JetBrains Mono Nerd Font** |
| Prompt | [Starship](https://starship.rs/) — block layout, Acid Mint palette |
| Shell | **Zsh** + [Oh My Zsh](https://ohmyz.sh/) |
| Banner | [fastfetch](https://github.com/fastfetch-cli/fastfetch) — `acid-mint.txt` logo |
| Editor | [Neovim](https://neovim.io/) ≥ 0.12 (`vim.pack`) |
| Multiplexer | tmux, [herdr](https://herdr.dev/), [gwq](https://github.com/d-kuro/gwq) |
| Git | lazygit, tig, delta |

### Palette — Acid Mint

```
background  #000000      foreground  #e6e6e6
accent      #00ff9d      error       #ff4f5a
yellow      #d9c48a      blue        #93a9cc
magenta     #c79ec0      cyan        #6fd8d8
gray        #5c5c5c      brights     #66ffc0 / #f0dca8 / #b3c9e8 / #e0b8d8 / #9ff0f0
```

---

## Contents

- **`dot_zshrc`** — Oh My Zsh + Starship + fzf + syntax highlighting (Acid Mint)
- **`dot_config/nvim`** — Neovim config (plugins via `vim.pack`, LSP, treesitter)
- **`dot_config/ghostty`** — Ghostty config + themes (`acid-mint`, `blackwhite`, …)
- **`dot_config/starship.toml`** — prompt (Acid Mint)
- **`dot_config/fastfetch`** — fastfetch config + `acid-mint.txt` logo
- **`dot_config/tmux`** — tmux bindings / statusline / theme
- **`dot_config/lazygit`, `hdr`, `gwq`, `mise`, `git`** — tool configs
- **`dot_gitconfig.tmpl`** — git config (delta, aliases, **gh credential helper**)
- **`Brewfile`** — Homebrew formulae, casks and Nerd Fonts
- **`run_onchange_*`** — chezmoi hooks: Homebrew bundle, Oh My Zsh + plugins, npm packages

### Oh My Zsh plugins

**Built-in** — `sudo` (double-Esc), `extract`, `colored-man-pages`, `dirhistory`,
`copybuffer`, `copyfile`, `copypath`, `web-search`, `command-not-found`,
`git`, `gitignore`, `history`, `macos`, `brew`, `node`, `npm`, `python`, `docker`

**Third-party** — `zsh-completions`, `zsh-autosuggestions`, `fzf-tab`,
`zsh-history-substring-search`, `zsh-autopair`, `zsh-you-should-use`,
`zsh-bat`, `zsh-syntax-highlighting`

### Aliases

| Alias | Command |
|---|---|
| `ls` / `la` | `ls -p -G` / `ls -A` |
| `ll` / `lla` | `eza -l -g --icons=auto` / `ll -a` |
| `g` | `git` |
| `pn` | `pnpm` |
| `cz` | `chezmoi` |
| `vim` | `nvim` |
| `claude-yolo` | `claude --dangerously-skip-permissions` |
| `cat` | `bat` (via `zsh-bat`, `BAT_THEME=ansi`) |

---

## Install (fresh Mac)

```sh
# 1. Xcode Command Line Tools
xcode-select --install

# 2. Homebrew
NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# 3. chezmoi
brew install chezmoi            # or: curl -sL <chezmoi release> | tar -xz

# 4. Pull this repo and apply
chezmoi init --apply https://github.com/s1m0wn/dotfiles.git
```

`chezmoi init` will prompt for your git **name / email / GitHub user**
(stored in `~/.config/chezmoi/chezmoi.toml`).

The `run_onchange_*` hooks then run automatically:

1. `brew bundle --file=Brewfile` (formulae + casks + fonts)
2. Install **Oh My Zsh** + clone the custom plugins
3. `npm install -g commitizen cz-git`

### Post-install

```sh
# GitHub CLI auth (for git push / gh)
gh auth login

# Karabiner-Elements is intentionally not installed (keyboard remapping).
```

---

## Usage

```sh
cz status              # see what changed
cz diff                # review before applying
cz apply               # apply
cz edit .zshrc         # edit a managed file
cz update              # pull + apply upstream changes
```

## Requirements

- macOS (Apple silicon), Homebrew, Xcode CLT
- Ghostty with a **Nerd Font** (JetBrains Mono NF installed by the Brewfile)
- Neovim ≥ 0.12
- `ripgrep`, `fd`, `fzf` for the Neovim picker
- `tree-sitter-cli` + C compiler for `nvim-treesitter`

## Credits

- Base dotfiles: [craftzdog/dotfiles](https://github.com/craftzdog/dotfiles)
- Terminal ricing: [Terminal Ricing 2](https://github.com/DefinatelyNotALizard/Stuff_for_viewers)
- Palette inspiration: [Erni0k/dotFiles](https://github.com/Erni0k/dotFiles) (Tsukuyomi)
- Original "Carbon & Sage" variant: previous revision of this repo

## License

MIT
