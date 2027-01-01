#!/usr/bin/env bash
# Monta o CRK Painel V2.lua a partir das partes em src/ (concatenacao, nesta ordem).
# Edite src/*.lua e rode este script; nao edite o arquivo gerado na raiz.
set -euo pipefail
cd "$(dirname "$0")/.."

out="CRK Painel V2.lua"
cat src/[0-9][0-9]-*.lua > "$out"
echo "gerado: $out ($(wc -c < "$out") bytes)"

if command -v luau-compile >/dev/null 2>&1; then
  luau-compile --binary -O0 "$out" >/dev/null && echo "luau-compile -O0: ok"
else
  echo "dica: rode luau-compile --binary -O0 \"$out\" para checar a sintaxe"
fi
