source /opt/homebrew/opt/antidote/share/antidote/antidote.zsh
antidote load

autoload -U promptinit; promptinit
prompt pure

alias ll="ls -lah --color=auto"
alias flushdns="sudo killall -HUP mDNSResponder"
alias ..="cd .."
alias ...="cd ../.."
alias ....="cd ../../.."
alias .....="cd ../../../.."
alias vim="nvim"

# nvm (Homebrew)
export NVM_DIR="$HOME/.nvm"
[ -s "/opt/homebrew/opt/nvm/nvm.sh" ] && \. "/opt/homebrew/opt/nvm/nvm.sh"
