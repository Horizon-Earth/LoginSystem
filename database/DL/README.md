<img src="https://raw.githubusercontent.com/Horizon-Earth/.github/main/profile/assets/icones/dados.svg" width="34" height="34" alt="">

# Modelo lógico (DL)

[LoginSystem](../../README.md) · [Banco de dados](../README.md)

Banco: `loginsystem` · Tabela: `usuarios`

![Diagrama do modelo lógico da tabela usuarios](LoginSystem_DL.svg)

## Restrições

- `id`: chave primária com incremento automático.
- `usuario` e `email`: obrigatórios e únicos.
- `senha_hash`: permite valor nulo para contas Google.
- `provedor`: obrigatório, padrão `senha`, limitado a `senha` ou `google`.
- `google_id`: opcional e único quando informado.
- `criado_em`: preenchido automaticamente na criação.
- `ultimo_acesso` e `foto_url`: opcionais.

[Script SQL de referência](../scripts/schema.sql).
