# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="powerlevel10k/powerlevel10k"

plugins=(
    git
    zsh-autosuggestions
    zsh-syntax-highlighting
    zsh-z
    zsh-completions
    docker
    docker-compose
    npm
    node
    rust
)

source $ZSH/oh-my-zsh.sh

# User configuration
#

[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

export EDITOR=nvim
export VISUAL=nvim

# Additional custom aliases and configurations
alias vim='nvim'
alias claer='clear'
alias claer='clear'
alias celar='clear'
alias lclar='clear'
alias lcear='clear'
alias v='nvim'
alias gp='git push -u origin $(git branch --show-current)'
alias gh-create='gh repo create --private --source=. --remote=origin && git push -u --all && gh browse'
alias cat='bat'
alias ls='eza'
alias tg='terragrunt'
alias tf='terraform'
alias 2.='cd ../../'
alias 3.='cd ../../../'
alias 4.='cd ../../../../'
alias 5.='cd ../../../../../'

# Frequent files
alias vz='nvim ~/.zshrc'
alias vn='cd ~/.config/nvim && nvim .'
alias vi='cd ~/flat/infrastructure-as-code && nvim .'
alias sb='cd ~/second-brain && nvim .'
alias k='kubectl'
alias e='echo'
# eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
export PATH="$HOME/.local/scripts:$PATH"
