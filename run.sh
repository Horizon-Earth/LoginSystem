#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT_DIR"

if ! command -v java >/dev/null 2>&1; then
    printf 'Erro: instale um JDK 17 ou superior e tente novamente.\n' >&2
    exit 1
fi
if ! command -v mysql >/dev/null 2>&1; then
    printf 'Erro: instale o cliente MySQL 8 ou superior e inicie o serviço MySQL local.\n' >&2
    exit 1
fi

if [ ! -f resources/db.properties ] \
    && { [ -z "${LOGINSYSTEM_DB_URL:-}" ] || [ -z "${LOGINSYSTEM_DB_USER:-}" ] || [ -z "${LOGINSYSTEM_DB_PASSWORD:-}" ]; }; then
    cp resources/db.properties.example resources/db.properties
    printf 'Criei resources/db.properties a partir do exemplo.\n'
    printf 'Antes de continuar, inicie o MySQL, crie o schema com: mysql -u root -p < database/schema.sql\n'
    printf 'Crie o usuário/permissões conforme o README, ajuste resources/db.properties e rode ./run.sh novamente.\n'
    exit 1
fi

exec ./mvnw -q javafx:run
