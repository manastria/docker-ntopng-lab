#!/usr/bin/env sh
set -eu

if ! command -v docker >/dev/null 2>&1; then
  echo "Docker n'est pas disponible dans le PATH." >&2
  exit 1
fi

echo "Arrêt et suppression des conteneurs (et volumes) du compose..."
docker compose down --volumes --remove-orphans

echo "Nettoyage terminé."
