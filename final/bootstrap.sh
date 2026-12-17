#!/usr/bin/env bash
set -euo pipefail

echo "IA462 Final Project - Reproducibility Setup"
echo "Checking required tools and files..."
if ! command -v docker >/dev/null 2>&1; then
    echo "ERROR: Docker is not installed."
    exit 1
fi

if ! docker info >/dev/null 2>&1; then
    echo "ERROR: Docker is not running or accessible."
    exit 1
fi
if ! command -v curl >/dev/null 2>&1; then
    echo "ERROR: curl is required."
    exit 1
fi

if [[ ! -f final/section3/Dockerfile ]]; then
    echo "ERROR: Dockerfile not found."
    exit 1
fi

if [[ ! -f final/section3/run-hardened.sh ]]; then
    echo "ERROR: Launch script not found."
    exit 1
fi
if [[ ! -f final/section3/seccomp/ia462-seccomp.json ]]; then
    echo "ERROR: Seccomp profile not found."
    exit 1
fi

chmod +x final/section3/run-hardened.sh

echo "All prerequisites and project files are present."
echo "You can now build and launch the hardened container."
