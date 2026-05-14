#!/bin/bash

FECHA=$(date '+%Y-%m-%d %H:%M:%S')
LOG="$HOME/nutresa-infra/logs/monitor.log"

echo "===== MONITOREO SERVIDOR NUTRESA =====" >> "$LOG"
echo "Fecha: $FECHA" >> "$LOG"
echo "" >> "$LOG"

echo "[DISCO]" >> "$LOG"
df -h >> "$LOG"
echo "" >> "$LOG"

echo "[MEMORIA]" >> "$LOG"
free -h >> "$LOG"
echo "" >> "$LOG"

echo "[DOCKER]" >> "$LOG"
docker ps >> "$LOG"
echo "" >> "$LOG"

echo "[SERVICIOS]" >> "$LOG"
systemctl is-active ssh >> "$LOG"
systemctl is-active chrony >> "$LOG"
systemctl is-active smbd >> "$LOG"
systemctl is-active docker >> "$LOG"

echo "Monitoreo registrado en $LOG"
