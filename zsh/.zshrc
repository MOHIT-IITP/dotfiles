# Auto-connect to tmux in interactive terminals
if [[ -o interactive ]] && [[ -z "$TMUX" ]] && [[ "$TERM" != "dumb" ]] && command -v tmux >/dev/null 2>&1; then
  exec tmux new-session -A -s default
fi

### ─────────────────────────────────────────────
###  Oh-My-Zsh
### ─────────────────────────────────────────────
export ZSH="$HOME/.oh-my-zsh"
export PATH="/home/mohiitp/.local/share/solana/install/active_release/bin:$PATH"
export PATH="$HOME/.emacs.d/bin:$PATH"
export PATH="$HOME/.local/bin:$PATH"

ZSH_THEME="alanpeabody"
plugins=(git vi-mode zsh-autosuggestions web-search)

source $ZSH/oh-my-zsh.sh

# Autosuggestion color
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#525252'

### ─────────────────────────────────────────────
###  Shell Enhancements
### ─────────────────────────────────────────────
# eval "$(starship init zsh)"
eval "$(zoxide init zsh)"  # replaces cd

# Open buffer line in EDITOR
autoload -Uz edit-command-line
zle -N edit-command-line
bindkey '^x^e' edit-command-line

### ─────────────────────────────────────────────
### History config
### ─────────────────────────────────────────────
HISTFILE=$HOME/.zhistory
SAVEHIST=2000
HISTSIZE=2000

setopt share_history
setopt hist_expire_dups_first
setopt hist_ignore_dups
setopt hist_verify

### ─────────────────────────────────────────────
### FZF + FD + BAT + RIPGREP Integration
### ─────────────────────────────────────────────

# Load fzf if installed
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

# Global defaults
export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_C_COMMAND="fd --type d --hidden --follow --exclude .git"

export FZF_DEFAULT_OPTS="
  --height 40%
  --layout=reverse
  --border
  --preview-window='right:60%'
  --ansi
"

# Function: open files with preview + nvim
ff() {
  local file
  file=$(fzf --preview 'bat --style=numbers --color=always --line-range=:400 {}')
  [ -n "$file" ] && nvim "$file"
}

# Function: fuzzy cd (directory jump)
fcd() {
  local dir
  dir=$(fd -t d . | fzf)
  [ -n "$dir" ] && cd "$dir"
}

# Function: simple file picker
f() {
  fd . | fzf
}

# Function: search inside files using ripgrep
fsearch() {
  rg --files | fzf --preview 'bat --style=numbers --color=always --line-range=:400 {}'
}

#tmux open throught fuzzy finding
# Fuzzy-pick a directory and open it in a tmux session
tmux-fzf() {
  local dir session

  # Pick a directory (customize search roots if you want)
  dir=$(find ~/ -type d -maxdepth 3 2>/dev/null | fzf) || {
    [[ -n $WIDGET ]] && zle reset-prompt
    return
  }

  # Session name = directory name (sanitized)
  session=$(basename "$dir" | tr . _)

  if [ -z "$TMUX" ]; then
    # Outside tmux: attach to existing session or create & attach
    tmux new-session -As "$session" -c "$dir" <"${TTY:-/dev/tty}" >"${TTY:-/dev/tty}" 2>&1
  else
    # Inside tmux: create detached if needed, then switch client
    if ! tmux has-session -t "$session" 2>/dev/null; then
      tmux new-session -ds "$session" -c "$dir"
    fi
    tmux switch-client -t "$session"
  fi

  [[ -n $WIDGET ]] && zle reset-prompt
}

# Fuzzy-find directories (cd) or files (nvim) in the current directory, sorted
fzf-open-file() {
  local selection
  local -a fd_excludes=(
    --exclude .git
    --exclude node_modules
    --exclude dist
    --exclude build
    --exclude .next
    --exclude .nuxt
    --exclude .turbo
    --exclude .cache
    --exclude coverage
    --exclude __pycache__
    --exclude .venv
    --exclude target
  )

  selection=$(
    {
      fd --type d --hidden --follow "${fd_excludes[@]}" | sort
      fd --type f --hidden --follow "${fd_excludes[@]}" | sort
    } | fzf --tiebreak=index --preview '
      if [ -d {} ]; then
        eza --tree --level=2 --icons --color=always {}
      else
        bat --style=numbers --color=always --line-range=:400 {}
      fi
    '
  ) || {
    [[ -n $WIDGET ]] && zle reset-prompt
    return
  }

  if [ -d "$selection" ]; then
    cd -- "$selection"
  elif [ -f "$selection" ]; then
    nvim "$selection" </dev/tty >/dev/tty
  fi

  [[ -n $WIDGET ]] && zle reset-prompt
}

zle -N fzf-open-file
zle -N tmux-fzf
bindkey -v
[ -f /usr/share/fzf/key-bindings.zsh ] && source /usr/share/fzf/key-bindings.zsh
bindkey '^F' tmux-fzf
bindkey -M vicmd '^F' tmux-fzf
bindkey '^E' fzf-open-file
bindkey -M vicmd '^E' fzf-open-file

### ─────────────────────────────────────────────
### Aliases
### ─────────────────────────────────────────────

alias python="/usr/bin/python3"

# navigation + tools
alias vi="nvim"
alias v="vim"
alias wl="walset"
alias ls="eza --icons"
alias ll="eza --long"
alias la="eza --long --all"
alias lt="eza --tree --icons"
alias yy="yazi"
alias ta="tmux a"
alias tnew="tmux new-session -s"
alias td="tmux kill-session -t"
alias delete_default="tmux kill-session -t default"
alias editzsh="nvim ~/.zshrc"
alias sourcezsh="source ~/.zshrc"
alias ins="yay -S --noconfirm --needed" 
alias sea="yay -Ss" 
alias uns="yay -Rns"
alias open="xdg-open"

# Git shortcuts
alias ga="git pull origin main && git add ."
alias gc="git commit -m"
alias gp="git push origin main"
alias lg="lazygit"
alias gpl="git pull origin main"
alias gs="git status"

# Project shortcuts
alias mg="cd /mnt/IronMan/moLib"
alias mc="cd ~/moLib/moCode"

#npm thingi
alias nrd="npm run dev"
alias nrb="npm run build"
alias bro="bun run dev"

# java thingi
alias jc="javac"
alias j="java"


### ─────────────────────────────────────────────
### NVM
### ─────────────────────────────────────────────
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && source "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && source "$NVM_DIR/bash_completion"

export EDITOR="nvim"

### ─────────────────────────────────────────────
### Yazi folder exit support
### ─────────────────────────────────────────────
y() {
    local tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
    yazi "$@" --cwd-file="$tmp"

    if read -r cwd < "$tmp" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
        builtin cd -- "$cwd"
    fi

    rm -f -- "$tmp"
}


# pnpm
export PNPM_HOME="/Users/mohit_iitp/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end

# bun completions
[ -s "/Users/mohit_iitp/.bun/_bun" ] && source "/Users/mohit_iitp/.bun/_bun"
uwufetch
# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"
export PATH="$HOME/.config/emacs/bin:$PATH"
export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/bin:$PATH"

export PATH=$PATH:/home/mohiitp/.spicetify

# Added by Antigravity IDE
export PATH="/Users/mohiitp/.antigravity-ide/antigravity-ide/bin:$PATH"


# Added by Antigravity CLI installer
export PATH="/home/mohiitp/.local/bin:$PATH"

# opencode
export PATH=/home/mohiitp/.opencode/bin:$PATH

# cht.sh helper with readable dark colorscheme (avoids gray comment blocks)
cht() {
  local style="${CHT_STYLE:-monokai}"
  local topic="$1"
  shift
  local query="${*// /+}"
  curl -s "cht.sh/${topic}${query:+/$query}?style=${style}" | less -RFX
}
