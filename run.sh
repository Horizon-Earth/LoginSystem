#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT_DIR"

printf '==================================\n'
printf '       HORIZON LOGIN SYSTEM\n'
printf '==================================\n'

if ! command -v java >/dev/null 2>&1; then
    printf 'ERRO: instale um JDK 17 ou superior.\n' >&2
    exit 1
fi

JAVA_VERSION="$(java -version 2>&1 | awk -F '"' '/version/ { print $2; exit }')"
if [[ "$JAVA_VERSION" == 1.* ]]; then
    JAVA_MAJOR="${JAVA_VERSION#1.}"
    JAVA_MAJOR="${JAVA_MAJOR%%.*}"
else
    JAVA_MAJOR="${JAVA_VERSION%%.*}"
fi
if [[ ! "$JAVA_MAJOR" =~ ^[0-9]+$ ]] || (( JAVA_MAJOR < 17 )); then
    printf 'ERRO: é necessário Java 17 ou superior (encontrado: %s).\n' "${JAVA_VERSION:-desconhecido}" >&2
    exit 1
fi

if ! command -v mysql >/dev/null 2>&1 || ! command -v mysqladmin >/dev/null 2>&1; then
    printf 'ERRO: instale o cliente MySQL (mysql e mysqladmin).\n' >&2
    exit 1
fi

if ! mysqladmin ping -h localhost --silent >/dev/null 2>&1; then
    printf 'ERRO: o servidor MySQL não está respondendo. Inicie o serviço MySQL e execute ./run.sh novamente.\n' >&2
    exit 1
fi

if [[ ! -f database/schema.sql ]]; then
    printf 'ERRO: não encontrei database/schema.sql. Execute este script na pasta do projeto clonado.\n' >&2
    exit 1
fi

CONFIG_DB="resources/db.properties"
CONFIG_EXEMPLO='TROQUE_PELA_SUA_SENHA'
CONFIG_PRONTA=false
if [[ -s "$CONFIG_DB" ]] \
    && ! grep -Fq "$CONFIG_EXEMPLO" "$CONFIG_DB" \
    && grep -q '^db.url=jdbc:mysql://' "$CONFIG_DB" \
    && grep -q '^db.user=.' "$CONFIG_DB" \
    && grep -q '^db.password=.' "$CONFIG_DB"; then
    CONFIG_PRONTA=true
fi

if [[ "$CONFIG_PRONTA" == true ]]; then
    printf 'Configuração local do banco encontrada. Iniciando aplicação...\n'
else
    printf 'Primeira execução: vou preparar o banco e criar a configuração local.\n'
    printf 'Informe a senha administrativa do MySQL (root); ela não será salva.\n'
    read -r -s -p 'Senha do MySQL root: ' SENHA_ROOT
    printf '\n'

    escape_option() {
        local value="$1"
        value="${value//\\/\\\\}"
        value="${value//\"/\\\"}"
        printf '%s' "$value"
    }

    escape_sql() {
        local value="$1"
        value="${value//\\/\\\\}"
        value="${value//\'/\'\'}"
        printf '%s' "$value"
    }

    DIRETORIO_TEMP="$(mktemp -d)"
    chmod 700 "$DIRETORIO_TEMP"
    trap 'rm -rf "$DIRETORIO_TEMP"' EXIT
    ARQUIVO_ADMIN="$DIRETORIO_TEMP/admin.cnf"
    ARQUIVO_SQL="$DIRETORIO_TEMP/setup.sql"
    ARQUIVO_CONFIG="$DIRETORIO_TEMP/db.properties"
    ARQUIVO_APP="$DIRETORIO_TEMP/app.cnf"
    chmod 600 "$ARQUIVO_ADMIN" "$ARQUIVO_SQL" "$ARQUIVO_CONFIG" "$ARQUIVO_APP" 2>/dev/null || true

    SENHA_ROOT_OPCOES="$(escape_option "$SENHA_ROOT")"
    printf '[client]\nuser=root\npassword="%s"\nhost=localhost\n' "$SENHA_ROOT_OPCOES" > "$ARQUIVO_ADMIN"
    chmod 600 "$ARQUIVO_ADMIN"
    unset SENHA_ROOT SENHA_ROOT_OPCOES

    if ! mysql --defaults-extra-file="$ARQUIVO_ADMIN" -e 'SELECT 1;' >/dev/null 2>&1; then
        printf 'ERRO: não foi possível autenticar como root no MySQL. Confira a senha e tente novamente.\n' >&2
        exit 1
    fi

    # Senha aleatória hexadecimal: segura para SQL, arquivo .properties e opções do MySQL.
    SENHA_BANCO="$(od -An -N24 -tx1 /dev/urandom | tr -d '[:space:]')"
    if [[ ${#SENHA_BANCO} -ne 48 ]]; then
        printf 'ERRO: não foi possível gerar uma senha segura para o usuário do banco.\n' >&2
        exit 1
    fi
    SENHA_BANCO_SQL="$(escape_sql "$SENHA_BANCO")"
    SENHA_BANCO_OPCOES="$(escape_option "$SENHA_BANCO")"

    cat > "$ARQUIVO_SQL" <<SQL
CREATE DATABASE IF NOT EXISTS loginsystem
    CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE USER IF NOT EXISTS 'loginsystem'@'localhost'
    IDENTIFIED BY '$SENHA_BANCO_SQL';
ALTER USER 'loginsystem'@'localhost'
    IDENTIFIED BY '$SENHA_BANCO_SQL';
SQL
    chmod 600 "$ARQUIVO_SQL"

    printf 'Criando banco, tabela e usuário local...\n'
    mysql --defaults-extra-file="$ARQUIVO_ADMIN" < "$ARQUIVO_SQL"
    mysql --defaults-extra-file="$ARQUIVO_ADMIN" < database/schema.sql
    mysql --defaults-extra-file="$ARQUIVO_ADMIN" -e \
        "GRANT SELECT, INSERT, UPDATE ON loginsystem.usuarios TO 'loginsystem'@'localhost'; FLUSH PRIVILEGES;"

    printf '[client]\nuser=loginsystem\npassword="%s"\nhost=localhost\n' "$SENHA_BANCO_OPCOES" > "$ARQUIVO_APP"
    chmod 600 "$ARQUIVO_APP"
    if ! mysql --defaults-extra-file="$ARQUIVO_APP" loginsystem -e 'SELECT 1 FROM usuarios LIMIT 0;' >/dev/null 2>&1; then
        printf 'ERRO: o banco foi criado, mas a conta da aplicação não conseguiu acessá-lo.\n' >&2
        exit 1
    fi

    printf 'db.url=jdbc:mysql://localhost:3306/loginsystem?serverTimezone=America/Fortaleza&connectTimeout=5000&socketTimeout=10000\n' > "$ARQUIVO_CONFIG"
    printf 'db.user=loginsystem\n' >> "$ARQUIVO_CONFIG"
    printf 'db.password=%s\n' "$SENHA_BANCO" >> "$ARQUIVO_CONFIG"
    chmod 600 "$ARQUIVO_CONFIG"
    mv "$ARQUIVO_CONFIG" "$CONFIG_DB"
    unset SENHA_BANCO SENHA_BANCO_SQL SENHA_BANCO_OPCOES
    printf 'Banco preparado. A configuração local foi salva em resources/db.properties (ignorada pelo Git).\n'
fi

printf 'Iniciando aplicação...\n'
exec ./mvnw -q javafx:run
