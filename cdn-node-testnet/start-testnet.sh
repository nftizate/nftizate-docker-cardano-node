#!/usr/bin/env bash
set -euo pipefail

### CONFIGURACIÓN
PROJECT_NAME="cdn-node-testnet"
NODE_CONTAINER="cardano-node-testnet"
WAIT_SECONDS=30

<<<<<<< HEAD
=======
MODE="${1:-}"

>>>>>>> 32c4f25 (Mejoras en gestion contenedor sync/production. Mejoras en limitación de acceso a recursos. Añadir Ognios.)
echo "========================================"
echo " Cardano Testnet - START"
echo " Proyecto Docker: ${PROJECT_NAME}"
echo "========================================"

# Fijar nombre de proyecto (CLAVE para no perder volúmenes)
export COMPOSE_PROJECT_NAME="${PROJECT_NAME}"

<<<<<<< HEAD
=======
# -------------------------------
# Selección de modo
# -------------------------------
if [[ -z "${MODE}" ]]; then
  echo
  echo "🟡 No se indicó modo de arranque."
  echo "Selecciona el modo:"
  echo "  1) sync        (solo cardano-node)"
  echo "  2) production  (node + wallet + ogmios)"
  echo
  read -rp "👉 Opción [1/2]: " OPTION

  case "${OPTION}" in
    1) MODE="sync" ;;
    2) MODE="production" ;;
    *)
      echo "❌ Opción inválida"
      exit 1
      ;;
  esac
fi

if [[ "${MODE}" != "sync" && "${MODE}" != "production" ]]; then
  echo "❌ Modo inválido: ${MODE}"
  echo "   Usa: sync | production"
  exit 1
fi

echo
echo "🧭 Modo seleccionado: ${MODE}"

# -------------------------------
# Estado actual
# -------------------------------
>>>>>>> 32c4f25 (Mejoras en gestion contenedor sync/production. Mejoras en limitación de acceso a recursos. Añadir Ognios.)
echo
echo "📦 Volúmenes existentes para este proyecto:"
docker volume ls | grep "${PROJECT_NAME}" || {
  echo "⚠️  No se encontraron volúmenes para ${PROJECT_NAME}"
<<<<<<< HEAD
  echo "    (esto NO es un error, pero revísalo si no es la primera vez)"
=======
  echo "    (esto NO es un error si es la primera vez)"
>>>>>>> 32c4f25 (Mejoras en gestion contenedor sync/production. Mejoras en limitación de acceso a recursos. Añadir Ognios.)
}

echo
echo "🐳 Contenedores existentes:"
docker compose ps || true

<<<<<<< HEAD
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
=======
# -------------------------------
# Arranque con perfil
# -------------------------------
echo
echo "🚀 Arrancando servicios con perfil '${MODE}'..."
docker compose --profile "${MODE}" up -d

# -------------------------------
# Verificaciones solo para sync / node
# -------------------------------
if [[ "${MODE}" == "sync" || "${MODE}" == "production" ]]; then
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
fi

echo
echo "✅ Arranque completado correctamente (${MODE})"
echo "========================================"

>>>>>>> 32c4f25 (Mejoras en gestion contenedor sync/production. Mejoras en limitación de acceso a recursos. Añadir Ognios.)
