#!/bin/bash

# Daily Learning Log
# Registra tu progreso diario automáticamente

LOG_DIR="$HOME/aprendizaje"
TODAY=$(date +%Y-%m-%d)
LOGFILE="$LOG_DIR/daily-log-$TODAY.md"

# Crear archivo si no existe
if [ ! -f "$LOGFILE" ]; then
    echo "# Learning Log - $TODAY" > "$LOGFILE"
    echo "" >> "$LOGFILE"
    echo "## Inglés" >> "$LOGFILE"
    echo "- Duolingo: ⬜ (completado sí/no)" >> "$LOGFILE"
    echo "- Video watched: " >> "$LOGFILE"
    echo "- New words: " >> "$LOGFILE"
    echo "" >> "$LOGFILE"
    echo "## Terminal" >> "$LOGFILE"
    echo "- Commands learned: " >> "$LOGFILE"
    echo "- Script created: " >> "$LOGFILE"
    echo "" >> "$LOGFILE"
    echo "## IA Context" >> "$LOGFILE"
    echo "- Article read: " >> "$LOGFILE"
    echo "- Key concepts: " >> "$LOGFILE"
    echo "" >> "$LOGFILE"
    echo "## Notes" >> "$LOGFILE"
    echo "" >> "$LOGFILE"
fi

# Abrir en editor
nano "$LOGFILE"

echo "✅ Log para $TODAY guardado"
