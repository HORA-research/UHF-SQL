#!/bin/bash
# Wrapper to run the DB2 CLI inside a Docker container.
# Used when DB2 runs in Docker (e.g: on macOS).
#
# Requirements: bash, docker, a running Db2 container.
# The container name defaults to "db2server", override it with DB2_CONTAINER_NAME.

CONTAINER_NAME="${DB2_CONTAINER_NAME:-db2server}"

# Detect the pattern "-svtf /path/to/file.sql"
if [[ "$1" == "-svtf" && -n "$2" ]]; then
  HOST_FILE="$2"
  FILE_NAME="$(basename "$HOST_FILE")"
  CONTAINER_TMP="/tmp/$FILE_NAME"

  # Copy the file from the host to the container
  docker cp "$HOST_FILE" "$CONTAINER_NAME:$CONTAINER_TMP" >&2

  # Run with the path inside the container
  docker exec -i -u db2inst1 "$CONTAINER_NAME" bash -lc "db2 -svtf $CONTAINER_TMP"
  EXIT_CODE=$?

  # Cleanup
  docker exec -i "$CONTAINER_NAME" bash -lc "rm -f $CONTAINER_TMP" >&2

  exit $EXIT_CODE
fi

# No file to copy
docker exec -i -u db2inst1 "$CONTAINER_NAME" bash -lc "db2 $*"