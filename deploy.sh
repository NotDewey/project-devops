#!/bin/bash

ACCION=$1
INSTANCE_ID=$2
DIRECTORIO=$3
BUCKET=$4
LOG_FILE="logs/deploy.log"

echo "$(date) Iniciando deploy..." >> $LOG_FILE

# Ejecutar EC2
python3 ec2/gestionar_ec2.py $ACCION $INSTANCE_ID

if [ $? -ne 0 ]; then
  echo "$(date) ERROR en EC2" >> $LOG_FILE
  exit 1
fi

# Ejecutar backup
bash s3/backup_s3.sh $DIRECTORIO $BUCKET

if [ $? -ne 0 ]; then
  echo "$(date) ERROR en S3" >> $LOG_FILE
  exit 1
fi

echo "$(date) Deploy completado" >> $LOG_FILE
