# dotfiles

Environment configuration

# Usage

Run the install script.

```zsh
./install.sh
```

In Terminal preferences > Tab, uncheck all title options.

# Features

- Terminal title
- lazy nvm init and autoload
- node space fix
- oh-my-zsh
- zsh-command-time

## Terminal title

Shows `directory` when idle, and `directory · command` when running.

```zsh
stt_tab "${PWD##*/} · .zprofile"
function precmd () { stt_tab "${PWD##*/}" }
function preexec() { stt_tab "${PWD##*/} · $1" }
```

## oh-my-zsh

[default .zshrc](https://github.com/ohmyzsh/ohmyzsh/blob/master/templates/zshrc.zsh-template)

## Claude Code

`install.sh` links `~/.claude/CLAUDE.md`, `~/.claude/settings.json`, `~/.claude/memory/public/` and `~/.claude/rules/public/` into this repo, and each of its skills into `~/.claude/skills/`. This repo is public: org-specific memory and rules live in that org's private dotfiles, linked beside `public/`.

On Windows, run `./install-claude.ps1` instead. It creates junctions for `~/.claude/memory/public`, `~/.claude/rules/public` and each skill in `~/.claude/skills`, and links `~/.claude/CLAUDE.md` and `~/.claude/settings.json` with symlinks. When symlinks need admin, `CLAUDE.md` becomes an `@import` stub and `settings.json` a hard link.

## PowerShell

On Windows, run `./install-powershell.ps1`. It installs the posh-git and git-aliases modules (oh-my-zsh git plugin aliases such as `gst` and `gds`), and writes `$PROFILE` as a one-line stub that dot-sources `pwfisher-profile.ps1`.
