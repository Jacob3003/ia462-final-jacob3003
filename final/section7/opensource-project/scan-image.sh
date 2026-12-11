#!/usr/bin/env bash
set -euo pipefail

IMAGE="${1:-ia462-hardened-app:1.0}"
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
REPORT_DIR="${SCRIPT_DIR}/evidence"
REPORT_FILE="${REPORT_DIR}/trivy-scan.txt"

if ! command -v trivy >/dev/null 2>&1; then
    echo "Error: Trivy is not installed or is not in PATH." >&2
    exit 127
fi

if ! command -v docker >/dev/null 2>&1; then
    echo "Error: Docker is not installed or is not in PATH." >&2
    exit 127
fi

if ! docker image inspect "$IMAGE" >/dev/null 2>&1; then
    echo "Error: Docker image '$IMAGE' was not found locally." >&2
    echo "Build the image or supply an available image name." >&2
    exit 1
fi

mkdir -p "$REPORT_DIR"

echo "Scanning image: $IMAGE"
echo "Report destination: $REPORT_FILE"

trivy image \
    --scanners vuln \
    --severity HIGH,CRITICAL \
    --format table \
    --output "$REPORT_FILE" \
    "$IMAGE"

echo "Scan completed. Report saved to: $REPORT_FILE"
