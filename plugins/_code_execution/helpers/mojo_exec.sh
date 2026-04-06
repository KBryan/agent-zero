#!/bin/bash
# Mojo execution bridge script
# Receives Mojo code (base64 encoded as $1), writes to container, executes via pixi

set -e

CONTAINER="mojo-dev"
MOJO_PROJECT="/opt/mojo/mojo-test"
PIXI_PATH="/root/.pixi/bin"

# Receive base64-encoded Mojo code as first argument
ENCODED_CODE="$1"

if [ -z "$ENCODED_CODE" ]; then
    echo "Error: No Mojo code provided"
    exit 1
fi

# Check if container is running
if ! docker inspect -f '{{.State.Status}}' "$CONTAINER" 2>/dev/null | grep -q running; then
    echo "Error: Mojo container '$CONTAINER' is not running."
    echo "Start it with: docker start $CONTAINER"
    exit 1
fi

# Generate a unique filename to avoid collisions
FILE_ID="mojo_exec_$(date +%s)_$$"
MOJO_FILE="${MOJO_PROJECT}/${FILE_ID}.mojo"

# Write the code into the container (base64 decode inside container)
docker exec "$CONTAINER" bash -c "echo '$ENCODED_CODE' | base64 -d > $MOJO_FILE"

# Execute the Mojo code
docker exec "$CONTAINER" bash -c "export PATH=${PIXI_PATH}:\$PATH && cd ${MOJO_PROJECT} && pixi run mojo run ${MOJO_FILE} 2>&1"
EXIT_CODE=$?

# Cleanup the temp file
docker exec "$CONTAINER" rm -f "$MOJO_FILE" 2>/dev/null

exit $EXIT_CODE
