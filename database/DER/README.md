<img src="https://raw.githubusercontent.com/Horizon-Earth/.github/main/profile/assets/icones/dados.svg" width="34" height="34" alt="">

# Diagrama entidade-relacionamento (DER)

[LoginSystem](../../README.md) · [Dados e persistência](../README.md)

Entidade persistida no [schema oficial](../schema.sql). Não há relações com tabelas de outros módulos.

```mermaid
erDiagram
    USUARIOS {
        int id PK
        varchar usuario UK
        varchar email UK
        varchar senha_hash
        varchar provedor
        varchar google_id UK
        varchar foto_url
        datetime criado_em
        datetime ultimo_acesso
    }
```

`google_id` é único quando preenchido. A sessão exibida na interface não é uma tabela.
