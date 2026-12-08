if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

ZSH_AUTOSUGGEST_STRATEGY=(history completion)
ZSH_AUTOSUGGEST_HISTORY_IGNORE='dl *'

export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="powerlevel10k/powerlevel10k"

plugins=(git zsh-autosuggestions zsh-syntax-highlighting sudo)

source $ZSH/oh-my-zsh.sh
eval "$(fzf --zsh)"

[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

alias lg='lazygit'
alias ffs='sudo'

alias dl='yt-dlp -P "~/Downloads/Videos" --cookies-from-browser "brave+gnomekeyring:~/.config/BraveSoftware/Brave-Origin/Default"'
alias dl-batch='yt-dlp -P "~/Downloads/Videos" --cookies-from-browser "brave+gnomekeyring:~/.config/BraveSoftware/Brave-Origin/Default" --batch-file'

alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'

alias personal-claude="CLAUDE_CONFIG_DIR=$HOME/.claude-personal command claude"
alias work-claude="CLAUDE_CONFIG_DIR=$HOME/.claude-work command claude"

alias java17='export JAVA_HOME=/usr/lib/jvm/java-17-openjdk; export PATH=$JAVA_HOME/bin:$PATH'
alias java26='export JAVA_HOME=$HOME/.jdks/openjdk-26; export PATH=$JAVA_HOME/bin:$PATH'

alias ls='eza --icons=auto'
alias ll='eza -la --icons=auto --git'
alias la='eza -la --icons=auto'

v() { if [ "$#" -eq 0 ]; then command nvim . ; else command nvim "$@"; fi; }
sv() { if [ "$#" -eq 0 ]; then sudo nvim . ; else sudo nvim "$@"; fi; }

[[ ! -f ~/.rtk-gain.zsh ]] || source ~/.rtk-gain.zsh

autoload -Uz compinit && compinit
zstyle ':completion:*' menu select

HISTFILE="$HOME/.zsh_history"
HISTSIZE=32768
SAVEHIST=32768

# Dart pub global tools (fvm)
export PATH="$PATH:$HOME/.pub-cache/bin"

# Machine-specific env — untracked, like ~/.ssh/config.local
[ -f ~/.zshrc.local ] && source ~/.zshrc.local

## [Completion]
## Completion scripts setup. Remove the following line to uninstall
[[ -f /home/glodanif/.dart-cli-completion/zsh-config.zsh ]] && . /home/glodanif/.dart-cli-completion/zsh-config.zsh || true
## [/Completion]
