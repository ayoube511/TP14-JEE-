#!/bin/bash
# ============================================
# deploy.sh — Compile et déploie l'application
# ============================================

APP_NAME="SpringBash"
LOG_DIR="logs"
DEPLOY_LOG="$LOG_DIR/deploy.log"
JAR_FILE="target/springbash.jar"

mkdir -p $LOG_DIR

echo "============================================"
echo "  Déploiement de $APP_NAME"
echo "============================================"

# Étape 1 : Arrêter l'application si elle tourne
echo "🔄 Étape 1 : Arrêt de l'ancienne version..."
PID=$(ps aux | grep 'spring-boot:run\|springbash.jar' | grep -v grep | awk '{print $2}')
if [ ! -z "$PID" ]; then
    kill -9 $PID
    echo "   ✅ Ancienne version arrêtée (PID: $PID)"
else
    echo "   ℹ️  Aucune version en cours."
fi

# Étape 2 : Compilation
echo ""
echo "🔨 Étape 2 : Compilation Maven..."
echo "   mvn clean package -DskipTests"

# -DskipTests : skip les tests pour aller plus vite
mvn clean package -DskipTests

if [ $? -ne 0 ]; then
    echo "❌ Échec de la compilation !"
    exit 1
fi
echo "   ✅ Compilation réussie !"

# Étape 3 : Vérifier le JAR
echo ""
echo "📦 Étape 3 : Vérification du JAR..."
if [ ! -f "$JAR_FILE" ]; then
    echo "❌ Fichier JAR introuvable : $JAR_FILE"
    exit 1
fi
echo "   ✅ JAR trouvé : $JAR_FILE"

# Étape 4 : Démarrer la nouvelle version
echo ""
echo "🚀 Étape 4 : Démarrage de la nouvelle version..."
nohup java -jar $JAR_FILE > $DEPLOY_LOG 2>&1 &

echo "   ✅ Nouvelle version déployée !"
echo "   PID         : $!"
echo "   Logs        : $DEPLOY_LOG"
echo "   URL         : http://localhost:8085"
echo ""
echo "💡 Vérifier le déploiement : curl http://localhost:8085/actuator/health"
