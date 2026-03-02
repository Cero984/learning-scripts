#!/bin/bash

# Weekly Report Generator
# Genera reporte semanal para tu Director

REPORT_DIR="$HOME/aprendizaje"
WEEK_NUM=$1  # Número de semana como argumento

if [ -z "$WEEK_NUM" ]; then
    echo "Uso: ./weekly-report.sh [número_semana]"
    echo "Ejemplo: ./weekly-report.sh 1"
    exit 1
fi

TODAY=$(date +%Y-%m-%d)
REPORT_FILE="$REPORT_DIR/weekly-report-week$WEEK_NUM.md"

cat > "$REPORT_FILE" << EOF
# REPORTE SEMANAL #$WEEK_NUM
Fecha: $TODAY

## 📊 MÉTRICAS:
- Duolingo streak: [ ] días
- GitHub commits: [ ]
- Horas inglés: [ ]
- Horas terminal: [ ]

## ✅ INGLÉS:
- Nivel estimado: [ ]
- Palabras técnicas nuevas: [ ]
- Comprensión videos: [ ]%
- Victorias: 
  - 

## ✅ TERMINAL:
- Comandos dominados: 
  - 
- Scripts creados: 
  - 
- Comodidad (1-10): [ ]
- Obstáculos: 
  - 

## ✅ IA CONTEXTO:
- Artículos leídos: [ ]
- Conceptos entendidos: 
  - 
- Comprensión ecosistema (1-10): [ ]

## ⚠️ PROBLEMAS:
- 

## 🎯 PRÓXIMAS 2 SEMANAS:
- 
- 
- 

## 🔗 LINKS:
- GitHub: 
- Mejor proyecto: 
EOF

nano "$REPORT_FILE"

echo "✅ Reporte semanal #$WEEK_NUM creado"
echo "📁 Ubicación: $REPORT_FILE"
