#!/usr/bin/env bash
# Roda uma vez, quando o contêiner é criado.
set -euo pipefail

echo "==> Instalando uv"
python -m pip install --user --upgrade uv
export PATH="$HOME/.local/bin:$PATH"

if [ -f pyproject.toml ]; then
  echo "==> Instalando dependências Python a partir do uv.lock"
  uv sync --frozen || uv sync
fi

if ls ./*.sln ./*.slnx >/dev/null 2>&1; then
  echo "==> Restaurando pacotes .NET"
  dotnet restore
fi

echo "==> Versões do ambiente"
bash .devcontainer/versions.sh
