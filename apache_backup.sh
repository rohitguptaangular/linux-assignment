#!/bin/bash
BACKUP_DIR="/backups"
DATE="$(date +%F)"
FILE="${BACKUP_DIR}/apache_backup_${DATE}.tar.gz"
LOG="${BACKUP_DIR}/apache_backup.log"

mkdir -p "${BACKUP_DIR}"

# Create compressed archive
tar -czpf "${FILE}" /etc/httpd/ /var/www/html/ 2>> "${LOG}"

# Verify: list contents
{
  echo "=== Apache backup on ${DATE} ==="
  echo "Created file: ${FILE}"
  tar -tzf "${FILE}" | head -n 20
  echo
} >> "${LOG}"
