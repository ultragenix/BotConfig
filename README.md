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
Dernière synchronisation : Sat Jan 31 22:44:26 +04 2026
