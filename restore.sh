#!/bin/bash
VOLUME_NAME=$1
BACKUP_FILE=$2

docker run --rm \
  -v ${VOLUME_NAME}:/data \
  -v $(pwd):/backup \
  alpine sh -c "cd /data && tar xzf /backup/${BACKUP_FILE}"
