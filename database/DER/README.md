<img src="https://raw.githubusercontent.com/Horizon-Earth/.github/main/profile/assets/icones/dados.svg" width="34" height="34" alt="">

# Diagrama entidade-relacionamento (DER)

[LoginSystem](../../README.md) · [Banco de dados](../README.md)

O diagrama representa a tabela persistida pelo [schema SQL](../scripts/schema.sql).

```mermaid
erDiagram
    USUARIOS {
        INT id PK
        VARCHAR usuario UK
        VARCHAR email UK
        VARCHAR senha_hash
        VARCHAR provedor
        VARCHAR google_id UK
        VARCHAR foto_url
        DATETIME criado_em
        DATETIME ultimo_acesso
    }
```

A tabela não possui relacionamentos com outras entidades. O campo `google_id` é único quando informado; contas locais podem manter esse campo nulo. A sessão da aplicação não é persistida como tabela.
