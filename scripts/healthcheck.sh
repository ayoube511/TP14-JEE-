#!/bin/bash
# ============================================
# healthcheck.sh — Vérifie l'état de l'app
# ============================================

APP_URL="http://localhost:8085"
HEALTH_URL="$APP_URL/actuator/health"

echo "============================================"
echo "  Health Check — SpringBash"
echo "============================================"

# Vérifier si curl est disponible
if ! command -v curl &> /dev/null; then
    echo "❌ curl n'est pas installé."
    exit 1
fi

echo "🔍 Vérification de : $HEALTH_URL"
echo ""

# Appel à l'endpoint health de Spring Actuator
RESPONSE=$(curl -s -o /dev/null -w "%{http_code}" $HEALTH_URL)

if [ "$RESPONSE" == "200" ]; then
    echo "✅ Application UP — Code HTTP : $RESPONSE"
    echo ""
    echo "📊 Détails :"
    curl -s $HEALTH_URL | python3 -m json.tool 2>/dev/null || curl -s $HEALTH_URL
else
    echo "❌ Application DOWN ou inaccessible — Code HTTP : $RESPONSE"
    echo "   Vérifiez que l'application est démarrée : ./scripts/run.sh"
fi

echo ""
echo "🌐 URL principale : $APP_URL"
echo "📋 API Students  : $APP_URL/api/students"
