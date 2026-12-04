#!/bin/zsh

# Install colordiff (and homebrew)
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
eval "$(/opt/homebrew/bin/brew shellenv)"
brew install colordiff

# Install nvm
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.7/install.sh | PROFILE=/dev/null bash

# Install custom .zprofile
#if [[ -e ~/.zprofile && ! -e ~/.zprofile.pre-pwfisher-dotfiles ]]; then
#  mv ~/.zprofile ~/.zprofile.pre-pwfisher-dotfiles
#fi
#ln -sf "$PWD/.zprofile" ~/.zprofile

# Install oh-my-zsh
if [[ ! -e ~/.oh-my-zsh ]]; then
  sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
fi

# Install zsh-command-time
if [[ ! -e ~/.oh-my-zsh/custom/plugins/command-time ]]; then
  git clone https://github.com/popstas/zsh-command-time.git ~/.oh-my-zsh/custom/plugins/command-time
fi
if [[ $(grep -c command-time ~/.zshrc) = 0 ]]; then
  sed -Ei '.pre-pwfisher-dotfiles' 's/^plugins=\((.*)\)/plugins=\(\1 command-time\)/' ~/.zshrc
fi

# Install zsh-nvm (lazy nvm init + .nvmrc autoload)
if [[ ! -e ~/.oh-my-zsh/custom/plugins/zsh-nvm ]]; then
  git clone https://github.com/lukechilds/zsh-nvm.git ~/.oh-my-zsh/custom/plugins/zsh-nvm
fi
if [[ $(grep -c zsh-nvm ~/.zshrc) = 0 ]]; then
  # Add the plugin and set NVM_LAZY_LOAD/NVM_AUTOLOAD before oh-my-zsh sources it.
  sed -Ei '.pre-pwfisher-dotfiles' 's/^plugins=\((.*)\)/plugins=\(\1 zsh-nvm\)\
export NVM_LAZY_LOAD=true\
export NVM_AUTOLOAD=true/' ~/.zshrc
fi

# Add zsh customizations
for x (aliases node path terminal-titles yarn)
  ln -sf "$PWD/pwfisher-$x.zsh" ~/.oh-my-zsh/custom/

# Install global Claude config
mkdir -p ~/.claude
ln -sf "$PWD/.claude/CLAUDE.md" ~/.claude/CLAUDE.md
ln -sf "$PWD/.claude/settings.json" ~/.claude/settings.json

# Symlink Claude's global memory dir so new files Claude writes land in the repo.
# If a real directory already exists (e.g. Claude Code ran before this script),
# back it up so we don't clobber memories written on this machine.
if [[ -L ~/.claude/memory ]] || [[ ! -e ~/.claude/memory ]]; then
  ln -sfn "$PWD/.claude/memory" ~/.claude/memory
elif [[ -d ~/.claude/memory ]]; then
  backup=~/.claude/memory.bak.$(date +%Y%m%d-%H%M%S)
  echo "Existing ~/.claude/memory found; backing up to $backup"
  mv ~/.claude/memory "$backup"
  ln -sfn "$PWD/.claude/memory" ~/.claude/memory
  echo "  → review $backup and merge anything worth keeping into $PWD/.claude/memory/"
else
  echo "ERROR: ~/.claude/memory exists but is neither a symlink nor a directory; aborting"
  exit 1
fi

# Success
echo "pwfisher dotfiles installed"
