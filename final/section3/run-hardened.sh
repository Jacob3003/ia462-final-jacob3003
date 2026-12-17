#!/usr/bin/env bash
set -euo pipefail

IMAGE="${IMAGE:-ia462-final:reproduce}"
CONTAINER_NAME="ia462-hardened"

# Remove an earlier instance, if present.
docker rm -f "$CONTAINER_NAME" >/dev/null 2>&1 || true

# Start the container with restricted privileges.
docker run -d \
  --name "$CONTAINER_NAME" \
  --publish 8082:8080 \
  --read-only \
  --tmpfs /tmp:rw,noexec,nosuid,size=16m \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --security-opt seccomp="$(pwd)/final/section3/seccomp/ia462-seccomp.json" \
  "$IMAGE"

echo "Waiting for the application health endpoint..."

for attempt in $(seq 1 20); do
  if curl --fail --silent http://127.0.0.1:8082/healthz; then
    echo
    echo "Container is running successfully."
    echo "Application: http://127.0.0.1:8082/"
    exit 0
  fi
  sleep 2
done

echo "Health check failed. Container logs:"
docker logs "$CONTAINER_NAME"
exit 1
