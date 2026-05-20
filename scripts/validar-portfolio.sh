#!/bin/bash

set -uo pipefail

ERRORS=0

ok()   { echo "  [OK]   $1"; }
fail() { echo "  [FAIL] $1"; ERRORS=$((ERRORS+1)); }

echo "=== Validación Portfolio DevOps — TP12 ==="
echo ""

echo "--- Archivos principales ---"
[ -f README.md ] && ok "README.md existe" || fail "Falta README.md"
[ -d docs ] && ok "Carpeta docs existe" || fail "Falta carpeta docs"
[ -d scripts ] && ok "Carpeta scripts existe" || fail "Falta carpeta scripts"
[ -d .github/workflows ] && ok "Carpeta .github/workflows existe" || fail "Falta .github/workflows"

echo ""
echo "--- Secciones del README ---"
SECCIONES=(
  "Stack tecnológico"
  "Proyectos por trabajo práctico"
  "Proyecto integrador"
  "Resumen del recorrido"
  "Plataformas utilizadas"
  "Conclusión"
)

for SEC in "${SECCIONES[@]}"; do
  if grep -q "$SEC" README.md; then
    ok "Sección encontrada: $SEC"
  else
    fail "Falta sección: $SEC"
  fi
done

echo ""
echo "--- Referencias a repositorios ---"
REPOS=(
  "devops-TP01"
  "devops-TP02"
  "devops-TP03"
  "devops-TP04"
  "devops-TP05"
  "devops-TP06"
  "devops-TP07"
  "devops-TP08"
  "devops-TP09"
  "devops-TP10"
  "devops-TP11"
  "devops-portfolio"
)

for REPO in "${REPOS[@]}"; do
  if grep -q "$REPO" README.md; then
    ok "Referencia encontrada: $REPO"
  else
    fail "Falta referencia: $REPO"
  fi
done

echo ""
[ "$ERRORS" -eq 0 ] && echo "Portfolio OK — validación completa" || echo "$ERRORS checks fallaron"

exit "$ERRORS"
