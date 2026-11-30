# ~/.bashrc: executed by bash(1) for non-login shells.
# see /usr/share/doc/bash/examples/startup-files (in the package bash-doc)
# for examples

#import de .shell_function
[ -f ~/.shell_functions ] && source ~/.shell_functions

# If not running interactively, don't do anything
case $- in
    *i*) ;;
      *) return;;
esac

# don't put duplicate lines or lines starting with space in the history.
# See bash(1) for more options
HISTCONTROL=ignoreboth:erasedups

# append to the history file, don't overwrite it
shopt -s histappend

# for setting history length see HISTSIZE and HISTFILESIZE in bash(1)
HISTSIZE=50000
HISTFILESIZE=100000

# check the window size after each command and, if necessary,
# update the values of LINES and COLUMNS.
shopt -s checkwinsize

# If set, the pattern "**" used in a pathname expansion context will
# match all files and zero or more directories and subdirectories.
#shopt -s globstar

# make less more friendly for non-text input files, see lesspipe(1)
[ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)"

# set variable identifying the chroot you work in (used in the prompt below)
if [ -z "${debian_chroot:-}" ] && [ -r /etc/debian_chroot ]; then
    debian_chroot=$(cat /etc/debian_chroot)
fi

# set a fancy prompt (non-color, unless we know we "want" color)
case "$TERM" in
    xterm-color|*-256color) color_prompt=yes;;
esac

# uncomment for a colored prompt, if the terminal has the capability; turned
# off by default to not distract the user: the focus in a terminal window
# should be on the output of commands, not on the prompt
#force_color_prompt=yes

if [ -n "$force_color_prompt" ]; then
    if [ -x /usr/bin/tput ] && tput setaf 1 >&/dev/null; then
	# We have color support; assume it's compliant with Ecma-48
	# (ISO/IEC-6429). (Lack of such support is extremely rare, and such
	# a case would tend to support setf rather than setaf.)
	color_prompt=yes
    else
	color_prompt=
    fi
fi

if [ "$color_prompt" = yes ]; then
    PS1='${debian_chroot:+($debian_chroot)}\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\$ '
else
    PS1='${debian_chroot:+($debian_chroot)}\u@\h:\w\$ '
fi
unset color_prompt force_color_prompt

# If this is an xterm set the title to user@host:dir
case "$TERM" in
xterm*|rxvt*)
    PS1="\[\e]0;${debian_chroot:+($debian_chroot)}\u@\h: \w\a\]$PS1"
    ;;
*)
    ;;
esac

#-----------------------------------------------------------------
up() {
    local limit=${1:-1} # Si aucun argument n'est passé, on remonte de 1
    local dir=$(printf '%0.s../' $(seq 1 $limit))
    cd "$dir" || return
}
#-----------------------------------------------------------------

# enable color support of ls and also add handy aliases
if [ -x /usr/bin/dircolors ]; then
    test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
    alias ls='ls --color=auto'
    #alias dir='dir --color=auto'
    #alias vdir='vdir --color=auto'
    alias grep='grep --color=auto'
    alias fgrep='fgrep --color=auto'
    alias egrep='egrep --color=auto'
fi

# colored GCC warnings and errors
#export GCC_COLORS='error=01;31:warning=01;35:note=01;36:caret=01;32:locus=01:quote=01'

# Alias : voir ~/.bash_aliases


# Add an "alert" alias for long running commands.  Use like so:
#   sleep 10; alert
alias alert='notify-send --urgency=low -i "$([ $? = 0 ] && echo terminal || echo error)" "$(history|tail -n1|sed -e '\''s/^\s*[0-9]\+\s*//;s/[;&|]\s*alert$//'\'')"'

# Alias definitions.
# You may want to put all your additions into a separate file like
# ~/.bash_aliases, instead of adding them here directly.
# See /usr/share/doc/bash-doc/examples in the bash-doc package.

if [ -f ~/.bash_aliases ]; then
    . ~/.bash_aliases
fi

# enable programmable completion features (you don't need to enable
# this, if it's already enabled in /etc/bash.bashrc and /etc/profile
# sources /etc/bash.bashrc).
if ! shopt -oq posix; then
  if [ -f /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
  elif [ -f /etc/bash_completion ]; then
    . /etc/bash_completion
  fi
fi
source /google/devshell/bashrc.google

# bashrc.google remet HISTSIZE à 1000 : on réapplique nos valeurs APRÈS lui
HISTSIZE=50000
HISTFILESIZE=100000

# =================================================================
#  PROMPT
#  ╭─ 15:42:10 ─ 🐍 venv ─ 📂 ~/cloud_repo/p2p_dacdata ─ 🦊 main 1↑ 2● 1✚ 3? ─ 🚀 vg1p-…-prd1-b9 ─ ⏱ 4.2s
#  ╰─❯                         (ou  ╰─✘ 127 ❯  si la commande a échoué)
#
#  Git : ↑ commits à pousser  ↓ à tirer  ● stagés  ✚ modifiés  ? non suivis
#        ✖ conflits  ⚑ stash  ✔ propre  + état REBASE / MERGE / CHERRY-PICK
# =================================================================

# Couleurs pour PS1 (TOUJOURS entourées de \[ \] sinon la ligne se décale)
C_RESET='\[\e[0m\]'
C_BOLD='\[\e[1m\]'
C_DIM='\[\e[38;5;244m\]'      # Gris (cadre)
C_GREEN='\[\e[38;5;114m\]'    # Vert menthe
C_YELLOW='\[\e[38;5;222m\]'   # Jaune sable
C_BLUE='\[\e[38;5;111m\]'     # Bleu pervenche
C_RED='\[\e[38;5;210m\]'      # Rouge saumon
C_CYAN='\[\e[38;5;117m\]'     # Cyan pastel
C_PURPLE='\[\e[38;5;177m\]'   # Violet lavande
C_ORANGE='\[\e[38;5;215m\]'   # Orange (branche git)
C_PROD='\[\e[38;5;203m\]'     # Rouge vif : projet PROD
C_REC='\[\e[38;5;221m\]'      # Jaune doré : projet REC

PROMPT_DIRTRIM=4                # ~/.../a/b/c/d si le chemin est très long
PROMPT_DURATION_MIN=2000        # n'affiche la durée qu'au-delà de 2 s (en ms)

# Échappe $ ` \ pour qu'un nom de branche ne soit jamais exécuté par PS1
_ps1_esc() { local s=${1//\\/\\\\}; s=${s//\$/\\\$}; printf -v "$2" '%s' "${s//\`/\\\`}"; }

# --- Git : un seul appel à git status (porcelain v2) -------------------
_prompt_git() {
    _p_git=""
    local gitdir
    gitdir=$(git rev-parse --git-dir 2>/dev/null) || return

    local line branch="" oid="" ahead=0 behind=0 staged=0 modified=0 untracked=0 conflicts=0 _a _b
    while IFS= read -r line; do
        case "$line" in
            "# branch.oid "*)  oid=${line#\# branch.oid } ;;
            "# branch.head "*) branch=${line#\# branch.head } ;;
            "# branch.ab "*)   read -r _a _b ahead behind <<<"$line"; ahead=${ahead#+}; behind=${behind#-} ;;
            "? "*) ((untracked++)) ;;
            "u "*) ((conflicts++)) ;;
            [12]" "*)
                [[ ${line:2:1} != . ]] && ((staged++))
                [[ ${line:3:1} != . ]] && ((modified++)) ;;
        esac
    done < <(git status --porcelain=v2 --branch 2>/dev/null)

    [[ $branch == "(detached)" ]] && branch="➦ ${oid:0:7}"
    _ps1_esc "$branch" branch

    local s="${C_ORANGE}🦊 ${C_BOLD}${branch}${C_RESET}"

    local state=""
    if   [[ -d $gitdir/rebase-merge || -d $gitdir/rebase-apply ]]; then state="REBASE"
    elif [[ -f $gitdir/MERGE_HEAD ]];       then state="MERGE"
    elif [[ -f $gitdir/CHERRY_PICK_HEAD ]]; then state="CHERRY-PICK"
    elif [[ -f $gitdir/BISECT_LOG ]];       then state="BISECT"
    fi
    [[ -n $state ]] && s+=" ${C_RED}${C_BOLD}⚠ ${state}${C_RESET}"

    ((ahead))     && s+=" ${C_CYAN}${ahead}↑"
    ((behind))    && s+=" ${C_CYAN}${behind}↓"
    ((conflicts)) && s+=" ${C_RED}${conflicts}✖"
    ((staged))    && s+=" ${C_GREEN}${staged}●"
    ((modified))  && s+=" ${C_YELLOW}${modified}✚"
    ((untracked)) && s+=" \[\e[1;38;5;46m\]${untracked}?${C_RESET}"   # vert fluo
    if [[ -f $gitdir/logs/refs/stash ]]; then
        local stash; mapfile -t stash < "$gitdir/logs/refs/stash"
        ((${#stash[@]})) && s+=" ${C_PURPLE}${#stash[@]}⚑"
    fi
    ((staged + modified + untracked + conflicts == 0)) && s+=" ${C_GREEN}✔"

    _p_git="${s}${C_RESET}"
}

# --- GCP : lit directement le fichier de config (gcloud = ~1 s/prompt) --
_prompt_gcp() {
    _p_gcp=""
    local dir=${CLOUDSDK_CONFIG:-$HOME/.config/gcloud} active="default" project="$CLOUDSDK_CORE_PROJECT" line core=0
    if [[ -z $project ]]; then
        [[ -r $dir/active_config ]] && read -r active < "$dir/active_config"
        [[ -r $dir/configurations/config_$active ]] || return
        while IFS= read -r line; do
            case "$line" in
                "[core]") core=1 ;;
                "["*)     core=0 ;;
                project*) ((core)) && [[ $line =~ ^project[[:space:]]*=[[:space:]]*([^[:space:]]+) ]] && project=${BASH_REMATCH[1]} ;;
            esac
        done < "$dir/configurations/config_$active"
    fi
    [[ -z $project ]] && return

    # Changement de projet en cours (gclprod/gclrec/gcp-proj) : on montre la cible
    local pending=""
    if [[ -n $_GCP_SWITCH_PID ]]; then
        if kill -0 "$_GCP_SWITCH_PID" 2>/dev/null; then
            project=$_GCP_SWITCH_TARGET; pending="⏳ "
        else
            unset _GCP_SWITCH_PID _GCP_SWITCH_TARGET
        fi
    fi

    case "$project" in
        "$PROJECT_ID_PROD"|*-prd*|*prod*) _p_gcp="${C_PROD}🚀 ${project}" ;;
        "$PROJECT_ID_REC"|*-rec*)         _p_gcp="${C_REC}🧪 ${project}" ;;
        *)                                _p_gcp="${C_CYAN}🌐 ${project}" ;;
    esac
    _p_gcp="${C_YELLOW}${pending}${_p_gcp}${C_RESET}"
}

# --- Durée de la dernière commande ------------------------------------
_prompt_duration() {
    _p_dur=""
    [[ -z $_cmd_start ]] && return
    local ms=$(( (${EPOCHREALTIME/[.,]/} - _cmd_start) / 1000 ))
    unset _cmd_start
    (( ms < PROMPT_DURATION_MIN )) && return
    local s=$((ms / 1000)) txt
    if   (( s >= 3600 )); then printf -v txt '%dh%02dm' $((s/3600)) $((s%3600/60))
    elif (( s >= 60 ));   then printf -v txt '%dm%02ds' $((s/60)) $((s%60))
    else                       printf -v txt '%d.%ds' "$s" $((ms%1000/100))
    fi
    _p_dur="${C_PURPLE}⏱ ${txt}${C_RESET}"
}

build_prompt() {
    local exit_code=$?   # doit rester la 1re ligne !

    _prompt_duration
    _prompt_git
    _prompt_gcp

    local sep=" ${C_DIM}─${C_RESET} "
    local l1="${C_DIM}╭─${C_RESET} ${C_DIM}\t${C_RESET}"

    if [[ -n $VIRTUAL_ENV ]]; then
        local venv="${VIRTUAL_ENV_PROMPT:-${VIRTUAL_ENV##*/}}"
        venv="${venv//[() ]/}"
        _ps1_esc "$venv" venv
        l1+="${sep}${C_GREEN}🐍 ${venv}${C_RESET}"
    fi

    l1+="${sep}${C_BLUE}${C_BOLD}📂 \w${C_RESET}"
    [[ -n $_p_git ]] && l1+="${sep}${_p_git}"
    [[ -n $_p_gcp ]] && l1+="${sep}${_p_gcp}"

    local njobs; njobs=$(jobs -p | wc -l)
    ((njobs)) && l1+="${sep}${C_YELLOW}⚙ ${njobs}${C_RESET}"
    [[ -n $_p_dur ]] && l1+="${sep}${_p_dur}"

    local l2
    if ((exit_code == 0)); then
        l2="${C_DIM}╰─${C_GREEN}${C_BOLD}❯${C_RESET} "
    else
        l2="${C_DIM}╰─${C_RED}${C_BOLD}✘ ${exit_code} ❯${C_RESET} "
    fi

    # Titre de l'onglet : dossier courant
    local title='\[\e]0;\W\a\]'

    # Barre grise pleine largeur en haut du prompt
    local bar; printf -v bar '%*s' "${COLUMNS:-80}" ''
    bar="\[\e[38;5;238m\]${bar// /─}\[\e[0m\]"

    PS1="${title}${bar}\n${l1}\n${l2}"
}

# Le prompt affiche déjà le venv : on désactive le préfixe "(.venv)"
export VIRTUAL_ENV_DISABLE_PROMPT=1

# PS0 (affiché juste avant l'exécution) : démarre le chrono + ligne de séparation grise
PS0='${_nil[_cmd_start=${EPOCHREALTIME/[.,]/}]}'
PS0+='\[\e[38;5;238m\]$(l=$(printf "%*s" "${COLUMNS:-80}" ""); printf "%s" "${l// /─}")\[\e[0m\]\n'

# build_prompt DOIT passer en premier pour lire le vrai code retour ($?).
# (On remplace aussi enableHistoryAppend de bashrc.google, qui écrasait $?)
PROMPT_COMMAND='build_prompt; history -a; update_devshell_project_id &>/dev/null'

#-----------------------------------------------------------------

clear
printf '\e[1;38;5;111m⚓ Welcome aboard, Captain\e[0m \e[38;5;244m— %s\e[0m\n' "$(date '+%A %d %B, %H:%M')"
export DOTNET_ROOT="$HOME/dotnet"
export PATH="$HOME/dotnet:$HOME/.local/bin:$PATH"

# --- Claude Code : choisir le modèle à chaque lancement ---
claude() {
  local a
  for a in "$@"; do
    case "$a" in --model|--model=*|-p|--print|-h|--help|-v|--version) command claude "$@"; return;; esac
  done
  if [ ! -t 0 ]; then command claude "$@"; return; fi
  local models=("opus" "sonnet" "haiku" "fable")
  echo "Modèle pour cette session :"
  local i=1; for a in "${models[@]}"; do echo "  $i) $a"; i=$((i+1)); done
  local choice; read -rp "Choix [1] : " choice
  choice=${choice:-1}
  local m=${models[$((choice-1))]:-opus}
  clear
  command claude --model "$m" "$@"
}

# fzf : Ctrl+R (historique) et Ctrl+T (fichiers)
[ -f ~/.fzf_bindings.bash ] && . ~/.fzf_bindings.bash
