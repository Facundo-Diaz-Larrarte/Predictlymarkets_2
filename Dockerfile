# Dockerfile para Predictlymarkets MVP

FROM node:20-alpine

WORKDIR /app

# Instalar dependencias de producción
COPY package*.json ./
RUN npm ci --only=production

# Copiar backend compilado
COPY backend/dist ./backend/dist

# Copiar frontend build
COPY dist ./dist

# Crear directorio para la base de datos
RUN mkdir -p /app/backend/database

# Puerto
EXPOSE 3001

# Variables de entorno
ENV NODE_ENV=production
ENV PORT=3001
ENV DB_PATH=/app/backend/database/predictly.db

# Healthcheck
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD node -e "require('http').get('http://localhost:3001/api/health', (r) => r.statusCode === 200 ? process.exit(0) : process.exit(1))"

# Comando de inicio
CMD ["node", "backend/dist/server.js"]
