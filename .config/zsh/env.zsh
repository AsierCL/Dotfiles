# cargo (rust): PATH + entorno. Antes estaba en .zshenv; .zshenv debe ser mínimo.
[ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"

# PATH entries (kept first occurrence, rest appended only if missing)…
for p in "$HOME/.local/bin" "$HOME/.npm-global/bin" "$HOME/go/bin" "/usr/sbin" "$HOME/Android/Sdk/platform-tools"; do
  case ":$PATH:" in
    *":$p:"*) ;;
    *) export PATH="$p:$PATH" ;;
  esac
done
unset p
# …and finally drop any duplicates others (/etc/zsh/*, plugins) introduced.
# typeset -U keeps the FIRST occurrence of each entry, order preserved.
typeset -U PATH path

# direnv: entornos por proyecto via .envrc (inerte hasta instalar direnv).
command -v direnv > /dev/null 2>&1 && eval "$(direnv hook zsh)"
