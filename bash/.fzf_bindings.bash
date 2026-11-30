# Raccourcis fzf : Ctrl+R = historique, Ctrl+T = fichier
command -v fzf >/dev/null || return 0
[ -r /usr/share/bash-completion/completions/fzf ] && . /usr/share/bash-completion/completions/fzf

__fzf_history__() {
    local sel
    sel=$(HISTTIMEFORMAT= history | sed 's/^ *[0-9]* *//' | tac | awk '!seen[$0]++' \
        | fzf --height 40% --reverse --query "$READLINE_LINE" --prompt='hist> ') || return
    READLINE_LINE=$sel
    READLINE_POINT=${#sel}
}

__fzf_file__() {
    local sel
    sel=$(find . -path ./node_modules -prune -o -path ./target -prune -o -path ./.git -prune -o -type f -print 2>/dev/null \
        | fzf --height 40% --reverse --prompt='file> ') || return
    READLINE_LINE="${READLINE_LINE:0:READLINE_POINT}${sel}${READLINE_LINE:READLINE_POINT}"
    READLINE_POINT=$((READLINE_POINT + ${#sel}))
}

bind -x '"\C-r": __fzf_history__'
bind -x '"\C-t": __fzf_file__'
