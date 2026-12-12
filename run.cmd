@echo off
setlocal
cd /d "%~dp0"

where java >nul 2>nul
if errorlevel 1 (
  echo Erro: instale um JDK 17 ou superior e tente novamente.
  exit /b 1
)
where mysql >nul 2>nul
if errorlevel 1 (
  echo Erro: instale o cliente MySQL 8.0.16 ou superior e inicie o servico MySQL local.
  exit /b 1
)

if not exist "resources\db.properties" (
  if defined LOGINSYSTEM_DB_URL if defined LOGINSYSTEM_DB_USER if defined LOGINSYSTEM_DB_PASSWORD goto iniciar
  copy "resources\db.properties.example" "resources\db.properties" >nul
  echo Criei resources\db.properties a partir do exemplo.
  echo Antes, inicie o MySQL e crie o schema: mysql -u root -p ^< database/scripts/schema.sql
  echo Crie o usuario/permissoes conforme o README, ajuste db.properties e rode run.cmd novamente.
  exit /b 1
)

:iniciar
call mvnw.cmd -q javafx:run
exit /b %errorlevel%
