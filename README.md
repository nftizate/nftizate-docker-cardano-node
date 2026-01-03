# nftizate-docker-cardano-node

**Docker** infrastructure to run **Cardano** nodes on **mainnet** and **testnet**,
together with **cardano-wallet**, in a reproducible and isolated way.

------------------------------------------------------------------------

## Versions used

- **cardano-node**: `10.5.3`  
  https://github.com/IntersectMBO/cardano-node/releases/tag/10.5.3

- **cardano-wallet**: `v2025-12-15`  
  https://github.com/cardano-foundation/cardano-wallet/releases/tag/v2025-12-15

------------------------------------------------------------------------

## Project structure

```text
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

## Project goals

- Run **Cardano** nodes using Docker
- Integrate **cardano-wallet**
- Clear separation between **mainnet** and **testnet**
- Reproducible and maintainable deployment

------------------------------------------------------------------------

## Requirements

- Ubuntu **24.04 LTS**
- Docker Engine v29 and Docker Compose v2.39.2
- Git

You can use the `install-docker.sh` script.

------------------------------------------------------------------------

## Installation

### Mainnet

<<<<<<< HEAD
```bash
cd cdn-node-mainnet
docker compose up -d
=======
First, synchronize the node using the sync profile:

```bash
cd cdn-node-mainnet
docker compose --profile sync up -d
```

When the node is fully synchronized, start the production profile:

```bash
cd cdn-node-mainnet
docker compose --profile production up -d
>>>>>>> 32c4f25 (Mejoras en gestion contenedor sync/production. Mejoras en limitación de acceso a recursos. Añadir Ognios.)
```

### Testnet

```bash
cd cdn-node-testnet
<<<<<<< HEAD
docker compose up -d
```

=======
docker compose --profile sync up -d
```

Once synchronized:

```bash
cd cdn-node-mainnet
docker compose --profile production up -d
```
>>>>>>> 32c4f25 (Mejoras en gestion contenedor sync/production. Mejoras en limitación de acceso a recursos. Añadir Ognios.)
------------------------------------------------------------------------

## ▶️ Start the node

### Mainnet
<<<<<<< HEAD
```bash
cd cdn-node-mainnet
./start-mainnet.sh
```

### Testnet
```bash
cd cdn-node-testnet
./start-testnet.sh
=======

First, synchronize the node using the sync profile:

```bash
cd cdn-node-mainnet
docker compose --profile sync up -d
```

When the node is fully synchronized, start the production profile:

```bash
cd cdn-node-mainnet
docker compose --profile production up -d
```

### Testnet

```bash
cd cdn-node-testnet
docker compose --profile sync up -d
```

Once synchronized:

```bash
cd cdn-node-mainnet
docker compose --profile production up -d
>>>>>>> 32c4f25 (Mejoras en gestion contenedor sync/production. Mejoras en limitación de acceso a recursos. Añadir Ognios.)
```

------------------------------------------------------------------------

## 🛑 Stop the node (safe mode)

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

## ▶️ Node backup

Creates `tar.gz` archives of Docker volumes so they can be reused on
other machines with an already synchronized node.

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

------------------------------------------------------------------------

## ▶️ Restore a synchronized node

Allows restoring previously created `tar.gz` backups of volumes on
another machine.

### Mainnet

Create EMPTY volumes (manual and clean)

```bash
docker volume create cdn-node-mainnet_db-mainnet
docker volume create cdn-node-mainnet_node-ipc
docker volume create cdn-node-mainnet_wallet-data-mainnet
docker volume create cdn-node-mainnet_cardano-config
```

Then:

```bash
cd cdn-node-mainnet
./restore-backup-mainnet.sh
```

### Testnet

Create EMPTY volumes (manual and clean)

```bash
docker volume create cdn-node-testnet_db-testnet
docker volume create cdn-node-testnet_node-ipc
docker volume create cdn-node-testnet_wallet-data-testnet
docker volume create cdn-node-testnet_cardano-config
```

Then:

```bash
cd cdn-node-testnet
./restore-backup-testnet.sh
```

------------------------------------------------------------------------

## Useful commands

### Stop containers

<<<<<<< HEAD
```bash
docker stop cardano-wallet cardano-node
=======
Change network testnet/mainnet

```bash
docker stop cardano-wallet-network cardano-node-network ogmios-network
>>>>>>> 32c4f25 (Mejoras en gestion contenedor sync/production. Mejoras en limitación de acceso a recursos. Añadir Ognios.)
docker compose down
```

### Remove everything (node + wallet)

```bash
docker volume prune -f
docker rmi <IMAGE_ID>
```

### Remove only Cardano databases

<<<<<<< HEAD
```bash
docker volume rm db-testnet db-mainnet wallet-data
=======
Change network testnet/mainnet

```bash
docker cdn-node-mainnet_db-mainnet cdn-node-mainnet_wallet-data-mainnet
>>>>>>> 32c4f25 (Mejoras en gestion contenedor sync/production. Mejoras en limitación de acceso a recursos. Añadir Ognios.)
```

### List volumes

```bash
docker volume ls
```

### Start services

```bash
docker compose up -d --build
```

### Check status

```bash
docker ps
docker ps -a
```

### Logs

```bash
docker logs -f cardano-node-mainnet
docker logs -f cardano-node-testnet
docker logs -f cardano-wallet-mainnet
docker logs -f cardano-wallet-testnet
```

### Open node shell

```bash
docker exec -it cardano-node-xxx bash
```

### Check IPC socket

```bash
docker exec -it cardano-node ls -l /ipc
```

### Sync status

<<<<<<< HEAD
**Testnet**

```bash
docker exec -it cardano-node-testnet cardano-cli query tip --testnet-magic 1
```
=======
>>>>>>> 32c4f25 (Mejoras en gestion contenedor sync/production. Mejoras en limitación de acceso a recursos. Añadir Ognios.)

**Mainnet**

```bash
docker exec -it cardano-node-mainnet cardano-cli query tip --mainnet
```

<<<<<<< HEAD
=======
**Testnet**

```bash
docker exec -it cardano-node-testnet cardano-cli query tip --testnet-magic 1
```

>>>>>>> 32c4f25 (Mejoras en gestion contenedor sync/production. Mejoras en limitación de acceso a recursos. Añadir Ognios.)
------------------------------------------------------------------------

## License

MIT (except official Cardano binaries and configurations).