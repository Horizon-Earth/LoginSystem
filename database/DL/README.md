<img src="https://raw.githubusercontent.com/Horizon-Earth/.github/main/profile/assets/icones/dados.svg" width="34" height="34" alt="">

# Modelo lógico (DL)

[LoginSystem](../../README.md) · [Banco de dados](../README.md)

Banco: `loginsystem` · Tabela: `usuarios`

O diagrama apresenta os campos, tipos de dados e restrições definidos para a tabela.

![Diagrama do modelo lógico da tabela usuarios](usuarios-DL.png)

## Restrições

- `id`: chave primária (`PRIMARY KEY`), inteiro sem sinal e com incremento automático.
- `usuario` e `email`: obrigatórios e únicos.
- `senha_hash`: permite valor nulo, utilizado nas contas autenticadas pelo Google.
- `provedor`: obrigatório, com valor padrão `senha`; aceita somente `senha` ou `google`.
- `google_id`: opcional e único quando informado.
- `foto_url`: opcional.
- `criado_em`: obrigatório e preenchido automaticamente com a data e hora da criação.
- `ultimo_acesso`: opcional.

A tabela utiliza InnoDB e codificação `utf8mb4`.

[Diagrama entidade-relacionamento (DER)](../DER/README.md) · [Script SQL de referência](../scripts/schema.sql)
