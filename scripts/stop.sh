#!/bin/bash
# ============================================
# stop.sh — Arrête l'application Spring Boot
# ============================================

APP_NAME="SpringBash"

echo "============================================"
echo "  Arrêt de $APP_NAME..."
echo "============================================"

# Chercher le PID du processus Spring Boot
# ps aux   : liste tous les processus
# grep     : filtre spring-boot:run
# grep -v  : exclut la commande grep elle-même
# awk      : extrait le PID (2ème colonne)
PID=$(ps aux | grep 'spring-boot:run' | grep -v grep | awk '{print $2}')

if [ -z "$PID" ]; then
    echo "⚠️  Aucun processus Spring Boot trouvé."
    echo "   L'application n'est peut-être pas démarrée."
else
    echo "🔍 Processus trouvé : PID = $PID"
    kill -9 $PID
    echo "✅ Processus $PID arrêté avec succès."

    # Vérifier aussi le processus Java (jar)
    JAR_PID=$(ps aux | grep 'springbash.jar' | grep -v grep | awk '{print $2}')
    if [ ! -z "$JAR_PID" ]; then
        kill -9 $JAR_PID
        echo "✅ Processus JAR $JAR_PID arrêté avec succès."
    fi
fi

echo ""
echo "💡 Pour redémarrer : ./scripts/run.sh"
