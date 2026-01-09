#!/bin/bash

set -e

INSTALL_DIR="$(pwd)"
REPO_DIR="${INSTALL_DIR}/liboqs"
BUILD_DIR="${REPO_DIR}/build"


echo "Installing required dependencies..."
sudo apt update
sudo apt install -y astyle cmake gcc g++ ninja-build libssl-dev python3-pytest python3-pytest-xdist unzip xsltproc doxygen graphviz python3-yaml valgrind git

if [ ! -d "$REPO_DIR" ]; then
    echo "Cloning liboqs repository into $REPO_DIR..."
    git clone -b main https://github.com/open-quantum-safe/liboqs.git "$REPO_DIR"
else
    echo "liboqs repository already exists at $REPO_DIR."
fi

echo "Configuring the build..."
mkdir -p "$BUILD_DIR"
cd "$BUILD_DIR"

echo "Running cmake to configure the build..."
cmake -GNinja "$REPO_DIR"

echo "Building liboqs using Ninja..."
sudo ninja install

cd "$INSTALL_DIR"
echo "Running make all in the root directory..."
make all

echo "Installation complete."
