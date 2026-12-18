# Path to your oh-my-zsh configuration.
ZSH=$HOME/.oh-my-zsh
# Set name of the theme to load.
# Look in ~/.oh-my-zsh/themes/
# Optionally, if you set this to "random", it'll load a random theme each
# time that oh-my-zsh is loaded.
ZSH_THEME="helium" #"tjkirch"

# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"

# Set to this to use case-sensitive completion
# CASE_SENSITIVE="true"

# Comment this out to disable weekly auto-update checks
DISABLE_AUTO_UPDATE="true"

# Uncomment following line if you want to disable colors in ls
# DISABLE_LS_COLORS="true"

# Uncomment following line if you want to disable autosetting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment following line if you want red dots to be displayed while waiting for completion
# COMPLETION_WAITING_DOTS="true"

# Which plugins would you like to load? (plugins can be found in ~/.oh-my-zsh/plugins/*)
# Custom plugins may be added to ~/.oh-my-zsh/custom/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)

source $ZSH/oh-my-zsh.sh

if [[ `uname` == 'Linux' ]]; then
  eval `dircolors ~/.dircolors`
fi

unsetopt correct_all

export TERM="xterm-256color"

# Added by LM Studio CLI (lms)
export PATH="$PATH:/Users/rohit/.cache/lm-studio/bin"
export PATH="/opt/homebrew/opt/node@22/bin:$PATH"

# Added by Antigravity
export PATH="/Users/rohit/.antigravity/antigravity/bin:$PATH"

# pnpm
export PNPM_HOME="/Users/rohit/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end

# bun completions
[ -s "/Users/rohit/.bun/_bun" ] && source "/Users/rohit/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

source ~/.aliasrc

#alias dsnap=/Applications/DeltaSnap.app/Contents/MacOS/dsnap
#alias vz=/Applications/MacVisor.app/Contents/Helpers/vz

alias claude-mem='/Users/rohit/.bun/bin/bun "/Users/rohit/.claude/plugins/marketplaces/thedotmack/plugin/scripts/worker-service.cjs"'

# Added by Antigravity CLI installer
export PATH="/Users/rohit/.local/bin:$PATH"

eval "$(macvisor completion bash)"
