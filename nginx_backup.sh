#!/bin/bash
BACKUP_DIR="/backups"
DATE="$(date +%F)"
FILE="${BACKUP_DIR}/nginx_backup_${DATE}.tar.gz"
LOG="${BACKUP_DIR}/nginx_backup.log"

mkdir -p "${BACKUP_DIR}"

tar -czpf "${FILE}" /etc/nginx/ /usr/share/nginx/html/ 2>> "${LOG}"

{
  echo "=== Nginx backup on ${DATE} ==="
  echo "Created file: ${FILE}"
  tar -tzf "${FILE}" | head -n 20
  echo
} >> "${LOG}"
