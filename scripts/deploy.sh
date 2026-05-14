#!/bin/bash

PROYECTO="$HOME/nutresa-infra/docker"

echo "Iniciando despliegue de servicios Nutresa..."
cd "$PROYECTO" || exit 1

docker compose down
docker compose up -d

echo "Estado de los contenedores:"
docker compose ps

echo "Despliegue finalizado correctamente."
