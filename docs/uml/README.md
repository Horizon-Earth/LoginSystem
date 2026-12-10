<img src="https://raw.githubusercontent.com/Horizon-Earth/.github/main/profile/assets/icones/guia.svg" width="34" height="34" alt="">

# Modelagem UML

[LoginSystem](../../README.md) · [Documentação do projeto](../README.md)

Recorte do fluxo de entrada. As setas mostram uso ou dependência, não herança.

```mermaid
classDiagram
    TelaLogin ..> Autenticacao
    TelaLogin ..> AutenticacaoGoogle
    TelaLogin ..> TelaCadastro
    TelaLogin ..> PainelPrincipal
    Autenticacao ..> UsuarioDAO
    UsuarioDAO ..> ConexaoBD
    UsuarioDAO ..> Usuario
    PainelPrincipal --> Sessao
```
