#!/bin/bash

set -e

# Yocto version
YOCTO_VERSION="yocto-6.0.5"
YOCTO_RELEASE="wrynose"

# Get workspace and layers directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
META_CUSTOM_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"
LAYERS_DIR="$(dirname "$META_CUSTOM_DIR")"

echo "SCRIPT_DIR      = $SCRIPT_DIR"
echo "META_CUSTOM_DIR = $META_CUSTOM_DIR"
echo "LAYERS_DIR      = $LAYERS_DIR"

WORKSPACE_DIR="$(dirname "$LAYERS_DIR")"
# Create shared cache directories
mkdir -p "$WORKSPACE_DIR/cache/downloads"
mkdir -p "$WORKSPACE_DIR/cache/sstate-cache"

echo "[INFO] Shared cache directories created."

echo "======================================"
echo " Yocto Project Environment Setup"
echo " Yocto Version: $YOCTO_VERSION"
echo " Yocto Release: $YOCTO_RELEASE"
echo "======================================"

# Check layers directory
if [ ! -d "$LAYERS_DIR" ]; then
    echo "ERROR: layers directory not found!"
    exit 1
fi

# Clone function
clone_layer()
{
    REPO_URL=$1
    BRANCH=$2
    DEST=$3

    if [ -d "$DEST" ]; then
        echo "[SKIP] $(basename "$DEST") already exists."
    else
        echo "[CLONE] $(basename "$DEST")"
        git clone -b "$BRANCH" "$REPO_URL" "$DEST"
    fi
}

# BitBake
clone_layer https://git.openembedded.org/bitbake \
    "$YOCTO_VERSION" "$LAYERS_DIR/bitbake"

# OpenEmbedded Core
clone_layer https://git.openembedded.org/openembedded-core \
    "$YOCTO_VERSION" "$LAYERS_DIR/openembedded-core"

# Meta Yocto
clone_layer https://git.yoctoproject.org/meta-yocto \
    "$YOCTO_VERSION" "$LAYERS_DIR/meta-yocto"

# Meta OpenEmbedded
clone_layer https://git.openembedded.org/meta-openembedded \
    "$YOCTO_RELEASE" "$LAYERS_DIR/meta-openembedded"

# Meta Raspberry Pi
clone_layer https://git.yoctoproject.org/meta-raspberrypi \
    "$YOCTO_RELEASE" "$LAYERS_DIR/meta-raspberrypi"

echo ""
echo "Yocto environment setup completed!"
echo "Layers directory: $LAYERS_DIR"
