# Alias et petites fonctions (chargé par ~/.bashrc)
# some more ls aliases
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'
alias cl='clear'

# Docker (si utilisé)
alias d='docker'
alias dc='docker-compose'
alias dps='docker ps'

# npm (si utilisé)
alias ni='npm install'
alias nrun='npm run'

# GCP
alias gcl="gcloud config list"
alias gauth="gcloud auth login"
# alias gcp-proj= gcloud config set project
# Lister les instances actives pour économiser des coûts
alias gcp-instances="gcloud compute instances list"

# Alias pour les commandes Git
alias gs='git status'
alias gph='git push'
alias gcpu='git push --set-upstream origin "$(git branch --show-current)"'
alias gpl='git pull'
alias gf='git fetch'
alias gfp='git fetch && git pull'
alias gc='git z commit'
alias gbr='git branch'
alias gck='git checkout'
alias gca='git commit --amend --no-edit'
alias gst='git stash'
alias gres='git reset HEAD~1'
alias glast='git log -1 HEAD'
alias grmsud='git remote set-url --delete'
alias grm='git remote -v'
alias grmsu='git remote set-url --add'

# Alias pour les commandes Rust
alias c="cargo"
alias crq="cargo run -q"
alias cr="cargo run"
alias ck="cargo check"
alias ct="cargo test -q"
alias cbr="cargo build --release"

# Commandes Cloud : gclprod, gclrec, gcljob, gclserv, gcp-proj
# sont des fonctions définies dans ~/.shell_functions

# Alias pour les commandes Shell
alias reload='source ~/.bashrc && echo '
alias bashrc='edit ~/.bashrc'
alias gz=" up 2 && curl -OL https://github.com/ejpcmac/git-z/releases/download/v0.2.4/git-z_0.2.4-1_amd64.deb && sudo apt update && sudo apt install -y ./git-z_0.2.4-1_amd64.deb "
alias dac="cd ~/cloud_repo/p2p_dacdata/"
alias clshell="cloudshell workspace ."
alias initcp="~/cloud_repo/p2p_starter_package/init_project.sh"

#Alias pour les commandes C#
alias dn='dotnet'

# Sauvegarde la branche courante avant un rebase (branche backup/<courante>-<date>)
bakup() {
    local cur; cur=$(git rev-parse --abbrev-ref HEAD) || return
    local bk="backup/${cur//\//-}-$(date +%Y%m%d-%H%M)"
    git branch "$bk" && git push origin "$bk" && echo "Sauvegarde : $bk (reste sur $cur)"
}

# Raccourcis utiles
alias ..='cd ..'
alias ...='cd ../..'
alias gl='git log --oneline --graph --decorate -20'
alias gd='git diff'
alias gdc='git diff --cached'
alias ttop='~/cloud_repo/config_vs_bash/bash/tmux_top.sh'
alias mkcd='_mkcd'
_mkcd() { mkdir -p "$1" && cd "$1"; }

