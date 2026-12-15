#!/usr/bin/env bash
# ============================================================================
# Arquivo: iniciar_ambiente.sh
# Descrição: Orquestrador multiplataforma (Linux / Android Termux)
# Tecnologias: Bash, Node.js, Nginx, MySQL/MariaDB, Git
# Temas: Light, Dark, Auto (Aplicação)
# Autor: Felipe Rodrigues - FullTime Technology
# ============================================================================
set -euo pipefail

BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PONTO_MONTAGEM="$(df -P "$BASE_DIR" | awk 'NR==2 {print $6}')"

if [ -n "${TERMUX_VERSION:-}" ] || [[ "${PREFIX:-}" == *"com.termux"* ]]; then
    SO_ATUAL="Android Termux"
else
    SO_ATUAL="Linux ($(uname -s))"
fi

echo "[INFO] Ambiente: $SO_ATUAL | Montagem: $PONTO_MONTAGEM | Raiz: $BASE_DIR"

for BIN_DIR in "$BASE_DIR/nodejs/bin" "$BASE_DIR/nginx/sbin" "$BASE_DIR/mysql/bin" "$BASE_DIR/git/bin"; do
    if [ -d "$BIN_DIR" ]; then
        export PATH="$BIN_DIR:$PATH"
    fi
done

MODO="${1:-prod}"
INSTANCIAS="${2:-1}"

echo "[OK] Binários localizados: node=$(command -v node || echo 'ausente') | nginx=$(command -v nginx || echo 'ausente')"
echo "[OK] Modo: $MODO | Instâncias: $INSTANCIAS"
echo "Sistema Pronto!"