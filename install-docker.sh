#!/bin/bash

set -euo pipefail

# -------- Helpers --------
confirm() {
    read -rp "$1 (y/n): " ans
    case "$ans" in
        [Yy]*) return 0 ;;
        *) return 1 ;;
    esac
}

separator() {
    echo "--------------------------------------------"
}

# -------- Start --------
separator
echo "Docker minimal installer (Engine + Compose)"
separator
echo

# ---- Detect existing Docker ----
echo "🔍 Comprobando instalaciones previas de Docker..."

OLD_PACKAGES=(
    docker
    docker.io
    docker-engine
    docker-ce
    docker-ce-cli
    docker-compose
    docker-compose-plugin
    containerd
    containerd.io
    runc
)

FOUND_PKGS=()
for pkg in "${OLD_PACKAGES[@]}"; do
    if dpkg -l | grep -q "^ii  $pkg"; then
        FOUND_PKGS+=("$pkg")
    fi
done

if [ "${#FOUND_PKGS[@]}" -gt 0 ]; then
    echo
    echo "⚠️ Se han detectado versiones previas de Docker:"
    for p in "${FOUND_PKGS[@]}"; do
        echo "  - $p"
    done
    echo
    echo "Estas versiones pueden causar conflictos."
    echo "La desinstalación NO borra tus imágenes ni contenedores."
    echo

    if confirm "¿Quieres desinstalar estas versiones antes de continuar?"; then
        echo "🧹 Eliminando versiones antiguas..."
        sudo apt remove -y "${FOUND_PKGS[@]}"
        sudo apt autoremove -y
    else
        echo "❌ Instalación cancelada para evitar conflictos"
        exit 1
    fi
else
    echo "✔ No se detectaron versiones conflictivas"
fi

# ---- Confirm install ----
echo
if ! confirm "¿Deseas instalar Docker oficial ahora?"; then
    echo "❌ Instalación cancelada por el usuario"
    exit 1
fi

# ---- Install dependencies ----
separator
echo "📦 Instalando dependencias mínimas..."
sudo apt update
sudo apt install -y ca-certificates curl gnupg lsb-release

# ---- Docker repo ----
separator
echo "🔑 Añadiendo repositorio oficial de Docker..."
sudo mkdir -p /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | \
    sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg

echo \
"deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] \
https://download.docker.com/linux/ubuntu \
$(lsb_release -cs) stable" | \
sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

sudo apt update

# ---- Install Docker minimal ----
separator
echo "🐳 Instalando Docker Engine y Compose plugin..."
sudo apt install -y docker-ce docker-ce-cli containerd.io docker-compose-plugin

# ---- Enable service ----
sudo systemctl enable docker
sudo systemctl start docker

echo "✔ Docker instalado correctamente"

# ---- User to docker group ----
CURRENT_USER=$(whoami)
echo
if confirm "¿Quieres añadir al usuario '$CURRENT_USER' al grupo docker (sin sudo)?"; then
    sudo groupadd docker 2>/dev/null || true
    sudo usermod -aG docker "$CURRENT_USER"
    echo "✔ Usuario añadido al grupo docker"
    echo "⚠️ Cierra sesión y vuelve a entrar para que tenga efecto"
else
    echo "ℹ️ El usuario NO fue añadido al grupo docker"
fi

separator
echo "🎉 Instalación finalizada"
echo "Prueba con: docker run hello-world"
separator
