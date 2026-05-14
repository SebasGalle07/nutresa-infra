# Arquitectura técnica - Servicios Nutresa

## Contexto
El proyecto implementa una infraestructura TI para Servicios Nutresa, orientada a soportar servicios internos de administración, archivos, base de datos, acceso remoto, monitoreo, respaldo y continuidad operativa.

## Servidor principal
Nombre del servidor:
- srv-nutresa-infra

Sistema operativo:
- Ubuntu Server 24.04.4 LTS

Rol del servidor:
- Servidor de infraestructura central para servicios internos.

## Servicios implementados

### SSH
Permite la administración remota segura del servidor.

Servicio:
- ssh

Puerto:
- 22

### NTP
Permite sincronizar la hora del servidor para asegurar coherencia en logs, auditoría y monitoreo.

Herramienta:
- chrony

### Web
Servicio web desplegado con Nginx dentro de Docker.

Contenedor:
- nutresa-web

Puerto:
- 8080

### Base de datos
Base de datos PostgreSQL desplegada en Docker.

Contenedor:
- nutresa-db

Base de datos:
- nutresa_db

Usuario:
- nutresa_user

### Archivos
Servicio de archivos compartidos implementado con Samba.

Recurso compartido:
- nutresa_archivos

Ruta:
- /srv/nutresa-compartido

### Docker y Docker Compose
Se usa Docker Compose para orquestar los contenedores web y base de datos.

Archivo:
- /home/sebas0716/nutresa-infra/docker/docker-compose.yml

## Seguridad

### Firewall
Se configuró UFW con reglas para:
- OpenSSH
- Puerto 8080/tcp
- Samba

### Usuarios y grupos
Se crearon grupos por rol:
- ti_admins
- calidad_users
- archivos_users

### Permisos especiales
Se aplicaron permisos especiales:
- SETGID en /srv/nutresa-compartido
- Sticky bit en /srv/nutresa-temporal
- SETUID en /usr/local/bin/nutresa-date

## Almacenamiento

### RAID 1
Se implementó RAID 1 con dos discos virtuales:
- /dev/sdb
- /dev/sdc

Arreglo:
- /dev/md0

### LVM
Sobre el RAID se creó LVM:

Physical Volume:
- /dev/md0

Volume Group:
- vg_nutresa

Logical Volume:
- lv_archivos

Punto de montaje:
- /mnt/nutresa_raid

## Automatización

Scripts implementados:
- backup.sh
- monitor.sh
- deploy.sh

Ubicación:
- /home/sebas0716/nutresa-infra/scripts

## Monitoreo y logs

Herramientas utilizadas:
- top
- htop
- journalctl

Logs revisados:
- ssh
- docker
- smbd

