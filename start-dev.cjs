#!/usr/bin/env node
/**
 * Script de inicio para desarrollo
 * Inicia el backend con tsx y el frontend con vite
 */

const { spawn } = require('child_process');
const path = require('path');

console.log('🚀 Iniciando Predictlymarkets en modo desarrollo...\n');

// Iniciar backend
const backend = spawn('npx', ['tsx', 'watch', 'backend/src/server.ts'], {
  stdio: 'inherit',
  shell: true,
});

// Iniciar frontend
const frontend = spawn('npm', ['run', 'dev'], {
  stdio: 'inherit',
  shell: true,
});

// Manejar cierre
process.on('SIGINT', () => {
  console.log('\n\n👋 Cerrando servidores...');
  backend.kill();
  frontend.kill();
  process.exit(0);
});

process.on('SIGTERM', () => {
  backend.kill();
  frontend.kill();
  process.exit(0);
});
