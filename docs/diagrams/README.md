<img src="https://raw.githubusercontent.com/Horizon-Earth/.github/main/profile/assets/icones/guia.svg" width="34" height="34" alt="">

# Arquitetura e fluxos

[LoginSystem](../../README.md) · [Documentação do projeto](../README.md)

Acompanhe o fluxo do programa do início ao resultado.

```mermaid
flowchart TD
    A["TelaLogin"] --> B{"Forma de entrada"}
    B -->|"Senha"| C["Autenticacao e UsuarioDAO verificam a conta"]
    B -->|"Google"| D["AutenticacaoGoogle abre navegador externo"]
    D --> E["Sistema localiza ou cria conta vinculada"]
    C --> F{"Sessão criada?"}
    E --> F
    F -->|"Não"| G["A tela informa a falha"]
    F -->|"Sim"| H["PainelPrincipal mostra a sessão"]
    H -->|"Sair"| A
```
