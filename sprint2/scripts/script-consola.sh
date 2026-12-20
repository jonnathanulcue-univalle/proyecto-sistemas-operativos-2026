#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 ]]; then
  echo "Uso: $0 <directorio_destino>" >&2
  exit 2
fi

DESTINO="$1"
ORIGEN="/srv/proyecto"

if [[ ! -d "$ORIGEN" ]]; then
  echo "Error: no existe el origen $ORIGEN" >&2
  exit 3
fi

mkdir -p "$DESTINO"
ARCHIVO_BACKUP="$DESTINO/backup-proyecto-$(date +%Y%m%d-%H%M%S).tar.gz"
tar -czf "$ARCHIVO_BACKUP" -C /srv proyecto
echo "OK: respaldo creado en $ARCHIVO_BACKUP"
exit 0
