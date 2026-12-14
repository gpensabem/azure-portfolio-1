#!/usr/bin/env bash
# Mostra as versões efetivas. Rode quando quiser conferir o ambiente.
export PATH="$HOME/.local/bin:$PATH"
printf '%-12s %s\n' "az"     "$(az version --query '"azure-cli"' -o tsv 2>/dev/null)"
printf '%-12s %s\n' "bicep"  "$(az bicep version 2>/dev/null | head -n1)"
printf '%-12s %s\n' "azd"    "$(azd version 2>/dev/null | head -n1)"
printf '%-12s %s\n' "dotnet" "$(dotnet --version 2>/dev/null)"
printf '%-12s %s\n' "python" "$(python --version 2>/dev/null)"
printf '%-12s %s\n' "uv"     "$(uv --version 2>/dev/null)"
printf '%-12s %s\n' "docker" "$(docker --version 2>/dev/null)"
printf '%-12s %s\n' "gh"     "$(gh --version 2>/dev/null | head -n1)"
