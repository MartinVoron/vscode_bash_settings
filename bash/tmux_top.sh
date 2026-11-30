#!/usr/bin/env bash
# Terminal "prompt en haut" : une ligne de saisie fixe en haut (tmux), les résultats dans le panneau du dessous.
#   tmux_top.sh            -> crée (ou rattache) la session "top"
#   tmux_top.sh --input ID -> boucle de saisie, lancée toute seule dans le panneau du haut
set -u

SESSION="${TMUX_TOP_SESSION:-top}"
SELF="$(readlink -f "${BASH_SOURCE[0]}")"

input_loop() {
    local target="$1" line
    # Ctrl-C ne doit pas fermer le panneau de saisie (sinon la session reste sans ligne de saisie)
    trap '' INT
    HISTFILE="$HOME/.tmux_top_history"
    history -r
    while IFS= read -e -r -p '❯ ' line; do
        [[ -z "$line" ]] && line=""
        history -s -- "$line"
        history -a
        tmux send-keys -t "$target" -l -- "$line"
        tmux send-keys -t "$target" Enter
    done
    tmux kill-session -t "$SESSION"
}

if [[ "${1:-}" == "--input" ]]; then
    input_loop "$2"
    exit 0
fi

# Session orpheline (panneau de saisie disparu) : on la supprime pour la recréer proprement
if tmux has-session -t "$SESSION" 2>/dev/null \
    && [[ "$(tmux list-panes -t "$SESSION" | wc -l)" -lt 2 ]]; then
    tmux kill-session -t "$SESSION"
fi

if ! tmux has-session -t "$SESSION" 2>/dev/null; then
    tmux new-session -d -s "$SESSION" -x 200 -y 50
    tmux set-option -t "$SESSION" mouse on
    tmux set-option -t "$SESSION" status off
    # Sans client attaché, tmux crée une fenêtre minuscule : on fixe la taille le temps de découper.
    tmux set-option -t "$SESSION" window-size manual
    tmux resize-window -t "$SESSION" -x 200 -y 50
    bottom="$(tmux display-message -p -t "$SESSION" '#{pane_id}')"
    top="$(tmux split-window -vb -l 1 -P -F '#{pane_id}' -t "$bottom" "$SELF --input $bottom")"
    tmux set-option -t "$SESSION" window-size latest
    # Garde la saisie sur 1 ligne quand la fenêtre est redimensionnée
    tmux set-hook -t "$SESSION" client-attached "resize-pane -t $top -y 1"
    tmux set-hook -t "$SESSION" client-resized "resize-pane -t $top -y 1"
fi

# Pas d'attach dans une session de test détachée
[[ "${TMUX_TOP_NO_ATTACH:-}" == "1" ]] || exec tmux attach -t "$SESSION"
