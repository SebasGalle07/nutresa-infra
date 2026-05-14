#!/bin/bash

FECHA=$(date +%Y%m%d_%H%M%S)
ORIGEN="/srv/nutresa-compartido"
DESTINO="$HOME/nutresa-infra/backups"
ARCHIVO="backup_nutresa_$FECHA.tar.gz"

mkdir -p "$DESTINO"

tar -czf "$DESTINO/$ARCHIVO" "$ORIGEN"

echo "Backup creado correctamente:"
echo "$DESTINO/$ARCHIVO"
