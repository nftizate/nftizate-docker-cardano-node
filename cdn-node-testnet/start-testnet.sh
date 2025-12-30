#!/usr/bin/env bash
set -euo pipefail

### CONFIGURACIÓN
PROJECT_NAME="cdn-node-testnet"
NODE_CONTAINER="cardano-node-testnet"
WAIT_SECONDS=40

echo "========================================"
echo " Cardano Testnet - START"
echo " Proyecto Docker: ${PROJECT_NAME}"
echo "========================================"

# Fijar nombre de proyecto (CLAVE para no perder volúmenes)
export COMPOSE_PROJECT_NAME="${PROJECT_NAME}"

echo
echo "📦 Volúmenes existentes para este proyecto:"
docker volume ls | grep "${PROJECT_NAME}" || {
  echo "⚠️  No se encontraron volúmenes para ${PROJECT_NAME}"
  echo "    (esto NO es un error, pero revísalo si no es la primera vez)"
}

echo
echo "🐳 Contenedores existentes:"
docker compose ps || true

echo
echo "🚀 Arrancando servicios (docker compose up -d)..."
docker compose up -d

echo
echo "⏳ Esperando ${WAIT_SECONDS}s para que el nodo levante socket..."
sleep "${WAIT_SECONDS}"

echo
echo "🔌 Comprobando socket IPC dentro del contenedor:"
docker exec -it "${NODE_CONTAINER}" ls -l /ipc || {
  echo "❌ Error accediendo al socket IPC"
  exit 1
}

echo
echo "📡 Consultando estado del nodo (cardano-cli query tip)..."
docker exec -it "${NODE_CONTAINER}" \
  cardano-cli query tip --testnet-magic 1 || {
    echo "❌ El nodo no respondió correctamente"
    exit 1
  }

echo
echo "✅ Nodo Cardano Testnet arrancado correctamente"
echo "========================================"
