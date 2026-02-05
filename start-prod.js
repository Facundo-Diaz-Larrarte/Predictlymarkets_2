#!/usr/bin/env node
/**
 * Script de inicio para producción
 * Inicia el backend y sirve el frontend estático
 */

const express = require('express');
const path = require('path');
const { createServer } = require('http');

const app = express();
const PORT = process.env.PORT || 3001;

// Servir archivos estáticos del frontend
app.use(express.static(path.join(__dirname, 'dist')));

// Importar y montar el backend
const dbPath = process.env.DB_PATH || path.join(__dirname, 'backend/database/predictly.db');
process.env.DB_PATH = dbPath;

// El backend se inicia como módulo
import('./backend/dist/server.js').catch(err => {
  console.error('Error iniciando backend:', err);
  process.exit(1);
});

// Fallback para SPA
app.get('*', (req, res) => {
  res.sendFile(path.join(__dirname, 'dist', 'index.html'));
});

const server = createServer(app);

server.listen(PORT, () => {
  console.log(`🚀 Predictlymarkets producción corriendo en puerto ${PORT}`);
});
