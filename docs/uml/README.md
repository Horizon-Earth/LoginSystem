# Diagrama de classes do LoginSystem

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
