#!/bin/bash
VOLUME_NAME=$1
BACKUP_DIR=${2:-./backups}
TIMESTAMP=$(date +%Y%m%d_%H%M%S)

docker run --rm \
  -v ${VOLUME_NAME}:/data \
  -v $(pwd)/${BACKUP_DIR}:/backup \
  alpine tar czf /backup/${VOLUME_NAME}_${TIMESTAMP}.tar.gz -C /data .
