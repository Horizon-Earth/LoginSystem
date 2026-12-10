# DER do LoginSystem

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
