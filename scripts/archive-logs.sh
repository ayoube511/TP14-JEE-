#!/bin/bash
# ============================================
# archive-logs.sh — Archive les logs
# ============================================

LOG_DIR="logs"
ARCHIVE_NAME="logs_$(date +%Y%m%d_%H%M%S).tar.gz"

echo "============================================"
echo "  Archivage des logs"
echo "============================================"

if [ ! -d "$LOG_DIR" ]; then
    echo "⚠️  Dossier logs introuvable."
    exit 1
fi

echo "📦 Création de l'archive : $ARCHIVE_NAME"

# tar -czf : crée une archive compressée gzip
tar -czf $ARCHIVE_NAME $LOG_DIR/

if [ $? -eq 0 ]; then
    echo "✅ Archive créée avec succès : $ARCHIVE_NAME"
    echo "   Taille : $(du -sh $ARCHIVE_NAME | cut -f1)"
else
    echo "❌ Échec de l'archivage."
fi
