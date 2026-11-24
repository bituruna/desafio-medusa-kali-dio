#!/usr/bin/env bash
#
# Gerador simples de wordlist a partir de palavras-base, com mutações comuns
# (líderes de senhas humanas: capitalização, anos, "123", "!", leetspeak).
# Uso educacional.
#
# Uso: ./gerar-wordlist.sh palavra1 palavra2 ... > minha-wordlist.txt
#

set -euo pipefail

if [[ $# -eq 0 ]]; then
  echo "Uso: $0 <palavra-base> [palavra-base ...]" >&2
  exit 1
fi

ANOS=("2023" "2024" "2025" "123" "1" "!" "@123")

for base in "$@"; do
  # minúscula
  echo "${base,,}"
  # Capitalizada
  echo "${base^}"
  # leetspeak básico
  echo "${base,,}" | sed 's/a/@/g; s/e/3/g; s/o/0/g; s/i/1/g'
  # com sufixos comuns
  for suf in "${ANOS[@]}"; do
    echo "${base,,}${suf}"
    echo "${base^}${suf}"
  done
done | sort -u
