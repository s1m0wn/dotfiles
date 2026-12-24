# dotfiles

macOS terminal setup — **Acid Mint** 🍃
Black, white and a single neon green-cyan accent (`#00ff9d`).

Managed with [chezmoi](https://www.chezmoi.io/).

## Included

| | |
|---|---|
| **Terminal** | [Ghostty](https://ghostty.org/) — theme `acid-mint`, JetBrains Mono Nerd Font |
| **Shell** | Zsh + [Oh My Zsh](https://ohmyz.sh/) |
| **Prompt** | [Starship](https://starship.rs/) |
| **Banner** | [fastfetch](https://github.com/fastfetch-cli/fastfetch) |
| **Editor** | [Neovim](https://neovim.io/) (plugins via `vim.pack`) |
| **Multiplexer** | tmux |
| **Git** | delta, lazygit, tig, aliases |

## Palette

```
background  #000000      foreground  #e6e6e6
accent      #00ff9d      error       #ff4f5a
yellow      #d9c48a      blue        #93a9cc
magenta     #c79ec0      cyan        #6fd8d8
```

## Install

```sh
# 1. Xcode Command Line Tools
xcode-select --install

# 2. Homebrew
NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# 3. chezmoi
brew install chezmoi

# 4. Apply this repo
chezmoi init --apply https://github.com/s1m0wn/dotfiles.git
```

`chezmoi init` asks for your git name, email and GitHub username.

Then the `run_onchange` hooks run automatically:
1. `brew bundle --file=Brewfile` — installs the tools, Ghostty and the Nerd Font
2. Installs Oh My Zsh and clones its plugins

Finally:

```sh
gh auth login   # optional, for git push / gh
```

## Usage

```sh
cz status      # see what changed
cz diff        # review
cz apply       # apply
cz edit .zshrc # edit a managed file
cz update      # pull and apply upstream changes
```

## Credits

- Base dotfiles: [craftzdog/dotfiles](https://github.com/craftzdog/dotfiles)
- Terminal ricing: [Terminal Ricing 2](https://github.com/DefinatelyNotALizard/Stuff_for_viewers)
- Palette: [Erni0k/dotFiles](https://github.com/Erni0k/dotFiles)

## License

MIT
