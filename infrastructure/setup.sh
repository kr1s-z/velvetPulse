#!/usr/bin/env bash
set -euo pipefail

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

info()  { echo -e "${GREEN}[INFO]${NC} $*"; }
warn()  { echo -e "${YELLOW}[WARN]${NC} $*"; }
error() { echo -e "${RED}[ERROR]${NC} $*"; exit 1; }

OS="$(uname -s)"

command_exists() { command -v "$1" &>/dev/null; }

install_mac() {
    if ! command_exists brew; then
        error "Homebrew is required on macOS. Install it from https://brew.sh"
    fi

    local tools=("minikube" "helm" "tilt" "kubectl")
    for tool in "${tools[@]}"; do
        if command_exists "$tool"; then
            info "$tool is already installed: $($tool version --short 2>/dev/null || $tool version 2>/dev/null | head -1)"
        else
            info "Installing $tool via Homebrew..."
            brew install "$tool"
        fi
    done
}

install_linux() {
    local arch
    arch="$(uname -m)"
    case "$arch" in
        x86_64) arch="amd64" ;;
        aarch64) arch="arm64" ;;
        *) error "Unsupported architecture: $arch" ;;
    esac

    if ! command_exists kubectl; then
        info "Installing kubectl..."
        local kubectl_version
        kubectl_version="$(curl -sL https://dl.k8s.io/release/stable.txt)"
        curl -sLO "https://dl.k8s.io/release/${kubectl_version}/bin/linux/${arch}/kubectl"
        chmod +x kubectl
        sudo mv kubectl /usr/local/bin/
    else
        info "kubectl is already installed"
    fi

    if ! command_exists minikube; then
        info "Installing minikube..."
        curl -sLO "https://storage.googleapis.com/minikube/releases/latest/minikube-linux-${arch}"
        chmod +x "minikube-linux-${arch}"
        sudo mv "minikube-linux-${arch}" /usr/local/bin/minikube
    else
        info "minikube is already installed"
    fi

    if ! command_exists helm; then
        info "Installing Helm..."
        curl -fsSL https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 | bash
    else
        info "Helm is already installed"
    fi

    if ! command_exists tilt; then
        info "Installing Tilt..."
        curl -fsSL https://raw.githubusercontent.com/tilt-dev/tilt/master/scripts/install.sh | bash
    else
        info "Tilt is already installed"
    fi
}

# --- Main ---

info "VelvetPulse Infrastructure Setup"
info "Detected OS: $OS"
echo ""

case "$OS" in
    Darwin) install_mac ;;
    Linux)  install_linux ;;
    *)      error "Unsupported OS: $OS" ;;
esac

echo ""
info "All tools installed. Starting minikube..."

if minikube status &>/dev/null; then
    info "minikube is already running"
else
    info "Starting minikube with Docker driver..."
    minikube start --driver=docker
fi

info "Enabling ingress addon..."
minikube addons enable ingress

echo ""
echo "=============================================="
echo "  VelvetPulse Infrastructure Ready!"
echo "=============================================="
echo ""
echo "  To start the development environment:"
echo "    cd infrastructure && tilt up"
echo ""
echo "  Services via ingress (*.lvh.me:8080):"
echo "    Admin:      http://admin.lvh.me:8080"
echo "    User:       http://user.lvh.me:8080"
echo "    Backend:    http://backend.lvh.me:8080"
echo ""
echo "  Direct port-forwards (via Tilt):"
echo "    Admin:      http://localhost:5173"
echo "    User:       http://localhost:5174"
echo "    Backend:    http://localhost:3000"
echo "    Classifier: http://localhost:8000"
echo ""
echo "  Useful commands:"
echo "    tilt up          - start dev environment"
echo "    tilt down        - stop dev environment"
echo "    minikube stop    - stop minikube cluster"
echo "    minikube delete  - remove minikube cluster"
echo ""
