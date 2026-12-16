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
for x (aliases node path terminal-titles)
  ln -sf "$PWD/pwfisher-$x.zsh" ~/.oh-my-zsh/custom/

# Install global Claude config
mkdir -p ~/.claude
ln -sf "$PWD/.claude/CLAUDE.md" ~/.claude/CLAUDE.md
ln -sf "$PWD/.claude/settings.json" ~/.claude/settings.json

# Link this repo's memory and rules as ~/.claude/{memory,rules}/public.
# Both stay real directories so an org's private dotfiles can link theirs beside public.
# Claude Code loads ~/.claude/rules in every project.
for d in memory rules; do
  [[ -L ~/.claude/$d ]] && rm ~/.claude/$d  # older install linked the whole dir
  mkdir -p ~/.claude/$d
  ln -sfn "$PWD/.claude/$d" ~/.claude/$d/public
done
rm -f ~/.claude/rules/general  # older name for public

# Link each of this repo's skills into ~/.claude/skills. Claude Code finds skills
# only one level down, and the Claude app keeps its own folders there too.
[[ -L ~/.claude/skills ]] && rm ~/.claude/skills  # an install that linked the whole dir
mkdir -p ~/.claude/skills
for s in "$PWD"/.claude/skills/*/; do
  ln -sfn "${s%/}" ~/.claude/skills/"$(basename "$s")"
done

# Success
echo "pwfisher dotfiles installed"
