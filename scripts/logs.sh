#!/bin/bash
# ============================================
# logs.sh — Affiche les logs de l'application
# ============================================

LOG_FILE="logs/app.log"
LINES=${1:-30}  # Par défaut 30 lignes, modifiable en argument

echo "============================================"
echo "  Logs de l'application Spring Boot"
echo "============================================"

if [ ! -f "$LOG_FILE" ]; then
    echo "⚠️  Fichier de logs introuvable : $LOG_FILE"
    echo "   Démarrez d'abord l'application : ./scripts/run.sh"
    exit 1
fi

echo "📄 Fichier : $LOG_FILE"
echo "📋 Affichage des $LINES dernières lignes :"
echo "--------------------------------------------"

# tail -n : affiche les N dernières lignes
tail -n $LINES $LOG_FILE

echo "--------------------------------------------"
echo "💡 Pour suivre les logs en temps réel :"
echo "   tail -f $LOG_FILE"
