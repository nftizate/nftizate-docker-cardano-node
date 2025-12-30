# nftizate-docker-cardano-node

Infraestructura **Docker** para ejecutar nodos **Cardano** en
**mainnet** y **testnet**, junto con **cardano-wallet**, de forma
reproducible y aislada.

------------------------------------------------------------------------

## Versiones utilizadas

-   **cardano-node**: `10.5.3`\
    https://github.com/IntersectMBO/cardano-node/releases/tag/10.5.3

-   **cardano-wallet**: `v2025-12-15`\
    https://github.com/cardano-foundation/cardano-wallet/releases/tag/v2025-12-15

------------------------------------------------------------------------

## Estructura del proyecto

``` text
nftizate-docker-cardano-node/
├── cdn-node-mainnet/
│   ├── Dockerfile
│   ├── docker-compose.yml
│   ├── start-mainnet.sh
│   ├── stop-mainnet.sh
│   ├── backup-mainnet.sh
│   ├── restore-backup-mainnet.sh
│   └── backups/
│
├── cdn-node-testnet/
│   ├── Dockerfile
│   ├── docker-compose.yml
│   ├── start-testnet.sh
│   ├── stop-testnet.sh
│   ├── backup-testnet.sh
│   ├── restore-backup-testnet.sh
│   └── backups/
│
├── docker_commands.txt
├── docker_commands.es.txt
├── install-docker.sh
├── README.md
└── README.es.md

```

------------------------------------------------------------------------

## Objetivo del proyecto

-   Ejecutar nodos **Cardano** usando Docker
-   Integrar **cardano-wallet**
-   Separación clara entre **mainnet** y **testnet**
-   Despliegue reproducible y mantenible

------------------------------------------------------------------------

## Requisitos

-   Ubuntu **24.04 LTS**
-   Docker Engine v29 y Docker Compose v2.39.2
-   Git

Puedes usar install-docker.sh

------------------------------------------------------------------------

## Instalacion

### Mainnet

``` bash
cd cdn-node-mainnet
docker compose up -d
```

### Testnet

``` bash
cd cdn-node-testnet
docker compose up -d
```

------------------------------------------------------------------------

## ▶️ Arrancar el nodo

### Mainnet
```bash
cd cdn-node-mainnet
./start-mainnet.sh
```

### Testnet
```bash
cd cdn-node-testnet
./start-testnet.sh
```

------------------------------------------------------------------------

## 🛑 Parar el nodo (modo seguro)

### Mainnet
```bash
cd cdn-node-mainnet
./stop-mainnet.sh
```

### Testnet
```bash
cd cdn-node-testnet
./stop-testnet.sh
```

------------------------------------------------------------------------

## ▶️ Backup del nodo

Permite hacer tar.gz de los volumenes para exportarlos ya sincronicados a otras máquinas

### Mainnet
```bash
cd cdn-node-mainnet
./backup-mainnet.sh
```

### Testnet
```bash
cd cdn-node-testnet
./backup-testnet.sh
```

-----------------------------------------------------------------------

## ▶️ Restire del nodo sincronizado

Permite restaurar tar.gz de los volumenes ya sincronicados en otra máquina

### Mainnet

Crear volúmenes VACÍOS (manual y limpio)

```bash
docker volume create cdn-node-mainnet_db-testnet
docker volume create cdn-node-mainnet_node-ipc
docker volume create cdn-node-mainnet_wallet-data-testnet
docker volume create cdn-node-mainnet_cardano-config
```

Para luego:

```bash
cd cdn-node-mainnet
./backup-mainnet.sh
```

### Testnet

Crear volúmenes VACÍOS (manual y limpio)

```bash
docker volume create cdn-node-testnet_db-testnet
docker volume create cdn-node-testnet_node-ipc
docker volume create cdn-node-testnet_wallet-data-testnet
docker volume create cdn-node-testnet_cardano-config
```

Para luego:

```bash
cd cdn-node-testnet
./backup-testnet.sh
```

------------------------------------------------------------------------

## Comandos útiles

### Parar contenedores

``` bash
docker stop cardano-wallet cardano-node
docker compose down
```

### Borrar todo (node + wallet)

``` bash
docker volume prune -f
docker rmi <IMAGE_ID>
```

### Borrar solo bases de datos de Cardano

``` bash
docker volume rm db-testnet db-mainnet wallet-data
```

### Listar volúmenes

``` bash
docker volume ls
```

### Arrancar servicios

``` bash
docker compose up -d --build
```

### Verificar estado

``` bash
docker ps
docker ps -a
```

### Logs

``` bash
docker logs -f cardano-node-mainnet
docker logs -f cardano-node-testnet
docker logs -f cardano-wallet-mainnet
docker logs -f cardano-wallet-testnet
```

### Abrir la consola console

```bash
docker exec -it cardano-node-xxx bash
```

### Verificar socket IPC

``` bash
docker exec -it cardano-node ls -l /ipc
```

### Estado de sincronización

**Testnet**

``` bash
docker exec -it cardano-node-testnet cardano-cli query tip --testnet-magic 1
```

**Mainnet**

``` bash
docker exec -it cardano-node-mainnet cardano-cli query tip --mainnet
```

------------------------------------------------------------------------

## Licencia

MIT (excepto binarios y configuraciones oficiales de Cardano).


