#!/usr/bin/env bash
set -euo pipefail

# Revisa archivos y permisos de /srv/proyecto para la tarea gráfica
DIR_OBJETIVO="${1:-/srv/proyecto}"

contar_elementos() {
  local ruta="$1"
  local total=0
  for item in "$ruta"/*; do
    [[ -e "$item" ]] || continue
    total=$((total + 1))
  done
  echo "$total"
}

if [[ ! -d "$DIR_OBJETIVO" ]]; then
  echo "No existe el directorio: $DIR_OBJETIVO" >&2
  exit 1
fi

TOTAL="$(contar_elementos "$DIR_OBJETIVO")"
echo "Elementos en $DIR_OBJETIVO: $TOTAL"
