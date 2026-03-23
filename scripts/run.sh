#!/bin/bash
# ============================================
# run.sh — Démarre l'application Spring Boot
# ============================================

APP_NAME="SpringBash"
LOG_DIR="logs"
LOG_FILE="$LOG_DIR/app.log"

# Créer le dossier logs s'il n'existe pas
mkdir -p $LOG_DIR

echo "============================================"
echo "  Démarrage de $APP_NAME..."
echo "============================================"

# Vérifier si l'application tourne déjà
PID=$(ps aux | grep 'spring-boot:run' | grep -v grep | awk '{print $2}')
if [ ! -z "$PID" ]; then
    echo "⚠️  L'application tourne déjà (PID: $PID)"
    echo "   Utilisez ./scripts/stop.sh pour l'arrêter d'abord."
    exit 1
fi

# Démarrer l'application en arrière-plan
# nohup  : empêche la terminaison après fermeture du terminal
# 2>&1   : redirige stderr vers stdout
# &      : exécution en arrière-plan
nohup mvn spring-boot:run > $LOG_FILE 2>&1 &

echo "✅ Application démarrée avec succès !"
echo "   PID         : $!"
echo "   Logs        : $LOG_FILE"
echo "   URL         : http://localhost:8085"
echo "   Health      : http://localhost:8085/actuator/health"
echo ""
echo "💡 Pour voir les logs : ./scripts/logs.sh"
echo "💡 Pour arrêter      : ./scripts/stop.sh"
