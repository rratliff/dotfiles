autoload -Uz vcs_info

zstyle ':vcs_info:git:*' formats ' (%b)'
zstyle ':vcs_info:*' enable git

precmd_vcs_info() { vcs_info }
precmd_functions+=( precmd_vcs_info )
setopt prompt_subst
PROMPT='%F{green}%n@%m %F{blue}%~%f${vcs_info_msg_0_} %# '

export PATH="/opt/homebrew/opt/python@3.13/bin:/opt/homebrew/opt/python@3.13/libexec/bin:$PATH"
export PATH="$PATH:/opt/homebrew/bin"
export PATH="$PATH:/Users/Robert/Library/Python/3.9/bin"

alias gs='git status'
alias gc='git commit'
alias gpo='git push'
alias gd='git diff'
alias gb='git branch'
alias gg='git grep'

alias dotf='cd ~/dotfiles'

ssh-add --apple-load-keychain -q

export CLICOLOR=1

# Added by LM Studio CLI (lms)
export PATH="$PATH:/Users/Robert/.lmstudio/bin"
# End of LM Studio CLI section

# Add bin to the path
export PATH="$PATH:$HOME/.local/bin:$HOME/bin"
export PATH="$PATH:$HOME/dotfiles/bin"

# Deno is a successor to NodeJS
. "/Users/Robert/.deno/env"

alias javas_avail='/usr/libexec/java_home -V'
