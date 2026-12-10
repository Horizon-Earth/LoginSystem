<img src="https://raw.githubusercontent.com/Horizon-Earth/.github/main/profile/assets/icones/acesso.svg" width="48" height="48" alt="">

# LoginSystem

**Entre com sua conta e acesse o painel de sessão.** Módulo de autenticação da Horizon Earth em JavaFX e MySQL · versão **3.0.0**.

[Como executar](#como-executar) · [Configurar o Google](#login-com-o-google) · [Banco de dados](database/README.md) · [Horizon Earth](https://github.com/Horizon-Earth)

## O que dá pra fazer

- Cadastrar uma conta local e entrar com nome de usuário e senha.
- Entrar com Google se a integração estiver configurada.
- Consultar o nome da conta e o horário de acesso e voltar ao login pelo botão **Sair**.

O botão Apple ainda não está disponível. O painel ainda não abre a Agenda ou o Globo.

![Proposta visual da tela de login com área de marca, campos de acesso e botões de entrada](docs/ui-ux/mockups/V.3.0.png)

## Como executar

### 1. Preparar o projeto

Instale o **JDK**, o **SDK do JavaFX** e o **MySQL 8+**. Depois, clone o projeto:

```bash
git clone https://github.com/Horizon-Earth/LoginSystem.git
cd LoginSystem
```

No Eclipse, crie um projeto Java usando a pasta clonada, marque `src/` como pasta de fontes e adicione o SDK do JavaFX ao Build Path. O repositório não traz um projeto Eclipse pronto para importar.

### 2. Criar o banco de dados

Com o MySQL 8+ instalado e em execução, crie o banco e a tabela:

```bash
# Linux (Ubuntu): o root do MySQL entra via sudo
sudo mysql < database/schema.sql

# Windows / macOS
mysql -u root -p < database/schema.sql
```

Depois, crie um usuário próprio para o sistema (troque a senha) e libere as permissões:

```sql
CREATE USER 'loginsystem'@'localhost' IDENTIFIED BY 'SUA_SENHA';
GRANT SELECT, INSERT, UPDATE ON loginsystem.usuarios TO 'loginsystem'@'localhost';
FLUSH PRIVILEGES;
```

### 3. Configurar a conexão

Copie `resources/db.properties.example` para `resources/db.properties` e preencha o usuário e a senha do banco. Esse arquivo está no `.gitignore` e **nunca deve ser enviado ao GitHub**.

### 4. Adicionar o driver JDBC

Adicione ao Build Path o [MySQL Connector/J incluído em `lib/`](lib/mysql-connector-j-26.10.0.jar). No Eclipse, selecione o JAR e use **Build Path → Add to Build Path**.

### 5. Executar

Com o JavaFX configurado, execute [`Main.java`](src/loginsystem/Main.java) como **Java Application**.

Na primeira vez, crie uma conta em **Cadastre-se** para entrar com usuário e senha ou use
**Google** para criar automaticamente uma conta vinculada à sua conta Google.

### Requisitos

- JDK instalado e configurado no Eclipse.
- JavaFX SDK adicionado ao projeto (Build Path e argumentos de VM).
- MySQL 8+ em execução e MySQL Connector/J no Build Path.

> Execute a aplicação a partir da **raiz do projeto**. Os ícones, as imagens, a folha de estilos e o arquivo `db.properties` são carregados por caminhos relativos, como `resources/icons/`, `resources/images/`, `resources/style.css` e `resources/db.properties`. Se algum recurso visual não for encontrado, a aplicação possui métodos auxiliares que retornam um elemento visual vazio ou nulo, conforme o tipo de recurso. Confira se os arquivos esperados existem e se a aplicação está sendo executada a partir do diretório correto.

## Login com o Google

O botão **Google** na tela de login usa OAuth 2.0 real. Configure as credenciais abaixo antes de usá-lo.

O login não tem modo de demonstração: sem validar a identidade no Google, não é seguro aceitar um e-mail digitado pelo usuário.

1. No [Google Cloud Console](https://console.cloud.google.com), configure a tela de
   consentimento e crie uma credencial OAuth 2.0 do tipo **Aplicativo para computador
   (Desktop)**. Se a tela de consentimento estiver em teste, inclua as contas permitidas em
   **Test users**.
2. Copie `resources/google.properties.example` para `resources/google.properties` e informe
   `google.client.id` e `google.client.secret` da mesma credencial Desktop.
3. Ao clicar em Google, o app abre o navegador padrão. A autenticação usa OAuth 2.0 com PKCE, state anti-CSRF e um callback loopback temporário em porta local dinâmica.
4. Após o consentimento, o app consulta o perfil da conta Google e só aceita e-mails
   verificados. A primeira entrada cria a conta local; as próximas usam o `google_id`
   armazenado no banco.

O arquivo `resources/google.properties` é local e está no `.gitignore`; não envie o Client
Secret para o GitHub.

Contas do Google ficam armazenadas na tabela `usuarios` com `provedor = 'google'`, sem
`senha_hash`. Se um e-mail já estiver cadastrado com senha, o login com Google **não mistura
as contas** e avisa para entrar com usuário e senha.

Bancos criados na v2.0.0 precisam do script `database/migrar-v2-0-para-v2-1-google.sql` (executado com privilégios de `ALTER`, ex.: `root`) antes de usar o login com Google.

## Onde encontrar cada coisa

- [Código Java](src/loginsystem/README.md): telas, autenticação, sessão, validação e persistência.
- [Modelagem do banco](database/README.md): DER, DL, criação e migração.
- [Documentação](docs/README.md), [propostas de tela](docs/ui-ux/mockups/README.md) e [roteiro de demonstração](docs/presentations/README.md).
- [Equipe da Horizon Earth](https://github.com/Horizon-Earth).

<details>
<summary>Ver o histórico de versões</summary>

| Versão | Descrição |
|---|---|
| **v3.0.0** | Login com o **Google** via OAuth 2.0, PKCE, navegador externo e callback local. Na primeira entrada, o sistema cria uma conta vinculada ao identificador Google; nas demais, autentica a conta já vinculada. O banco passa a armazenar `provedor`, `google_id` e `foto_url`, com `senha_hash` nulo para contas Google. A configuração local exige Client ID e Client Secret de uma credencial OAuth do tipo Desktop. O botão Apple continua indisponível. |
| **v2.0.0** | Integração com **banco de dados MySQL**. O login deixa de usar credenciais fixas (`root` / `toor`) e passa a consultar a tabela `usuarios`: só entra quem já está cadastrado. Nova tela de **cadastro** (`TelaCadastro.java`), aberta pelo link "Cadastre-se", que só conclui se o usuário e o e-mail ainda não existirem. As senhas são guardadas com hash e sal (PBKDF2-HMAC-SHA256) em `Senhas.java`, e os dados do cadastro são validados em `Validador.java`. Novo pacote `loginsystem.database`, com `ConexaoBD.java` (conexão configurada em `resources/db.properties`, que não vai para o GitHub) e `UsuarioDAO.java` (todo o SQL, com `PreparedStatement`). Novos `Usuario.java` (modelo) e `CadastroException.java`. As consultas ao banco rodam em segundo plano, sem travar a janela, e o aplicativo avisa se o MySQL estiver inacessível. Componentes visuais reaproveitados em `CampoSenha.java` e `PainelMarca.java`. Script de criação do banco em `database/schema.sql`. Os botões Google e Apple continuam indisponíveis. |
| **v1.4.0** | Organização do código em pacotes por responsabilidade: `loginsystem.auth`, `loginsystem.model`, `loginsystem.ui` e `loginsystem.util`. A autenticação fica isolada em `Autenticacao.java`, e os dados da sessão são representados por `Sessao.java`. O `PainelPrincipal` recebe a sessão autenticada e exibe o nome do usuário e o horário de acesso formatado. O botão **Sair** fecha o painel e retorna à tela de login. Foram centralizados os alertas de erro, informação e recurso indisponível em `Alertas.java`, e o carregamento de imagens e ícones em `Recursos.java`, com tratamento para arquivos não encontrados. A classe `Main.java` permanece responsável por iniciar a aplicação JavaFX. |
| **v1.3.0** | Nova tela de login em formato de **card central flutuante** sobre fundo acinzentado, com tema escuro em tons de roxo. À esquerda do card, a imagem da marca (`resources/images/logo.png`) com o nome **Horizon Earth**, o slogan e indicadores decorativos de carrossel; à direita, o formulário de acesso com botão **Entrar no Sistema** e botão de mostrar/ocultar senha com animação. Inclui o link "Cadastre-se" e os botões "Google" e "Apple", que ainda não estão implementados e exibem a mensagem de recurso indisponível. Janela com tamanho mínimo definido. |
| **v1.2.0** | Nova tela de login em **layout dividido**: à esquerda, o mapa do planeta (`resources/images/mapa.png`) com o nome **Horizon Earth** e o slogan "Monitoramento de clima e riscos do planeta."; à direita, o formulário de acesso (usuário, senha e botão **Entrar**) com rodapé do projeto. Interface simplificada: foram removidos o botão de mostrar/ocultar senha, a opção "Lembrar de mim", os links de apoio e a barra de status. Janela maior (1200x750), com tamanho mínimo definido. |
| **v1.1.1** | Ajustes visuais e de usabilidade na tela de login: novo tema escuro (azul-marinho com detalhes em ciano) definido em `resources/style.css`, janela mais compacta, campos que preenchem toda a caixa (sem cortar o texto digitado) e botão de mostrar/ocultar senha posicionado no final do campo, com ícone de olho aberto/fechado e animação de transição. |
| **v1.1.0** | Redesign completo da tela de login com a identidade visual do **Horizon Earth**: logo com globo, campos com rótulos e ícones, botão para mostrar/ocultar a senha, opção "Lembrar de mim" (apenas visual por enquanto), links "Esqueceu a senha?" e "Criar conta" (exibem orientações em caixas de diálogo) e barra de status com a versão do Java e do sistema. Estilos movidos para uma folha de estilos externa (`resources/style.css`). A janela agora é redimensionável, com tamanho mínimo definido. |
| **v1.0.0** | Primeira versão funcional. Autenticação com usuário e senha fixos (`root` / `toor`) na classe `Autenticacao`, mensagens de erro em caixas de diálogo (campos vazios e credenciais incorretas) e **Painel Principal** exibido após o login, com boas-vindas, data e hora da sessão e botão **Sair**, que retorna à tela de login. Tela de login redesenhada em formato de cartão, com subtítulo "Horizon Earth". Código separado em três classes. |
| **v0.2.0** | Melhorias visuais na tela de login (tema verde, fundo claro, botão **Entrar** estilizado e janela centralizada) e validação de campos vazios, com mensagem de erro exibida abaixo do botão. A senha não é mais exibida no console. A autenticação com `root`/`toor` ainda não foi implementada. |
| **v0.1.0** | Tela de login em JavaFX com título, campos de usuário e senha (com ícones) e botão **Entrar**. Os valores digitados eram apenas exibidos no console. |
| **v0.0.0** | Painel simples em branco e estrutura básica do projeto, com `.gitkeep` nas pastas vazias. |

</details>

As senhas de usuários locais são armazenadas como hash com sal. Não publique `db.properties` nem `google.properties`. [Licença MIT](LICENSE).
