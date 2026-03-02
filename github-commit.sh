#!/bin/bash

# Quick Git Commit
# Facilita commits diarios a GitHub

if [ -z "$1" ]; then
    echo "Uso: ./github-commit.sh 'mensaje del commit'"
    echo "Ejemplo: ./github-commit.sh 'Aprendí comandos de navegación'"
    exit 1
fi

COMMIT_MSG="$1"

# Agregar todos los cambios
git add .

# Commit con mensaje
git commit -m "$COMMIT_MSG"

# Push a GitHub
git push

echo "✅ Commit exitoso: $COMMIT_MSG"

