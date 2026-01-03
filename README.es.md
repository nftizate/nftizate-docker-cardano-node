# nftizate-docker-cardano-node

<<<<<<< HEAD
Infraestructura **Docker** para ejecutar nodos **Cardano** en
**mainnet** y **testnet**, junto con **cardano-wallet**, de forma
reproducible y aislada.
=======
Infraestructura **Docker** para ejecutar nodos **Cardano** en **mainnet** y **testnet**, junto con **cardano-wallet**, de forma reproducible y aislada.
>>>>>>> 32c4f25 (Mejoras en gestion contenedor sync/production. Mejoras en limitación de acceso a recursos. Añadir Ognios.)

------------------------------------------------------------------------

## Versiones utilizadas

<<<<<<< HEAD
-   **cardano-node**: `10.5.3`\
    https://github.com/IntersectMBO/cardano-node/releases/tag/10.5.3

-   **cardano-wallet**: `v2025-12-15`\
    https://github.com/cardano-foundation/cardano-wallet/releases/tag/v2025-12-15
=======
- **cardano-node**: `10.5.3` https://github.com/IntersectMBO/cardano-node/releases/tag/10.5.3
- **cardano-wallet**: `v2025-12-15` https://github.com/cardano-foundation/cardano-wallet/releases/tag/v2025-12-15
>>>>>>> 32c4f25 (Mejoras en gestion contenedor sync/production. Mejoras en limitación de acceso a recursos. Añadir Ognios.)

------------------------------------------------------------------------

## Estructura del proyecto

<<<<<<< HEAD
``` text
=======
```text
>>>>>>> 32c4f25 (Mejoras en gestion contenedor sync/production. Mejoras en limitación de acceso a recursos. Añadir Ognios.)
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
<<<<<<< HEAD

=======
>>>>>>> 32c4f25 (Mejoras en gestion contenedor sync/production. Mejoras en limitación de acceso a recursos. Añadir Ognios.)
```

------------------------------------------------------------------------

<<<<<<< HEAD
## Objetivo del proyecto

-   Ejecutar nodos **Cardano** usando Docker
-   Integrar **cardano-wallet**
-   Separación clara entre **mainnet** y **testnet**
-   Despliegue reproducible y mantenible
=======
## Objetivos del proyecto

- Ejecutar nodos **Cardano** usando Docker
- Integrar **cardano-wallet**
- Separación clara entre **mainnet** y **testnet**
- Despliegue reproducible y mantenible
>>>>>>> 32c4f25 (Mejoras en gestion contenedor sync/production. Mejoras en limitación de acceso a recursos. Añadir Ognios.)

------------------------------------------------------------------------

## Requisitos

<<<<<<< HEAD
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
=======
- Ubuntu **24.04 LTS**
- Docker Engine v29 y Docker Compose v2.39.2
- Git

Puedes usar el script `install-docker.sh`.

------------------------------------------------------------------------

## Instalación

### Mainnet

Primero, sincroniza el nodo usando el perfil de sincronización:

```bash
cd cdn-node-mainnet
docker compose --profile sync up -d
```

Cuando el nodo esté completamente sincronizado, inicia el perfil de producción:

```bash
cd cdn-node-mainnet
docker compose --profile production up -d
>>>>>>> 32c4f25 (Mejoras en gestion contenedor sync/production. Mejoras en limitación de acceso a recursos. Añadir Ognios.)
```

### Testnet

<<<<<<< HEAD
``` bash
cd cdn-node-testnet
docker compose up -d
=======
```bash
cd cdn-node-testnet
docker compose --profile sync up -d
```

Una vez sincronizado:

```bash
cd cdn-node-testnet
docker compose --profile production up -d
>>>>>>> 32c4f25 (Mejoras en gestion contenedor sync/production. Mejoras en limitación de acceso a recursos. Añadir Ognios.)
```

------------------------------------------------------------------------

<<<<<<< HEAD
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
=======
## ▶️ Iniciar el nodo

### Mainnet

Primero, sincroniza el nodo usando el perfil de sincronización:

```bash
cd cdn-node-mainnet
docker compose --profile sync up -d
```

Cuando el nodo esté completamente sincronizado, inicia el perfil de producción:

```bash
cd cdn-node-mainnet
docker compose --profile production up -d
```

### Testnet

```bash
cd cdn-node-testnet
docker compose --profile sync up -d
```

Una vez sincronizado:

```bash
cd cdn-node-testnet
docker compose --profile production up -d
>>>>>>> 32c4f25 (Mejoras en gestion contenedor sync/production. Mejoras en limitación de acceso a recursos. Añadir Ognios.)
```

------------------------------------------------------------------------

<<<<<<< HEAD
## 🛑 Parar el nodo (modo seguro)

### Mainnet
=======
## 🛑 Detener el nodo (modo seguro)

### Mainnet

>>>>>>> 32c4f25 (Mejoras en gestion contenedor sync/production. Mejoras en limitación de acceso a recursos. Añadir Ognios.)
```bash
cd cdn-node-mainnet
./stop-mainnet.sh
```

### Testnet
<<<<<<< HEAD
=======

>>>>>>> 32c4f25 (Mejoras en gestion contenedor sync/production. Mejoras en limitación de acceso a recursos. Añadir Ognios.)
```bash
cd cdn-node-testnet
./stop-testnet.sh
```

------------------------------------------------------------------------

<<<<<<< HEAD
## ▶️ Backup del nodo

Permite hacer tar.gz de los volumenes para exportarlos ya sincronicados a otras máquinas

### Mainnet
=======
## 💾 Copia de seguridad del nodo

Crea archivos `tar.gz` de los volúmenes de Docker para que puedan ser reutilizados en otras máquinas con un nodo ya sincronizado.

### Mainnet

>>>>>>> 32c4f25 (Mejoras en gestion contenedor sync/production. Mejoras en limitación de acceso a recursos. Añadir Ognios.)
```bash
cd cdn-node-mainnet
./backup-mainnet.sh
```

### Testnet
<<<<<<< HEAD
=======

>>>>>>> 32c4f25 (Mejoras en gestion contenedor sync/production. Mejoras en limitación de acceso a recursos. Añadir Ognios.)
```bash
cd cdn-node-testnet
./backup-testnet.sh
```

<<<<<<< HEAD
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
=======
------------------------------------------------------------------------

## 📥 Restaurar un nodo sincronizado

Permite restaurar copias de seguridad `tar.gz` de volúmenes creadas previamente en otra máquina.

### Mainnet

Crear volúmenes VACÍOS (manual y limpio):

```bash
docker volume create cdn-node-mainnet_db-mainnet
docker volume create cdn-node-mainnet_node-ipc
docker volume create cdn-node-mainnet_wallet-data-mainnet
docker volume create cdn-node-mainnet_cardano-config
```

Luego:

```bash
cd cdn-node-mainnet
./restore-backup-mainnet.sh
>>>>>>> 32c4f25 (Mejoras en gestion contenedor sync/production. Mejoras en limitación de acceso a recursos. Añadir Ognios.)
```

### Testnet

<<<<<<< HEAD
Crear volúmenes VACÍOS (manual y limpio)
=======
Crear volúmenes VACÍOS (manual y limpio):
>>>>>>> 32c4f25 (Mejoras en gestion contenedor sync/production. Mejoras en limitación de acceso a recursos. Añadir Ognios.)

```bash
docker volume create cdn-node-testnet_db-testnet
docker volume create cdn-node-testnet_node-ipc
docker volume create cdn-node-testnet_wallet-data-testnet
docker volume create cdn-node-testnet_cardano-config
```

<<<<<<< HEAD
Para luego:

```bash
cd cdn-node-testnet
./backup-testnet.sh
=======
Luego:

```bash
cd cdn-node-testnet
./restore-backup-testnet.sh
>>>>>>> 32c4f25 (Mejoras en gestion contenedor sync/production. Mejoras en limitación de acceso a recursos. Añadir Ognios.)
```

------------------------------------------------------------------------

## Comandos útiles

<<<<<<< HEAD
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
=======
### Detener contenedores

Cambiar red testnet/mainnet:

```bash
docker stop cardano-wallet-network cardano-node-network ogmios-network
docker compose down
```

### Eliminar todo (nodo + wallet)

```bash
docker volume prune -f
docker rmi
```

### Eliminar solo las bases de datos de Cardano

Cambiar red testnet/mainnet:

```bash
docker volume rm cdn-node-mainnet_db-mainnet cdn-node-mainnet_wallet-data-mainnet
>>>>>>> 32c4f25 (Mejoras en gestion contenedor sync/production. Mejoras en limitación de acceso a recursos. Añadir Ognios.)
```

### Listar volúmenes

<<<<<<< HEAD
``` bash
docker volume ls
```

### Arrancar servicios

``` bash
docker compose up -d --build
```

### Verificar estado

``` bash
=======
```bash
docker volume ls
```

### Iniciar servicios

```bash
docker compose up -d --build
```

### Comprobar estado

```bash
>>>>>>> 32c4f25 (Mejoras en gestion contenedor sync/production. Mejoras en limitación de acceso a recursos. Añadir Ognios.)
docker ps
docker ps -a
```

### Logs

<<<<<<< HEAD
``` bash
=======
```bash
>>>>>>> 32c4f25 (Mejoras en gestion contenedor sync/production. Mejoras en limitación de acceso a recursos. Añadir Ognios.)
docker logs -f cardano-node-mainnet
docker logs -f cardano-node-testnet
docker logs -f cardano-wallet-mainnet
docker logs -f cardano-wallet-testnet
```

<<<<<<< HEAD
### Abrir la consola console
=======
### Abrir shell del nodo
>>>>>>> 32c4f25 (Mejoras en gestion contenedor sync/production. Mejoras en limitación de acceso a recursos. Añadir Ognios.)

```bash
docker exec -it cardano-node-xxx bash
```

### Verificar socket IPC

<<<<<<< HEAD
``` bash
docker exec -it cardano-node ls -l /ipc
=======
```bash
docker exec -it cardano-node-xxx ls -l /ipc
>>>>>>> 32c4f25 (Mejoras en gestion contenedor sync/production. Mejoras en limitación de acceso a recursos. Añadir Ognios.)
```

### Estado de sincronización

<<<<<<< HEAD
**Testnet**

``` bash
docker exec -it cardano-node-testnet cardano-cli query tip --testnet-magic 1
```

**Mainnet**

``` bash
docker exec -it cardano-node-mainnet cardano-cli query tip --mainnet
```

=======
**Mainnet**

```bash
docker exec -it cardano-node-mainnet cardano-cli query tip --mainnet
```

**Testnet**

```bash
docker exec -it cardano-node-testnet cardano-cli query tip --testnet-magic 1
```

>>>>>>> 32c4f25 (Mejoras en gestion contenedor sync/production. Mejoras en limitación de acceso a recursos. Añadir Ognios.)
------------------------------------------------------------------------

## Licencia

<<<<<<< HEAD
MIT (excepto binarios y configuraciones oficiales de Cardano).


=======
MIT (excepto los binarios oficiales de Cardano y configuraciones).
>>>>>>> 32c4f25 (Mejoras en gestion contenedor sync/production. Mejoras en limitación de acceso a recursos. Añadir Ognios.)
