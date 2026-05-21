# VS Code Bash Settings 🛠️

Ce dépôt contient l'ensemble des scripts de configuration, des alias et des réglages permettant d'intégrer et d'optimiser l'utilisation de **Bash** (via Git Bash, WSL ou Linux) au sein de **Visual Studio Code**.

L'objectif est d'obtenir un terminal intégré rapide, esthétique et hautement productif.

🔗 Dépôt GitHub :
https://github.com/MartinVoron/vscode_bash_settings

---

## 🚀 Fonctionnalités principales

- 💻 **Intégration transparente**
  - Configuration automatique de Bash comme terminal par défaut dans VS Code.

- 🎨 **Prompt personnalisé (PS1)**
  - Affichage clair du dossier courant, de la branche Git active et du statut du dépôt en temps réel.

- ⚡ **Alias de productivité**
  - Raccourcis personnalisés pour les commandes Git et système les plus courantes.

- ⚙️ **Settings VS Code**
  - Fichier `settings.json` optimisé pour le rendu visuel, la police et les performances du terminal.

- 🧩 **Installation automatique des extensions VS Code**
  - Script permettant d’installer rapidement toutes les extensions recommandées pour l’environnement Bash et développement.

---

# 📦 Installation & Configuration

## 1. Cloner le dépôt

Ouvrez un terminal puis exécutez :

```bash
git clone https://github.com/MartinVoron/vscode_bash_settings.git
cd vscode_bash_settings
```

---

## 2. Configuration de VS Code (`settings.json`)

Pour que VS Code utilise Bash par défaut et applique le bon style visuel, vous devez ajouter ou fusionner les lignes suivantes dans votre fichier `settings.json` personnel.

### 📌 Comment faire ?

1. Ouvrez VS Code.
2. Ouvrez la palette de commandes via le raccourci :
   - `Ctrl + Shift + P`
   - ou `Cmd + Shift + P` sur Mac.
3. Tapez puis sélectionnez :
   - `Preferences: Open User Settings (JSON)`
4. Collez le bloc suivant :

```json
{
    "terminal.integrated.defaultProfile.windows": "Git Bash",
    "terminal.integrated.cursorStyle": "line",
    "terminal.integrated.cursorBlinking": true,
    "terminal.integrated.fontSize": 14,
    "terminal.integrated.fontFamily": "'Fira Code', 'Cascadia Code', Consolas, monospace",
    "terminal.integrated.gpuAcceleration": "on"
}
```

> **Note :**
> Ajustez la propriété du profil par défaut selon votre système d'exploitation :
>
> - `"Git Bash"` pour Windows
> - `"bash"` pour Linux/macOS

---

## 3. Configuration du profil Bash (`.bashrc` / `.bash_profile`)

Pour injecter les fonctionnalités de ce dépôt dans votre terminal, copiez le contenu du fichier de configuration Bash fourni ici (exemple : `.bashrc_custom`) et fusionnez-le avec votre fichier utilisateur local en exécutant cette commande :

```bash
cat .bashrc_custom >> ~/.bashrc
source ~/.bashrc
```

---

## 4. Installation automatique des extensions VS Code

Le dépôt contient un fichier permettant d’installer automatiquement les extensions VS Code recommandées.

### ▶️ Lancer le script d’installation

Depuis le dossier du projet, exécutez :

```bash
bash install_extensions.sh
```

ou rendez le fichier exécutable puis lancez-le :

```bash
chmod +x install_extensions.sh
./install_extensions.sh
```

---

### 📦 Que fait ce script ?

Le script :

- installe automatiquement les extensions VS Code nécessaires,
- configure un environnement Bash plus confortable,
- ajoute les outils utiles pour Git, Docker, JSON, YAML, Shell Script et développement web.

---

### ⚠️ Prérequis pour le script

Avant de lancer le fichier :

- VS Code doit être installé,
- la commande `code` doit être disponible dans le terminal.

---

### 🔧 Activer la commande `code` dans le terminal

Si la commande `code` n’est pas reconnue :

1. Ouvrez VS Code.
2. Ouvrez la palette de commandes :
   - `Ctrl + Shift + P`
3. Tapez :

```text
Shell Command: Install 'code' command in PATH
```

4. Redémarrez votre terminal.

---

# 📖 Guide d'utilisation détaillé des fichiers

Ce dépôt sépare :

- la configuration de l'éditeur de texte (**VS Code**)
- de celle de votre interpréteur de commandes (**Bash**)

Voici comment ces fichiers fonctionnent et comment les exploiter au quotidien.

---

# 1. Le fichier de configuration de l'éditeur (`settings.json`)

Ce fichier applique les règles visuelles et comportementales directement dans l'interface de VS Code.

## ⚙️ Comportement automatique

Dès que vous ouvrez un nouveau terminal dans VS Code :

- `Ctrl + ù`
- ou `Ctrl + \``

les réglages s'activent immédiatement :

- la police se charge,
- le curseur clignote sous forme de ligne,
- l'accélération graphique GPU est activée afin d'éviter les latences.

## 🎨 Personnalisation

Vous pouvez modifier la valeur de :

```json
"terminal.integrated.fontSize"
```

afin d'adapter la taille du texte à la résolution de votre écran.

---

# 2. Le script de configuration du terminal (`.bashrc` / `.bash_custom`)

Ce script s'exécute silencieusement en arrière-plan à chaque ouverture d'un nouvel onglet de terminal.

C'est lui qui injecte :

- vos préférences,
- vos couleurs,
- vos raccourcis,
- et vos personnalisations Bash.

---

## 🔄 Prise en compte des modifications

Si vous ajoutez une règle dans ce fichier, le changement ne sera pas visible immédiatement dans les onglets déjà ouverts.

Pour forcer votre terminal actuel à relire le fichier sans avoir à le fermer puis le rouvrir :

```bash
source ~/.bashrc
```

---

## ✍️ Ajouter vos propres alias

Vous pouvez ouvrir votre configuration Bash directement avec VS Code :

```bash
code ~/.bashrc
```

Ajoutez ensuite vos raccourcis personnalisés à la fin du document en respectant exactement cette syntaxe :

```bash
alias monraccourci='ma commande longue ou complexe'
```

> ⚠️ Important :
> Ne mettez aucun espace autour du signe `=`.

---

# 🎨 Personnalisation du Prompt (Git Status)

Le script modifie votre invite de commande (`PS1`) afin d'afficher dynamiquement des informations importantes lorsque vous travaillez dans un dépôt Git.

## Exemple d'affichage

```bash
[User@Machine] ~/MonProjet (main *)
$
```

### Signification

- `main`
  - Nom de la branche Git actuellement utilisée.

- `*`
  - Indique la présence de modifications non enregistrées ou de fichiers non suivis (`modified` / `untracked`).

---

# ⚡ Liste des alias de productivité inclus

| Alias | Commande équivalente | Description |
|---|---|---|
| `ll` | `ls -la --color=auto` | Liste détaillée de tous les fichiers, y compris les fichiers cachés. |
| `gs` | `git status` | Vérification rapide de l'état du dépôt Git actuel. |
| `ga` | `git add .` | Ajoute toutes les modifications locales à l'index Git. |
| `gc` | `git commit -m` | Raccourci pour créer un commit. Exemple : `gc "Mon message"` |
| `gp` | `git push` | Envoie les commits locaux vers le dépôt distant. |
| `clear` | `cls` / `clear` | Nettoie complètement l'écran du terminal. |

---

# 🛠️ Prérequis techniques

Pour profiter pleinement de cette configuration, assurez-vous d'avoir installé :

- ✅ Visual Studio Code (dernière version stable)
- ✅ Git (incluant Git Bash sous Windows)
- ✅ Une police moderne supportant les ligatures :
  - Fira Code
  - JetBrains Mono
  - Cascadia Code

---

# 📄 Licence

Ce projet est mis à disposition sous licence libre.

Vous êtes encouragé à :

- le cloner,
- le modifier,
- y ajouter vos propres alias,
- et le partager afin de l'adapter à vos besoins et flux de travail personnels.
