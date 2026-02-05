#!/bin/bash

# Script de inicio rápido para Predictlymarkets MVP

echo "🚀 Predictlymarkets MVP"
echo "======================="
echo ""

# Verificar si Node.js está instalado
if ! command -v node &> /dev/null; then
    echo "❌ Node.js no está instalado. Por favor instala Node.js 20+"
    exit 1
fi

# Verificar versión de Node.js
NODE_VERSION=$(node -v | cut -d'v' -f2 | cut -d'.' -f1)
if [ "$NODE_VERSION" -lt 20 ]; then
    echo "❌ Se requiere Node.js 20 o superior. Versión actual: $(node -v)"
    exit 1
fi

echo "✅ Node.js $(node -v)"
echo ""

# Instalar dependencias si no existen
if [ ! -d "node_modules" ]; then
    echo "📦 Instalando dependencias..."
    npm install
    echo ""
fi

# Crear directorio de base de datos
mkdir -p backend/database

# Verificar si la base de datos existe
if [ ! -f "backend/database/predictly.db" ]; then
    echo "🌱 Base de datos no encontrada. Creando datos de prueba..."
    npm run seed
    echo ""
fi

echo "🎯 Opciones de inicio:"
echo ""
echo "1. Modo desarrollo (frontend + backend)"
echo "2. Solo backend"
echo "3. Solo frontend"
echo "4. Docker (producción)"
echo ""

read -p "Selecciona una opción (1-4): " option

case $option in
    1)
        echo ""
        echo "🚀 Iniciando en modo desarrollo..."
        echo "   Frontend: http://localhost:3000"
        echo "   Backend API: http://localhost:3001/api"
        echo ""
        npm run dev:full
        ;;
    2)
        echo ""
        echo "🚀 Iniciando solo backend..."
        echo "   API: http://localhost:3001/api"
        echo ""
        npm run server:dev
        ;;
    3)
        echo ""
        echo "🚀 Iniciando solo frontend..."
        echo "   Frontend: http://localhost:3000"
        echo ""
        npm run dev
        ;;
    4)
        echo ""
        echo "🐳 Iniciando con Docker..."
        echo ""
        docker-compose up --build
        ;;
    *)
        echo "❌ Opción inválida"
        exit 1
        ;;
esac
