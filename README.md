# VS Code Bash Settings 🛠️

Dépôt de configuration personnelle : **Bash** (prompt, alias, fonctions, fzf, tmux) et **VS Code** (settings, raccourcis, extensions) pour Linux / WSL / Cloud Shell.

🔗 https://github.com/MartinVoron/vscode_bash_settings

---

## 📁 Structure

```text
.
├── install.sh               # Installation complète (liens symboliques + fzf + extensions)
├── install_extensions.sh    # Installation des extensions (liste interne, sans doublons)
├── bash/
│   ├── .bashrc              # Config principale (prompt, historique, chargement des autres fichiers)
│   ├── .bash_aliases        # Alias Git, Docker, npm, GCP, Rust, C#...
│   ├── .shell_functions     # Fonctions : gclprod, gclrec, gcljob, gclserv, dockerbuild, dkbp, deploy...
│   ├── .fzf_bindings.bash   # Ctrl+R (historique) et Ctrl+T (fichiers) via fzf
│   ├── .bash_logout
│   ├── .profile
│   └── tmux_top.sh          # Terminal "prompt en haut" via tmux
└── vscode/
    ├── settings.json        # Réglages utilisateur VS Code
    ├── keybindings.json     # Raccourcis (Shift+Entrée dans le terminal)
    ├── extensions.txt       # Extensions installées par install.sh
    ├── dot-vscode-settings.json
    └── google_data_cloud_tools/mcp_proxy.js
```

---

## 🚀 Installation

```bash
git clone https://github.com/MartinVoron/vscode_bash_settings.git
cd vscode_bash_settings
bash install.sh
source ~/.bashrc
```

`install.sh` :

- crée des **liens symboliques** depuis `bash/*` vers `~/` (`.bashrc`, `.bash_aliases`, `.shell_functions`, `.fzf_bindings.bash`, `.bash_logout`, `.profile`) ;
- lie `vscode/settings.json` et `vscode/keybindings.json` vers `~/.config/Code/User/` ;
- sauvegarde tout fichier existant en `*.bak-AAAAMMJJ-HHMMSS` avant de le remplacer ;
- installe `fzf` (via `apt`) s'il est absent ;
- installe les extensions listées dans `vscode/extensions.txt` si la commande `code` est disponible.

Modifier un fichier du dépôt modifie donc directement la config active : il suffit de `commit` / `push` pour la synchroniser.

### Extensions seules

```bash
bash install_extensions.sh
```

Ce script ignore les extensions déjà installées. Il nécessite la commande `code` (sinon : *Ctrl+Shift+P* → `Shell Command: Install 'code' command in PATH`). Sous Google Cloud Shell, utilisez le panneau Extensions.

---

## ⚙️ Réglages VS Code (`vscode/settings.json`)

- **Terminal** : scrollback 20 000 lignes, sensibilité molette ×3, accélération GPU désactivée, restauration des sessions.
- **Éditeur** : format on save, coloration des paires de parenthèses, sticky scroll, minimap désactivée.
- **Fichiers** : sauvegarde auto au changement de focus, suppression des espaces en fin de ligne, saut de ligne final.
- **Git** : autofetch, sync sans confirmation, smart commit.
- **Recherche** : exclut `node_modules` et `target`.

**Raccourci** : `Shift+Entrée` dans le terminal envoie `Échap + Entrée` (retour à la ligne sans exécuter).

---

## ⚡ Alias principaux (`bash/.bash_aliases`)

| Alias | Commande | Description |
|---|---|---|
| `ll` / `la` / `l` | `ls -alF` / `ls -A` / `ls -CF` | Listings |
| `cl` | `clear` | Nettoyer l'écran |
| `gs` | `git status` | État du dépôt |
| `gph` / `gpl` | `git push` / `git pull` | Push / pull |
| `gcpu` | `git push --set-upstream origin <branche>` | Premier push d'une branche |
| `gf` / `gfp` | `git fetch` / `fetch && pull` | Récupération |
| `gc` | `git z commit` | Commit via git-z |
| `gca` | `git commit --amend --no-edit` | Amender le dernier commit |
| `gbr` / `gck` / `gst` | `git branch` / `checkout` / `stash` | Branches et stash |
| `gres` / `glast` | `git reset HEAD~1` / `git log -1 HEAD` | Annuler / voir le dernier commit |
| `d` / `dc` / `dps` | `docker` / `docker-compose` / `docker ps` | Docker |
| `ni` / `nrun` | `npm install` / `npm run` | npm |
| `c` / `cr` / `crq` / `ck` / `ct` / `cbr` | `cargo ...` | Rust |
| `dn` | `dotnet` | C# |
| `gcl` / `gauth` / `gcp-instances` | `gcloud ...` | GCP |
| `reload` / `bashrc` | `source ~/.bashrc` / édition | Gérer la config Bash |

Fonctions utiles (`bash/.shell_functions`, `bash/.bash_aliases`) : `gclprod`, `gclrec`, `gcljob`, `gclserv` (changement de projet GCP), `dockerbuild`, `dockerpush`, `dkbp`, `updatejob`, `gphp`, `deploy`, `bakup` (branche de sauvegarde avant rebase).

---

## 🔍 fzf

- `Ctrl+R` : recherche floue dans l'historique
- `Ctrl+T` : recherche de fichiers

---

## 🖥️ tmux : prompt en haut

```bash
bash/tmux_top.sh
```

Crée (ou rattache) la session `top` : une ligne de saisie fixe en haut, les résultats dans le panneau du dessous.

---

## 🛠️ Prérequis

- Linux / WSL / Git Bash, Git
- VS Code (commande `code` dans le PATH pour les extensions)
- `fzf` (installé par `install.sh`), `tmux` (pour `tmux_top.sh`)
- Optionnel : `gcloud`, Docker, `git-z`
- Police à ligatures conseillée : Fira Code, JetBrains Mono ou Cascadia Code

---

## 📄 Licence

Libre : clonez, modifiez et adaptez à vos besoins.
