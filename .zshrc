# ── Fastfetch (ascii art + sysinfo) ──────────────────────
fastfetch

# ── History ──────────────────────────────────────────────
HISTSIZE=10000
SAVEHIST=10000
HISTFILE=~/.zsh_history
setopt appendhistory
setopt histignorealldups
setopt histignorespace

# ── Completion ───────────────────────────────────────────
autoload -U compinit
zstyle ':completion:*' menu select
zmodload zsh/complist
compinit
_comp_options+=(globdots)

# ── Plugins ──────────────────────────────────────────────
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# ── Keybinds ─────────────────────────────────────────────
export KEYTIMEOUT=1                     # snappy Esc response

# Ctrl+Space → accept autosuggestion
bindkey '^ ' autosuggest-accept

# History search
bindkey '^[[A' history-search-backward  # Up
bindkey '^[[B' history-search-forward   # Down
bindkey '^R'   history-incremental-search-backward

# Ctrl+Arrow → skip words (works in both insert and normal mode)
bindkey '^[[1;5C' forward-word          # Ctrl+Right
bindkey '^[[1;5D' backward-word         # Ctrl+Left

# Home / End
bindkey '^[[H'  beginning-of-line
bindkey '^[[F'  end-of-line

# Delete
bindkey '^[[3~' delete-char
bindkey '^W'    backward-kill-word

# Ctrl+A / Ctrl+E still work in insert mode
bindkey '^A' beginning-of-line
bindkey '^E' end-of-line

# Show vim mode in prompt (optional - adds [N] indicator in normal mode)
function zle-keymap-select {
  if [[ ${KEYMAP} == vicmd ]]; then
    echo -ne '\e[1 q'   # block cursor in normal mode
  else
    echo -ne '\e[5 q'   # beam cursor in insert mode
  fi
}
zle -N zle-keymap-select
echo -ne '\e[5 q'       # beam cursor on start

# ── Zoxide (smart cd) ────────────────────────────────────
eval "$(zoxide init zsh)"

# ── FZF ──────────────────────────────────────────────────
source /usr/share/fzf/key-bindings.zsh
source /usr/share/fzf/completion.zsh

# ── Aliases ──────────────────────────────────────────────
alias ls='ls --color=auto'
alias ll='ls -lah --color=auto'
alias la='ls -A --color=auto'
alias grep='grep --color=auto'
alias cp='cp -i'
alias mv='mv -i'
alias rm='rm -i'
alias ..='cd ..'
alias ...='cd ../..'
alias update='sudo pacman -Syu'
alias c='clear'
alias zed='zeditor'

# ── Editor ───────────────────────────────────────────────
export EDITOR=zeditor
export VISUAL=zeditor

# ── Starship prompt ──────────────────────────────────────
export STARSHIP_CONFIG=~/.config/starship.toml
eval "$(starship init zsh)"
unsetopt BEEP
export PATH="$HOME/.local/bin:$PATH"
alias tup='tailscale up'
alias tdown='tailscale down'
alias ts='tailscale status'
alias tsip='tailscale ip'
alias vpnon='nordvpn connect Switzerland'
alias vpnoff='nordvpn disconnect'
alias vpns='nordvpn status'
alias rmthm='find . -iname "*.thm" -delete'
[[ "$TERM_PROGRAM" == "kiro" ]] && . "$(kiro --locate-shell-integration-path zsh)"
