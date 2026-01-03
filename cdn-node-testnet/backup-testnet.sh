#!/usr/bin/env bash
set -euo pipefail

PROJECT_NAME="cdn-node-testnet"
BACKUP_DIR="$(pwd)/backups"
TIMESTAMP="$(date +%Y%m%d-%H%M%S)"

NODE_CONTAINER="cardano-node-testnet"
WALLET_CONTAINER="cardano-wallet-testnet"

mkdir -p "$BACKUP_DIR"

echo "🔍 Verificando que los contenedores estén parados..."
check_container_stopped () {
  CONTAINER_NAME="$1"

  if docker ps --format '{{.Names}}' | grep -q "^${CONTAINER_NAME}$"; then
    echo "❌ ERROR: El contenedor ${CONTAINER_NAME} está en ejecución"
    exit 1
  fi

  echo "✅ ${CONTAINER_NAME} está parado"
}

check_container_stopped "$NODE_CONTAINER"
check_container_stopped "$WALLET_CONTAINER"

echo
echo "📦 Iniciando backup TESTNET..."
echo

VOLUMES=(
  "${PROJECT_NAME}_db-testnet"
  "${PROJECT_NAME}_node-ipc"
  "${PROJECT_NAME}_wallet-data-testnet"
  "${PROJECT_NAME}_cardano-config"
)

for VOLUME in "${VOLUMES[@]}"; do
  echo "➡️  Backup volumen: $VOLUME"

  docker run --rm \
    -v ${VOLUME}:/volume:ro \
    -v ${BACKUP_DIR}:/backup \
    alpine \
    tar czf /backup/${VOLUME}-${TIMESTAMP}.tar.gz -C /volume .

  echo "✅ $VOLUME respaldado"
  echo
done

echo "🎉 Backup TESTNET completado correctamente"
ls -lh "$BACKUP_DIR"
