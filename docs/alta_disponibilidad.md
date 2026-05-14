# Alta disponibilidad y recuperación ante fallos

## Organización
Servicios Nutresa requiere continuidad operativa para sus servicios internos, portal web, base de datos, archivos compartidos y administración remota.

## Alta disponibilidad implementada

### 1. Redundancia de almacenamiento con RAID 1
Se implementó un arreglo RAID 1 usando dos discos virtuales de 5 GB. Esta configuración permite duplicar la información en ambos discos. Si uno de los discos falla, el sistema puede continuar operando con el disco restante.

Dispositivos utilizados:
- /dev/sdb
- /dev/sdc

Arreglo creado:
- /dev/md0

### 2. LVM sobre RAID
Sobre el RAID 1 se creó una capa LVM para facilitar la administración flexible del almacenamiento.

Componentes:
- Physical Volume: /dev/md0
- Volume Group: vg_nutresa
- Logical Volume: lv_archivos
- Punto de montaje: /mnt/nutresa_raid

### 3. Reinicio automático de contenedores
Los servicios web y base de datos se ejecutan con Docker Compose usando la política:

restart: unless-stopped

Esto permite que los contenedores se reinicien automáticamente si fallan o si el servidor se reinicia.

## Alta disponibilidad conceptual propuesta

Para una implementación productiva, se propone usar un balanceador Nginx o HAProxy frente a dos servidores web:

Cliente
  |
Balanceador de carga
  |
  |--- Servidor Web 1
  |--- Servidor Web 2

La base de datos podría configurarse con replicación y backups programados.

## Estrategia de recuperación ante fallos

1. Verificar estado de servicios con systemctl y docker ps.
2. Revisar logs con journalctl.
3. Si falla un contenedor, ejecutar el script deploy.sh.
4. Si se pierde información, restaurar desde backups generados por backup.sh.
5. Si falla un disco del RAID 1, reemplazar el disco y reconstruir el arreglo con mdadm.
6. Si falla el servidor completo, reinstalar Ubuntu Server, clonar el repositorio Git, restaurar backups y levantar servicios con Docker Compose.

