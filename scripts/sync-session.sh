#!/bin/bash

# Script de synchronisation PandaBot
# Copie les fichiers core et mémoire vers Medabot/pandabot/

set -e

echo "🔁 Synchronisation PandaBot vers Medabot/pandabot/"
echo "=================================================="

# Chemins
SOURCE_WORKSPACE="/home/kalou/.openclaw/workspace"
TARGET_BASE="/home/kalou/WorkSpace/Medabot/pandabot"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

# Vérifier que source existe
if [ ! -d "$SOURCE_WORKSPACE" ]; then
    echo "❌ ERREUR : Source workspace non trouvé : $SOURCE_WORKSPACE"
    exit 1
fi

# Créer structure cible
echo "📁 Création structure..."
mkdir -p "$TARGET_BASE/core"
mkdir -p "$TARGET_BASE/memory"
mkdir -p "$TARGET_BASE/scripts"
mkdir -p "$TARGET_BASE/learning"
mkdir -p "$TARGET_BASE/suivi"
mkdir -p "$TARGET_BASE/progress"
mkdir -p "$TARGET_BASE/backup"
mkdir -p "$TARGET_BASE/identity"

# Copier fichiers core
echo "📄 Copie fichiers core..."
cp "$SOURCE_WORKSPACE/IDENTITY.md" "$TARGET_BASE/core/"
cp "$SOURCE_WORKSPACE/SOUL.md" "$TARGET_BASE/core/"
cp "$SOURCE_WORKSPACE/AGENTS.md" "$TARGET_BASE/core/"
cp "$SOURCE_WORKSPACE/TOOLS.md" "$TARGET_BASE/core/"
cp "$SOURCE_WORKSPACE/USER.md" "$TARGET_BASE/core/"
cp "$SOURCE_WORKSPACE/HEARTBEAT.md" "$TARGET_BASE/core/"

# Copier fichiers mémoire importants (derniers 7 jours)
echo "🧠 Copie mémoire..."
find "$SOURCE_WORKSPACE/memory" -name "*.md" -mtime -7 -exec cp {} "$TARGET_BASE/memory/" \; 2>/dev/null || echo "⚠️ Aucun fichier mémoire récent"

# Créer README
echo "📝 Création README..."
cat > "$TARGET_BASE/README.md" << 'EOF'
# 🐼 PandaBot - Backup & Synchronisation

Ce dossier contient une copie de sauvegarde de PandaBot.

## Structure
- `core/` : Fichiers identité (IDENTITY.md, SOUL.md, AGENTS.md, etc.)
- `memory/` : Fichiers mémoire importants (derniers 7 jours)
- `scripts/` : Scripts de synchronisation
- `learning/` : Progression apprentissage
- `suivi/` : Suivi projets
- `progress/` : Progression générale
- `backup/` : Sauvegardes supplémentaires
- `identity/` : Identité étendue

## Synchronisation
Pour synchroniser manuellement :
```bash
cd /home/kalou/WorkSpace/Medabot/pandabot/scripts
./sync-session.sh
```

## Restauration
Pour restaurer PandaBot depuis cette sauvegarde :
```bash
# Copier fichiers core vers workspace
cp -r /home/kalou/WorkSpace/Medabot/pandabot/core/* /home/kalou/.openclaw/workspace/

# Copier mémoire
cp -r /home/kalou/WorkSpace/Medabot/pandabot/memory/* /home/kalou/.openclaw/workspace/memory/ 2>/dev/null || true
```

## Dernière synchronisation
EOF

echo "Dernière synchronisation : $(date)" >> "$TARGET_BASE/README.md"

# Initialiser git si pas déjà fait
if [ ! -d "$TARGET_BASE/.git" ]; then
    echo "🔄 Initialisation git..."
    cd "$TARGET_BASE"
    git init > /dev/null 2>&1
    git add . > /dev/null 2>&1
    git commit -m "Backup PandaBot - $TIMESTAMP" > /dev/null 2>&1 || echo "⚠️ Git commit échoué (peut-être déjà initialisé)"
    echo "✅ Git initialisé (premier commit)"
else
    echo "🔄 Mise à jour git..."
    cd "$TARGET_BASE"
    git add . > /dev/null 2>&1
    git commit -m "Synchronisation PandaBot - $TIMESTAMP" > /dev/null 2>&1 || echo "⚠️ Git commit échoué"
    echo "✅ Git mis à jour"
fi

# Rapport
echo ""
echo "✅ SYNCHRONISATION TERMINÉE"
echo "==========================="
echo "📊 Statistiques :"
echo "   • Fichiers core : 6"
echo "   • Fichiers mémoire : $(find "$TARGET_BASE/memory" -name "*.md" 2>/dev/null | wc -l)"
echo "   • Dossiers : 8"
echo "   • Timestamp : $TIMESTAMP"
echo ""
echo "📁 Structure :"
find "$TARGET_BASE" -maxdepth 2 -type d | sort
echo ""
echo "🐼 PandaBot sauvegardé avec succès !"