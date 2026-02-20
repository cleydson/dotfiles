# =============================================================================
# OH-MY-ZSH CONFIGURATION
# =============================================================================
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"
plugins=(git)
source $ZSH/oh-my-zsh.sh

# =============================================================================
# HISTORY CONFIGURATION
# =============================================================================
export HISTCONTROL=ignoredups
setopt HIST_IGNORE_DUPS HIST_FIND_NO_DUPS EXTENDED_HISTORY SHARE_HISTORY APPEND_HISTORY HIST_IGNORE_SPACE
HISTSIZE=10000

# =============================================================================
# ALIASES
# =============================================================================
alias ls='eza --all --long --group --group-directories-first --icons --header --time-style long-iso'

# =============================================================================
# PATH SETUP
# =============================================================================
export PATH="$HOME/.local/bin:$HOME/bin:$PATH"

# =============================================================================
# ENVIRONMENT VARIABLES
# =============================================================================
export AWS_DEFAULT_REGION=us-east-2
export GO111MODULE=on
export GOPATH=~/.go
export GOROOT="$(brew --prefix golang)/libexec"
export PATH="$PATH:${GOPATH}/bin:${GOROOT}/bin"

# =============================================================================
# LAZY LOADING
# =============================================================================
# Lazy load NVM
nvm() {
    unset -f nvm
    export NVM_DIR="$HOME/.nvm"
    [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
    [ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"
    nvm "$@"
}

# =============================================================================
# IMMEDIATE LOADING
# =============================================================================
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
command -v direnv >/dev/null && eval "$(direnv hook zsh)"
command -v zoxide >/dev/null && eval "$(zoxide init --cmd cd zsh)"

# =============================================================================
# CONDITIONAL LOADING
# =============================================================================
[ -f /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh ] && source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh
[ -f "/opt/homebrew/opt/spaceship/spaceship.zsh" ] && source /opt/homebrew/opt/spaceship/spaceship.zsh
command -v thefuck >/dev/null && eval $(thefuck --alias)

# =============================================================================
# LOCAL CONFIGURATION (add machine-specific stuff here)
# =============================================================================
[ -f "$HOME/.zshrc.local" ] && source "$HOME/.zshrc.local"
