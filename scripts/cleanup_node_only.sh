#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

info() { echo -e "[cleanup] $1"; }

delete_path() {
  local p="$1"
  if [ -e "$p" ] || [ -L "$p" ]; then
    rm -rf "$p"
    info "Supprimé: $p"
  fi
}

info "Nettoyage pour backend Node.js uniquement"

# Artefacts Python/FastAPI potentiels
PY_ITEMS=(
  "backend/server.py"
  "backend/app.py"
  "backend/main.py"
  "backend/requirements.txt"
  "backend/poetry.lock"
  "backend/pyproject.toml"
  "backend/Pipfile"
  "backend/Pipfile.lock"
  "backend/__pycache__"
  "backend/.venv"
  "backend/venv"
  "backend/.pytest_cache"
  "backend/.mypy_cache"
  "backend/.ruff_cache"
)

for item in "${PY_ITEMS[@]}"; do
  delete_path "$item"
done

# Dossiers/API Python secondaires
for d in backend/api-python backend/fastapi backend/python-api; do
  delete_path "$d"
done

# Frontend CRA/CRACO artefacts optionnels
for f in frontend/craco.config.js frontend/config-overrides.js frontend/.env.cra; do
  delete_path "$f"
done

# Node: fichiers lock alternatifs (optionnel, garde npm par défaut)
if [ -f backend/yarn.lock ]; then delete_path backend/yarn.lock; fi
if [ -f backend/pnpm-lock.yaml ]; then delete_path backend/pnpm-lock.yaml; fi

info "Nettoyage terminé."
