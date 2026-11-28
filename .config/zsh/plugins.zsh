ZSH_HIGHLIGHT_HIGHLIGHTERS=(main brackets pattern)

# Sistema de completado de zsh (compinit): este equipo NO tiene /etc/zsh/zshrc
# (en Arch es quien normalmente lo llama), y fzf-tab/fzf-** lo requieren.
# Con dump <24h usa la vía rápida (-C).
autoload -Uz compinit
if [[ -n ~/.zcompdump(#qN.mh+24) ]]; then
  compinit
else
  compinit -C
fi

# fzf: Ctrl+R historial, Ctrl+T insertar rutas, Alt+C cd. Fuente antes del resto.
[ -f /usr/share/fzf/key-bindings.zsh ] && source /usr/share/fzf/key-bindings.zsh
[ -f /usr/share/fzf/completion.zsh ] && source /usr/share/fzf/completion.zsh
# fd para listar rutas (respeta .gitignore, mucho más rápido que find)
export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_C_COMMAND='fd --type d --hidden --follow --exclude .git'
export FZF_DEFAULT_OPTS='--height 40% --layout=reverse --border --info=inline'
# vista previa en Ctrl+T / Alt+C con bat (ficheros) y eza/lsd (dirs)
export FZF_CTRL_T_OPTS="--preview 'bat --style=numbers --color=always --line-range :300 {} 2>/dev/null || lsd -la --color=always {} 2>/dev/null'"
export FZF_ALT_C_OPTS="--preview 'lsd -la --color=always {} 2>/dev/null'"

# fzf-tab: TAB difuso. Cargar tras fzf y ANTES de autosuggestions/syntax-highlighting.
[ -f "$ZSH_CONFIG/fzf-tab/fzf-tab.plugin.zsh" ] && source "$ZSH_CONFIG/fzf-tab/fzf-tab.plugin.zsh"
# vista previa al completar cd
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'lsd -la --color=always $realpath 2>/dev/null'

source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh/plugins/zsh-sudo/sudo.plugin.zsh

eval "$(zoxide init --cmd cd zsh)"

# OpenClaw Completion
[ -f "$HOME/.openclaw/completions/openclaw.zsh" ] && source "$HOME/.openclaw/completions/openclaw.zsh"
