@echo off
setlocal
cd /d "%~dp0"

where java >nul 2>nul
if errorlevel 1 (
  echo Erro: instale um JDK 17 ou superior e tente novamente.
  exit /b 1
)
where docker >nul 2>nul
if errorlevel 1 (
  echo Erro: instale Docker Desktop com Docker Compose v2.
  exit /b 1
)

echo Iniciando o banco de dados local de desenvolvimento...
docker compose -f compose.yaml up -d --wait db
if errorlevel 1 exit /b %errorlevel%

set "LOGINSYSTEM_DB_URL=jdbc:mysql://127.0.0.1:3307/loginsystem?serverTimezone=America/Fortaleza&connectTimeout=5000&socketTimeout=10000"
set "LOGINSYSTEM_DB_USER=loginsystem"
set "LOGINSYSTEM_DB_PASSWORD=loginsystem_dev_only"
call mvnw.cmd -q javafx:run
exit /b %errorlevel%
