# Predictlymarkets MVP

Plataforma de mercados de predicción diseñada para producir señales probabilísticas agregadas sobre eventos futuros relevantes (políticos, regulatorios y estratégicos).

## Características Principales

- **Mercados Binarios (YES/NO)**: Eventos con resultado mutuamente excluyente
- **Motor LMSR**: Automated Market Maker basado en Logarithmic Market Scoring Rule
- **Ledger Contable**: Todos los movimientos registrados con respaldo contable explícito
- **Pricing Endógeno**: El precio = probabilidad implícita, derivada de las operaciones
- **Resolución Objetiva**: Basada en fuentes de verdad verificables

## Arquitectura

```
┌─────────────────┐     ┌─────────────────┐     ┌─────────────────┐
│   Frontend      │────▶│   Backend API   │────▶│   SQLite DB     │
│   (React)       │     │   (Express)     │     │                 │
└─────────────────┘     └─────────────────┘     └─────────────────┘
                               │
                               ▼
                        ┌─────────────────┐
                        │   LMSR Engine   │
                        │   Ledger        │
                        └─────────────────┘
```

## Stack Tecnológico

- **Frontend**: React + TypeScript + Vite + Tailwind CSS + shadcn/ui
- **Backend**: Node.js + Express + TypeScript
- **Base de datos**: SQLite (better-sqlite3)
- **Motor de precios**: LMSR (Logarithmic Market Scoring Rule)

## Requisitos

- Node.js 20+
- npm 10+

## Instalación Rápida

```bash
# Clonar o descargar el proyecto
cd predictlymarkets

# Usar el script de inicio
./start.sh
```

## Instalación Manual

```bash
# Instalar dependencias
npm install

# Crear datos de prueba
npm run seed

# Iniciar en modo desarrollo (frontend + backend)
npm run dev:full
```

## Scripts Disponibles

| Script | Descripción |
|--------|-------------|
| `npm run dev` | Frontend en modo desarrollo (http://localhost:3000) |
| `npm run server` | Backend (http://localhost:3001) |
| `npm run server:dev` | Backend con hot reload |
| `npm run dev:full` | Frontend + Backend simultáneos |
| `npm run seed` | Crear datos de prueba |
| `npm run build` | Build de producción |

## Docker

```bash
# Producción
docker-compose up --build

# Desarrollo
docker-compose --profile dev up --build
```

## API Endpoints

### Mercados
- `GET /api/markets` - Listar mercados
- `POST /api/markets` - Crear mercado
- `GET /api/markets/:id` - Obtener mercado
- `GET /api/markets/:id/price` - Precio actual
- `POST /api/markets/:id/buy-yes` - Comprar YES
- `POST /api/markets/:id/buy-no` - Comprar NO
- `POST /api/markets/:id/sell-yes` - Vender YES
- `POST /api/markets/:id/sell-no` - Vender NO
- `POST /api/markets/:id/resolve` - Resolver mercado

### Usuarios
- `GET /api/users` - Listar usuarios
- `POST /api/users` - Crear usuario
- `GET /api/users/:id` - Obtener usuario
- `GET /api/users/:id/balance` - Balance
- `POST /api/users/:id/deposit` - Depositar
- `GET /api/users/:id/positions` - Posiciones
- `GET /api/users/:id/trades` - Trades

### Ledger
- `GET /api/ledger` - Todas las entradas
- `GET /api/ledger/verify` - Verificar balance
- `GET /api/ledger/metrics` - Métricas
- `GET /api/ledger/user/:userId` - Ledger de usuario
- `GET /api/ledger/market/:marketId` - Ledger de mercado

## Motor LMSR

El Logarithmic Market Scoring Rule garantiza:

- **Liquidez continua**: Siempre hay contraparte
- **Precios suaves**: Cambios graduales según las operaciones
- **Pérdida máxima acotada**: `b * ln(2)` donde `b` es el parámetro de liquidez

Fórmula del costo:
```
C(q) = b * ln(e^(q_yes/b) + e^(q_no/b))
```

Fórmula del precio de YES:
```
P(YES) = e^(q_yes/b) / (e^(q_yes/b) + e^(q_no/b))
```

## Principios del Sistema

1. **Pricing**: Precio = Probabilidad implícita
2. **Institucional**: Mecanismo de información, no juego
3. **Neutralidad**: El sistema no asume riesgo direccional
4. **Transparencia**: Ledger contable auditable
5. **Resolución objetiva**: Basada en fuentes verificables

## MVP Scope

### Incluido
- ✅ Creación de mercados
- ✅ Trading YES/NO
- ✅ Motor LMSR
- ✅ Ledger contable
- ✅ Resolución de eventos
- ✅ Frontend funcional
- ✅ Métricas básicas
- ✅ Docker + CI

### Excluido (post-MVP)
- ❌ Social features
- ❌ Gamificación
- ❌ Apalancamiento
- ❌ Derivados
- ❌ Market making humano
- ❌ KYC/Compliance avanzado

## Licencia

MIT
