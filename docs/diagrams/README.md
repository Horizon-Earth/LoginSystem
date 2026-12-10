# Fluxo de autenticação e sessão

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
