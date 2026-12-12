<img src="https://raw.githubusercontent.com/Horizon-Earth/.github/main/profile/assets/icones/dados.svg" width="34" height="34" alt="">

# Diagrama entidade-relacionamento (DER)

[LoginSystem](../../README.md) · [Banco de dados](../README.md)

O DER representa conceitualmente a entidade de usuários do LoginSystem, que reúne contas autenticadas por senha e contas autenticadas pelo Google.

![Diagrama entidade-relacionamento da entidade usuarios](usuarios-DER.png)

A entidade possui nove atributos. Os atributos sublinhados no diagrama identificam valores únicos: `id`, `usuario`, `email` e `google_id`. Os atributos marcados como opcionais podem receber valor nulo.

A entidade não possui relacionamentos com outras entidades neste banco. A sessão da aplicação não é persistida como uma tabela.

[Diagrama do modelo lógico (DL)](../DL/README.md) · [Script SQL](../scripts/schema.sql)
