#!/usr/bin/env bash
# Gera wordlists simples para o laboratorio.
# 1) Forca bruta pura (permutacao) com crunch
# 2) Ataque de dicionario com "mangling rules" (variacoes de palavras-base)
set -eu
DIR="$(cd "$(dirname "$0")/.." && pwd)/wordlists"
mkdir -p "$DIR"

echo "[1] Permutacao pura (crunch): 4 digitos numericos -> $DIR/pin_4digitos.txt"
if command -v crunch >/dev/null 2>&1; then
  crunch 4 4 0123456789 -o "$DIR/pin_4digitos.txt"
else
  # fallback sem crunch
  seq -w 0 9999 > "$DIR/pin_4digitos.txt"
fi
echo "    -> $(wc -l < "$DIR/pin_4digitos.txt") combinacoes"

echo "[2] Mangling rules a partir de palavras-base -> $DIR/mangled.txt"
BASES=(empresa suporte admin senha brasil)
SUFIXOS=("" "123" "@123" "2024" "2025" "!" "@2024")
: > "$DIR/mangled.txt"
for b in "${BASES[@]}"; do
  # capitaliza a primeira letra
  B="$(tr '[:lower:]' '[:upper:]' <<< "${b:0:1}")${b:1}"
  for s in "${SUFIXOS[@]}"; do
    echo "${b}${s}"   >> "$DIR/mangled.txt"   # minuscula
    echo "${B}${s}"   >> "$DIR/mangled.txt"   # Capitalizada
  done
  # leetspeak simples (a->@, e->3, o->0, i->1)
  echo "$b" | sed 'y/aeoi/@301/' >> "$DIR/mangled.txt"
done
sort -u "$DIR/mangled.txt" -o "$DIR/mangled.txt"
echo "    -> $(wc -l < "$DIR/mangled.txt") variacoes"

echo "[3] Juncao de listas -> $DIR/senhas_combinada.txt"
cat "$DIR/senhas.txt" "$DIR/mangled.txt" 2>/dev/null | sort -u > "$DIR/senhas_combinada.txt"
echo "    -> $(wc -l < "$DIR/senhas_combinada.txt") senhas unicas"
