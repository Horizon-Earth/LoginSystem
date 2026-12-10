<img src="https://raw.githubusercontent.com/Horizon-Earth/.github/main/profile/assets/icones/guia.svg" width="34" height="34" alt="">

# Apresentação e demonstração

[LoginSystem](../../README.md) · [Documentação do projeto](../README.md)

Use o roteiro para preparar o pitch e a demonstração.

1. **Objetivo:** permitir que somente contas válidas iniciem uma sessão.
2. **Implementação:** `TelaLogin` dispara a autenticação, `UsuarioDAO` consulta o MySQL e `PainelPrincipal` recebe uma `Sessao`.
3. **Resultado e limite:** cadastro e entrada local; OAuth Google é opcional e depende de configuração. O menu que abre Agenda e Globo não está integrado na versão revisada.

**Demonstração:** preparar MySQL e um usuário de teste. Mostrar a recusa com uma senha incorreta, entrar corretamente, mostrar a sessão e sair. Não exibir a senha nem os arquivos de configuração.
