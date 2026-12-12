-- Migração do banco de dados do LoginSystem da v2.0.0 para a v2.1.0.
-- Adiciona suporte a contas Google sem afetar contas locais existentes.
-- Faça backup antes de executar.
--
-- Linux: sudo mysql loginsystem < database/scripts/migrar-v2-0-para-v2-1-google.sql
-- Windows/macOS: mysql -u root -p loginsystem < database/scripts/migrar-v2-0-para-v2-1-google.sql

ALTER TABLE usuarios
    MODIFY COLUMN senha_hash VARCHAR(255) NULL,
    ADD COLUMN provedor VARCHAR(20) NOT NULL DEFAULT 'senha' AFTER senha_hash,
    ADD COLUMN google_id VARCHAR(255) NULL AFTER provedor,
    ADD COLUMN foto_url VARCHAR(500) NULL AFTER google_id,
    ADD CONSTRAINT uq_usuarios_google_id UNIQUE (google_id),
    ADD CONSTRAINT chk_usuarios_provedor CHECK (provedor IN ('senha', 'google'));
