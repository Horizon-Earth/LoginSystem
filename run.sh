#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT_DIR"

if ! command -v java >/dev/null 2>&1; then
    printf 'Erro: instale um JDK 17 ou superior e tente novamente.\n' >&2
    exit 1
fi
if ! command -v docker >/dev/null 2>&1; then
    printf 'Erro: instale Docker Desktop/Engine com Docker Compose v2.\n' >&2
    exit 1
fi

printf 'Iniciando o banco de dados local de desenvolvimento...\n'
docker compose -f compose.yaml up -d --wait db

export LOGINSYSTEM_DB_URL='jdbc:mysql://127.0.0.1:3307/loginsystem?serverTimezone=America/Fortaleza&connectTimeout=5000&socketTimeout=10000'
export LOGINSYSTEM_DB_USER='loginsystem'
export LOGINSYSTEM_DB_PASSWORD='loginsystem_dev_only'

exec ./mvnw -q javafx:run
