#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(pwd)"
BACKUP_DIR="$PROJECT_DIR/backups"

PROJECT_NAME="cdn-node-mainnet"
export COMPOSE_PROJECT_NAME="${PROJECT_NAME}"

NODE_DB_VOLUME="${PROJECT_NAME}_db-mainnet"
NODE_IPC_VOLUME="${PROJECT_NAME}_node-ipc"
WALLET_VOLUME="${PROJECT_NAME}_wallet-data-mainnet"
CONFIG_VOLUME="${PROJECT_NAME}_cardano-config"

# Mainnet DB es grande: mínimo 10 GB
#MIN_DB_BACKUP_MB=10240

MIN_DB_BACKUP_MB=1
###############################
# FUNCIONES
###############################
latest_backup () {
  ls -1 "${BACKUP_DIR}/${1}-"*.tar.gz 2>/dev/null | sort | tail -n 1
}

restore_volume () {
  VOLUME_NAME="$1"
  BACKUP_FILE="$2"

  if [ -z "$BACKUP_FILE" ]; then
    echo "❌ ERROR: No se encontró backup para $VOLUME_NAME"
    exit 1
  fi

  SIZE_MB=$(du -m "$BACKUP_FILE" | awk '{print $1}')
  if [[ "$VOLUME_NAME" == *db-mainnet ]] && [ "$SIZE_MB" -lt "$MIN_DB_BACKUP_MB" ]; then
    echo "❌ ERROR: Backup DB MAINNET demasiado pequeño (${SIZE_MB}MB)"
    exit 1
  fi

  echo "♻️ Restaurando $VOLUME_NAME desde $(basename "$BACKUP_FILE")"

  docker volume rm "$VOLUME_NAME" >/dev/null 2>&1 || true
  docker volume create "$VOLUME_NAME" >/dev/null

  docker run --rm \
    -v ${VOLUME_NAME}:/data \
    -v ${BACKUP_DIR}:/backup \
    alpine \
    tar xzf "/backup/$(basename "$BACKUP_FILE")" -C /data
}

echo "🛑 Parando contenedores..."
docker compose down || true

restore_volume "$NODE_DB_VOLUME"  "$(latest_backup "$NODE_DB_VOLUME")"
restore_volume "$NODE_IPC_VOLUME" "$(latest_backup "$NODE_IPC_VOLUME")"
restore_volume "$WALLET_VOLUME"   "$(latest_backup "$WALLET_VOLUME")"
restore_volume "$CONFIG_VOLUME"   "$(latest_backup "$CONFIG_VOLUME")"

echo "▶️ Arrancando contenedores..."
docker compose up -d

echo "✅ Restauración MAINNET completada correctamente"


echo "🎉 Backup MAINNET completado correctamente"
ls -lh "$BACKUP_DIR"
