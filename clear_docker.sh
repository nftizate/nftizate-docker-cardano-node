# Parar contenedores
docker compose down -v || true

# Borrar contenedores parados
docker container prune -f

# Borrar imágenes no usadas
docker image prune -af

# Borrar volúmenes no usados (cuidado si tienes datos importantes)
docker volume prune -f

# Borrar cache de build (YA LO HAS HECHO)
docker builder prune -af
