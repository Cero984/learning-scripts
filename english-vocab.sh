#!/bin/bash

# English Vocabulary Manager
# Guarda palabras técnicas nuevas

VOCAB_FILE="$HOME/aprendizaje/ingles/vocabulary.md"

# Crear archivo si no existe
if [ ! -f "$VOCAB_FILE" ]; then
    echo "# Technical English Vocabulary" > "$VOCAB_FILE"
    echo "" >> "$VOCAB_FILE"
    echo "Palabras aprendidas durante Feb-Julio 2025" >> "$VOCAB_FILE"
    echo "" >> "$VOCAB_FILE"
fi

# Si no hay argumentos, mostrar vocabulario actual
if [ $# -eq 0 ]; then
    cat "$VOCAB_FILE"
    exit 0
fi

# Agregar nueva palabra
WORD="$1"
DEFINITION="$2"
EXAMPLE="${3:-}"

TODAY=$(date +%Y-%m-%d)

echo "" >> "$VOCAB_FILE"
echo "### $WORD" >> "$VOCAB_FILE"
echo "- **Date:** $TODAY" >> "$VOCAB_FILE"
echo "- **Definition:** $DEFINITION" >> "$VOCAB_FILE"
if [ ! -z "$EXAMPLE" ]; then
    echo "- **Example:** $EXAMPLE" >> "$VOCAB_FILE"
fi

echo "✅ Palabra '$WORD' agregada al vocabulario"

