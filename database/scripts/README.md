<img src="https://raw.githubusercontent.com/Horizon-Earth/.github/main/profile/assets/icones/dados.svg" width="34" height="34" alt="">

# Scripts SQL

[LoginSystem](../../README.md) · [Banco de dados](../README.md)

| Arquivo | Finalidade |
| --- | --- |
| [schema.sql](schema.sql) | Cria o banco `loginsystem` e a tabela `usuarios` em instalações novas. |
| [migrar-v2-0-para-v2-1-google.sql](migrar-v2-0-para-v2-1-google.sql) | Atualiza bancos da versão 2.0.0 para a 2.1.0, adicionando suporte às contas Google. |

A migração é destinada somente a bancos antigos que ainda não possuem as colunas e restrições adicionadas na versão 2.1.0. Faça backup e confira a versão do banco antes de executá-la. Não execute a migração em uma instalação nova criada pelo `schema.sql`.
