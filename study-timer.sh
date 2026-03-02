#!/bin/bash

# Study Timer
# Temporizador Pomodoro para sesiones de estudio

DURATION=${1:-25}  # Default 25 minutos
MINUTES=$((DURATION * 60))

echo "⏱️  Temporizador iniciado: $DURATION minutos"
echo "🎯 Enfócate en tu tarea..."

sleep $MINUTES

echo ""
echo "✅ ¡Tiempo completado! Toma un break de 5 minutos."
echo "🔔 DING DING DING"

# Sonido (si tienes speaker-test instalado)
speaker-test -t sine -f 1000 -l 1 &> /dev/null &
sleep 0.2
killall speaker-test &> /dev/null

