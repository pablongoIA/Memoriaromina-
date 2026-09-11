#!/usr/bin/env bash
set -e
cd /opt/data/memoriarominaklipo || exit 1

# Set git identity for Romina
git config user.name "Romina (COO Klipo)"
git config user.email "romina@klipo.io"

# Traer cambios de GitHub primero (lo que escribiste en PC)
git pull --rebase --autostash origin main 2>/dev/null || true

# Subir lo que haya cambiado acá (notas que escriba Romina)
git add -A
if ! git diff --cached --quiet; then
  git commit -m "sync Romina VPS $(date +%F_%T)" --quiet
  git push origin main
fi
