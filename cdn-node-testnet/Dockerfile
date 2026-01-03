FROM debian:bookworm-slim

LABEL org.opencontainers.image.title="cardano-node"
LABEL org.opencontainers.image.version="10.5.3"

ENV CARDANO_VERSION=10.5.3
ENV CARDANO_TAR=cardano-node-${CARDANO_VERSION}-linux.tar.gz

# Dependencias mínimas
RUN apt-get update && apt-get install -y \
    ca-certificates \
    libssl-dev \
    libgmp-dev \
    curl \
    procps \
    tar \
 && rm -rf /var/lib/apt/lists/*

# Directorios
RUN mkdir -p \
    /opt/cardano/bin \
    /opt/cardano/config \
    /opt/cardano/db-testnet \
    /ipc

# Descargar, extraer y validar contenido
RUN set -eux; \
    curl -L \
      https://github.com/IntersectMBO/cardano-node/releases/download/${CARDANO_VERSION}/${CARDANO_TAR} \
      -o /tmp/cardano.tar.gz; \
    \
    tar -xzf /tmp/cardano.tar.gz -C /tmp; \
    \
    # Copiar binarios
    find /tmp -type f -name cardano-node -exec cp {} /opt/cardano/bin/ \;; \
    find /tmp -type f -name cardano-cli  -exec cp {} /opt/cardano/bin/ \;; \
    \
    # Localizar configuración PREPROD (path REAL)
    PREPROD_DIR="$(find /tmp -type d -path '*/share/preprod' | head -n 1)"; \
    echo "Using PREPROD_DIR=${PREPROD_DIR}"; \
    \
    # Fallar si no existe
    [ -d "${PREPROD_DIR}" ]; \
    \
    # Copiar configuración SIN subcarpeta preprod
    cp -r "${PREPROD_DIR}/." /opt/cardano/config; \
    \
    # Validaciones críticas
    test -f /opt/cardano/config/config.json; \
    test -f /opt/cardano/config/topology.json; \
    \
    chmod +x /opt/cardano/bin/*; \
    rm -rf /tmp/*

ENV PATH="/opt/cardano/bin:${PATH}"
ENV CARDANO_NODE_SOCKET_PATH=/ipc/node.socket

WORKDIR /opt/cardano

ENTRYPOINT ["/opt/cardano/bin/cardano-node"]
