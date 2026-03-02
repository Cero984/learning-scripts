#!/bin/bash

# Setup Check
# Verifica que todas las herramientas estén instaladas

echo "🔍 Verificando instalaciones..."
echo ""

check_command() {
    if command -v $1 &> /dev/null; then
        echo "✅ $1 instalado"
        $1 --version | head -n 1
    else
        echo "❌ $1 NO instalado"
    fi
    echo ""
}

# Verificar comandos
check_command python3
check_command pip3
check_command git
check_command node
check_command npm
check_command code
check_command curl
check_command wget
check_command tree
check_command htop

echo "🔍 Verificando estructura de carpetas..."
if [ -d "$HOME/proyectos" ]; then
    echo "✅ ~/proyectos existe"
else
    echo "❌ ~/proyectos NO existe"
fi

if [ -d "$HOME/aprendizaje" ]; then
    echo "✅ ~/aprendizaje existe"
else
    echo "❌ ~/aprendizaje NO existe"
fi

echo ""
echo "🔍 Verificando Git config..."
git config --global user.name
git config --global user.email

echo ""
echo "✅ Verificación completa"

