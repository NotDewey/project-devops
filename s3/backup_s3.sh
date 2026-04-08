#!/bin/bash

DIRECTORIO=$1
BUCKET=$2
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
ARCHIVO="backup_$TIMESTAMP.tar.gz"
LOG_FILE="logs/backup.log"

if [ -z "$DIRECTORIO" ] || [ -z "$BUCKET" ]; then
  echo "Uso: bash s3/backup_s3.sh <directorio> <bucket>"
  exit 1
fi

if [ ! -d "$DIRECTORIO" ]; then
  echo "$(date) ERROR: el directorio $DIRECTORIO no existe" | tee -a "$LOG_FILE"
  exit 1
fi

tar -czf "$ARCHIVO" "$DIRECTORIO"

if [ $? -ne 0 ]; then
  echo "$(date) ERROR: no se pudo comprimir $DIRECTORIO" | tee -a "$LOG_FILE"
  exit 1
fi

aws s3 cp "$ARCHIVO" "s3://$BUCKET/"

if [ $? -ne 0 ]; then
  echo "$(date) ERROR: no se pudo subir $ARCHIVO a s3://$BUCKET/" | tee -a "$LOG_FILE"
  exit 1
fi

echo "$(date) OK: backup subido a s3://$BUCKET/$ARCHIVO" | tee -a "$LOG_FILE"
