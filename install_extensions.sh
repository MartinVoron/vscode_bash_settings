#!/bin/bash

# Liste des extensions recommandées pour le projet p2p_dacdata
extensions=(
  "tamasfe.even-better-toml"       # Support pour git-z.toml
  "googlecloudtools.cloudcode"     # Support pour GCP (shared/gcp)
  "ms-python.python"               # Support Python pour les dossiers shared
  "charliermarsh.ruff"             # Linter/Formatter rapide pour Python
  "eamodio.gitlens"                # Visualisation avancée de Git
  "mhutchie.git-graph"             # Visualisation du graphe Git
  "esbenp.prettier-vscode"         # Formatteur universel (JS, JSON, Markdown, etc.)
  "ms-azuretools.vscode-docker"    # Gestion des containers et Dockerfiles
  "redhat.vscode-yaml"             # Support YAML indispensable pour le Cloud/CI
  "usernamehw.errorlens"           # Affiche les erreurs directement en fin de ligne
  "christian-kohler.path-intellisense" # Autocomplétion intelligente des chemins de fichiers
  "mechatroner.rainbow-csv"        # Coloration syntaxique pour les fichiers CSV/Log
  "ms-ceintl.vscode-language-pack-fr" # Pack de langue français (optionnel)
  "streetsidesoftware.code-spell-checker"
)

# Vérification de la présence de la commande code
if ! command -v code &> /dev/null; then
  echo "Erreur : La commande 'code' est introuvable dans ce terminal."
  echo "Si vous êtes dans Google Cloud Shell, utilisez l'interface graphique (icône Extensions) pour gérer vos plugins."
  echo "Le dossier des extensions est situé ici : ~/.local/share/code-server/extensions"
  exit 1
fi

echo "Récupération de la liste des extensions installées..."
installed_extensions=$(code --list-extensions)

echo "Installation des extensions VS Code..."
for ext in "${extensions[@]}"; do
  if echo "$installed_extensions" | grep -iq "^$ext$"; then
    echo "[-] $ext est déjà installée. Passage..."
  else
    echo "[+] Installation de $ext..."
    code --install-extension $ext
  fi
done

echo "Installation terminée !"
