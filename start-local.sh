#!/bin/bash

# Script para iniciar la app y mostrar la URL para acceder desde el celular

echo "🚀 Iniciando Sistema de Cronometraje..."
echo ""

# Detectar IP local
if [[ "$OSTYPE" == "darwin"* ]]; then
    # macOS
    IP=$(ifconfig | grep "inet " | grep -v 127.0.0.1 | awk '{print $2}' | head -1)
elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
    # Linux
    IP=$(hostname -I | awk '{print $1}')
else
    # Windows (Git Bash)
    IP=$(ipconfig | grep "IPv4" | awk '{print $NF}' | head -1)
fi

echo "📱 Tu IP local es: $IP"
echo ""
echo "Para acceder desde tu celular:"
echo "👉 http://$IP:3000"
echo ""
echo "Asegúrate de que tu celular está en la misma red WiFi"
echo ""
echo "Presiona Ctrl+C para detener el servidor"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

# Iniciar Next.js
npm run dev
