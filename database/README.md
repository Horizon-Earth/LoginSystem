<img src="https://raw.githubusercontent.com/Horizon-Earth/.github/main/profile/assets/icones/dados.svg" width="34" height="34" alt="">

# Banco de dados

[LoginSystem](../README.md)

O LoginSystem utiliza MySQL para armazenar contas autenticadas por senha ou pelo Google.

## Modelagem

- [Diagrama entidade-relacionamento (DER)](DER/README.md)
- [Diagrama do modelo lógico (DL)](DL/README.md)
- [Scripts SQL](scripts/README.md)

## Estrutura

- Banco: `loginsystem`
- Tabela: `usuarios`
- Engine: InnoDB
- Codificação: `utf8mb4`

O banco é exclusivo do LoginSystem e não possui relacionamento SQL com o banco da Agenda de Contatos.

## Instalação e atualização

Em uma instalação nova, o `run.sh` utiliza automaticamente o [script de criação](scripts/schema.sql). Para configuração manual, consulte as instruções de execução no [README principal](../README.md).

Instalações anteriores à versão 2.1.0 precisam aplicar a [migração para autenticação Google](scripts/migrar-v2-0-para-v2-1-google.sql), após realizar backup e conferir a versão atual do banco.
