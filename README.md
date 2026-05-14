# Infraestructura TI - Servicios Nutresa

Proyecto final de Administración de Infraestructura TI.

## Organización

Servicios Nutresa, centro de servicios compartidos de Grupo Nutresa.

## Objetivo

Diseñar e implementar una infraestructura funcional, segura y escalable que soporte servicios internos de administración, archivos, base de datos, acceso remoto, monitoreo, respaldo y continuidad operativa.

## Componentes implementados

- Ubuntu Server 24.04 LTS
- SSH para administración remota
- NTP con Chrony
- Docker y Docker Compose
- Servicio web Nginx
- Base de datos PostgreSQL
- Servicio de archivos Samba
- Firewall UFW
- Usuarios, grupos y permisos especiales
- RAID 1 con mdadm
- LVM sobre RAID
- Scripts Bash de backup, monitoreo y despliegue
- Monitoreo con top, htop y journalctl
- Documentación de arquitectura y alta disponibilidad

## Estructura del proyecto

- docker/: servicios contenerizados
- scripts/: automatización Bash
- docs/: documentación técnica
- backups/: respaldos generados
- logs/: registros de monitoreo

## Servicios Docker

Para iniciar los servicios:

docker compose -f docker/docker-compose.yml up -d

Para detenerlos:

docker compose -f docker/docker-compose.yml down

## Scripts

Ejecutar backup:

./scripts/backup.sh

Ejecutar monitoreo:

./scripts/monitor.sh

Ejecutar despliegue:

./scripts/deploy.sh
