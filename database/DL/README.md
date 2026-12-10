# Modelo lógico do LoginSystem

Banco: `loginsystem`. Tabela: `usuarios`.

| Campo | Tipo | Regra |
| --- | --- | --- |
| `id` | INT UNSIGNED | Chave primária autoincremental |
| `usuario`, `email` | VARCHAR(30), VARCHAR(120) | Obrigatórios e únicos |
| `senha_hash` | VARCHAR(255) | Pode ser nulo para login Google |
| `provedor` | VARCHAR(20) | Obrigatório, padrão `senha`; valores permitidos `senha` e `google` |
| `google_id` | VARCHAR(255) | Opcional, único quando informado |
| `foto_url` | VARCHAR(500) | Opcional |
| `criado_em`, `ultimo_acesso` | DATETIME | Criação obrigatória com data atual; último acesso opcional |

[SQL de referência](../schema.sql).
