#!/usr/bin/env bash
set -euo pipefail

# ===============================
# Configuración
# ===============================
export COMPOSE_PROJECT_NAME=cdn-node-mainnet

echo "==============================================="
echo "🛑 Parando Cardano Mainnet (modo seguro)"
echo "Proyecto: ${COMPOSE_PROJECT_NAME}"
echo "==============================================="

# ===============================
# Ver contenedores del proyecto
# ===============================
echo
echo "📦 Contenedores actuales del proyecto:"
docker ps --filter "label=com.docker.compose.project=${COMPOSE_PROJECT_NAME}"

# ===============================
# Listar volúmenes y tamaños
# ===============================
echo
echo "💾 Volúmenes y tamaño en disco:"
for v in $(docker volume ls -q | grep "^${COMPOSE_PROJECT_NAME}_"); do
  SIZE=$(docker system df -v 2>/dev/null | awk -v vol="$v" '$1==vol {print $3}')
  echo " - $v : ${SIZE:-desconocido}"
done

# ===============================
# Parada segura (NO down)
# ===============================
echo
echo "⏹️  Deteniendo contenedores (docker compose stop)..."
docker compose stop

# ===============================
# Verificación final
# ===============================
echo
echo "🔍 Verificación: contenedores activos tras la parada"
docker ps --filter "label=com.docker.compose.project=${COMPOSE_PROJECT_NAME}"

echo
echo "✅ Parada completada con éxito"
echo "🔒 Volúmenes preservados (NO se ha usado docker compose down)"
echo "==============================================="
