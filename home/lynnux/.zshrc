# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH

export ZSH=~/.oh-my-zsh

ZSH_THEME="pixegami-agnoster"
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )
# CASE_SENSITIVE="true"
# HYPHEN_INSENSITIVE="true"
# DISABLE_AUTO_UPDATE="true"
export UPDATE_ZSH_DAYS=7
# DISABLE_LS_COLORS="true"
# DISABLE_AUTO_TITLE="true"
# ENABLE_CORRECTION="true"
# COMPLETION_WAITING_DOTS="true"
DISABLE_UNTRACKED_FILES_DIRTY="true"
HIST_STAMPS="dd/mm/yyyy"
plugins=(
  git
  zsh-syntax-highlighting
  zsh-autosuggestions
)

source $ZSH/oh-my-zsh.sh

## User configuration
# export MANPATH="/usr/local/man:$MANPATH"
# export LANG=en_US.UTF-8
# export ARCHFLAGS="-arch x86_64"
# export SSH_KEY_PATH="~/.ssh/rsa_id"
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"

## Theming
export QT_QPA_PLATFORMTHEME="qt5ct"
export XDG_DATA_DIRS="/etc/profiles/per-user/$USER/share:/run/current-system/sw/share${XDG_DATA_DIRS:+:$XDG_DATA_DIRS}"
export XCURSOR_THEME="Vimix-cursors"
export XCURSOR_SIZE="24"

# NVM
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

# Created by `pipx` on 2024-06-16 22:39:32
export PATH="$PATH:/home/lynnux/.local/bin"

# pnpm
export PNPM_HOME="/home/lynnux/.local/share/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end

# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
__conda_setup="$('/home/lynnux/miniconda3/bin/conda' 'shell.zsh' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "/home/lynnux/miniconda3/etc/profile.d/conda.sh" ]; then
        . "/home/lynnux/miniconda3/etc/profile.d/conda.sh"
    else
        export PATH="/home/lynnux/miniconda3/bin:$PATH"
    fi
fi
unset __conda_setup
# <<< conda initialize <<<

export GOBIN=$(go env GOPATH)/bin
export PATH=$PATH:$GOBIN

# Dotnet setup
export DOTNET_ROOT=$HOME/.dotnet
export PATH=$DOTNET_ROOT:$DOTNET_ROOT/tools:$PATH

# VSCodium
alias code='codium'

# qlty
alias qlty="steam-run ~/.qlty/bin/qlty"

eval "$(direnv hook zsh)"

export EDITOR=nvim

npm() {
    bash -c "if [[ -f pnpm-lock.yaml ]]; then pnpm $@; else npm $@; fi"
}

exe() {
    /home/lynnux/.config/yazi/scripts/steam.sh "$@"
}
