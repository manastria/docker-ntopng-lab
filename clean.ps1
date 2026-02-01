$ErrorActionPreference = "Stop"

if (-not (Get-Command docker -ErrorAction SilentlyContinue)) {
  Write-Error "Docker n'est pas disponible dans le PATH."
  exit 1
}

Write-Host "Arrêt et suppression des conteneurs (et volumes) du compose..."
docker compose down --volumes --remove-orphans

Write-Host "Nettoyage terminé."
