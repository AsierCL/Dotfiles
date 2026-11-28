HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=50000
# share_history: sincroniza el historial entre terminales abiertas en vivo.
# hist_ignore_space: los comandos que empiecen por espacio no se guardan (útil para secretos).
setopt appendhistory share_history hist_ignore_all_dups hist_ignore_space hist_save_no_dups
