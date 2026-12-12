<p align="left">
  <img src="https://raw.githubusercontent.com/Horizon-Earth/.github/main/profile/assets/icones/acesso.svg" width="48" height="48" alt="Ícone do LoginSystem">
</p>

# LoginSystem

**Autenticação de usuários para os projetos da Horizon Earth.** Aplicação desktop desenvolvida em Java e JavaFX · versão **3.0.0**.

[Como executar](#como-executar) · [Login com Google](#login-com-o-google) · [Banco de dados](database/README.md) · [Documentação](docs/README.md) · [Horizon Earth](https://github.com/Horizon-Earth)

## Objetivo

Oferecer uma entrada autenticada para usuários, com cadastro de contas, validação de credenciais e suporte opcional à autenticação por uma conta Google.

## Funcionalidades atuais

- Cadastrar uma conta local.
- Entrar com nome de usuário e senha.
- Autenticar com Google quando as credenciais OAuth estiverem configuradas.
- Consultar as informações da sessão autenticada.
- Sair do painel e retornar à tela de login.

> A integração deste módulo com a Agenda de Contatos e o HorizonSoftware será tratada em uma etapa posterior. A versão atual mantém o fluxo de autenticação e painel de sessão descrito acima.

## Demonstração visual

![Proposta visual da tela de login do LoginSystem](docs/ui-ux/mockups/V.3.0.png)

<sub>Imagem de mockup/proposta visual, não captura de tela de execução.</sub>

## Tecnologias utilizadas

- **Java** e **JavaFX** para a aplicação desktop.
- **MySQL 8+** para armazenar as contas.
- **JDBC / MySQL Connector/J** para a conexão com o banco.
- **OAuth 2.0 com PKCE** para a autenticação opcional com Google.
- **Eclipse** como ambiente de desenvolvimento documentado.

## Como executar

O projeto inclui Maven Wrapper, JavaFX como dependência gerenciada e um banco MySQL local em Docker. Não é necessário criar um projeto Eclipse nem instalar JavaFX ou Maven manualmente.

### Requisitos

- JDK 17 ou superior (`java` e `javac` disponíveis no `PATH`).
- Docker Desktop (Windows/macOS) ou Docker Engine com Docker Compose v2 (Linux).
- Conexão à internet na primeira execução para baixar Maven e JavaFX.

### Iniciar em uma etapa

~~~bash
git clone https://github.com/Horizon-Earth/LoginSystem.git
cd LoginSystem
~~~

**Linux/macOS:**

~~~bash
./run.sh
~~~

**Windows (Prompt de Comando):**

~~~bat
run.cmd
~~~

O script inicia o MySQL 8.4 em um container, cria o schema automaticamente, baixa o Maven na versão fixada pelo Wrapper e inicia a aplicação. O código-fonte, endpoints OAuth e configuração do banco estão neste repositório; não há APIs do aplicativo escondidas. A primeira execução pode levar alguns minutos.

O banco de desenvolvimento usa a porta `3307` e os dados de teste definidos em `compose.yaml`. Essas credenciais são somente para o container local educacional; não reutilize em um servidor ou produção. Os dados persistem no volume Docker `loginsystem-db-data`.

Para parar o banco: `docker compose down`. Para apagar também todas as contas locais: `docker compose down -v` (operação destrutiva).

### Executar pelo Eclipse ou manualmente

Importe a pasta clonada como **Existing Maven Project** no Eclipse. Para executar fora dos scripts, inicie o banco com `docker compose up -d --wait db` e rode `./mvnw javafx:run` (Windows: `mvnw.cmd javafx:run`). Os scripts também definem as variáveis de conexão local. A pasta de trabalho deve ser a raiz do repositório, pois o projeto carrega recursos por caminhos relativos.

### Banco existente / configuração local

O modo rápido usa o banco descartável de desenvolvimento do Compose. Para conectar a outro MySQL, crie `resources/db.properties` a partir de `resources/db.properties.example` ou defina `LOGINSYSTEM_DB_URL`, `LOGINSYSTEM_DB_USER` e `LOGINSYSTEM_DB_PASSWORD`. As variáveis de ambiente prevalecem sobre o arquivo local. O schema inicial está em `database/schema.sql`.

## Login com o Google

O login local por usuário e senha funciona sem configurar o Google. A autenticação Google é opcional e requer credenciais OAuth próprias:

1. Configure uma credencial OAuth 2.0 do tipo **Aplicativo para computador (Desktop)** no Google Cloud.
2. Copie `resources/google.properties.example` para `resources/google.properties`.
3. Informe Client ID e Client Secret da credencial local.
4. Inclua as contas de teste nas configurações de consentimento, quando aplicável.

O fluxo OAuth 2.0 com PKCE, os endpoints públicos do Google e a lógica de callback estão visíveis em `src/loginsystem/auth/AutenticacaoGoogle.java`. As credenciais reais ficam em `resources/google.properties`, que é ignorado pelo Git. Mesmo em projeto educacional, não publique secrets reais: quem clonar pode cadastrar as próprias credenciais no arquivo local. O sistema só aceita e-mails verificados pelo Google.

Contas Google são registradas na tabela `usuarios` com `provedor = 'google'` e identificador Google. Se um e-mail já estiver cadastrado com senha, o LoginSystem não combina automaticamente as duas contas; nesse caso, a pessoa deve entrar com a conta local.

**Migração de bancos antigos:** bancos criados na versão 2.0.0 precisam receber `database/migrar-v2-0-para-v2-1-google.sql` antes de utilizar o login com Google. Execute a migração com um usuário MySQL que tenha privilégio de `ALTER`. Não é necessário executar essa etapa para o banco novo criado pelo Compose.

Para detalhes do fluxo OAuth e da estrutura do banco, consulte a documentação do código e a pasta `database/`.

## Organização do repositório

~~~text
LoginSystem/
├── README.md
├── LICENSE
├── .gitignore
├── src/          # Código-fonte Java organizado por pacotes
├── resources/    # Ícones, imagens, estilos e exemplos de configuração
├── database/    # Modelagem, criação e migração do banco MySQL
├── lib/          # Driver MySQL Connector/J utilizado pelo projeto
├── docs/         # UML, diagramas, UI/UX e apresentações
└── support/      # Materiais de apoio
~~~

## Documentação

- [Visão geral da documentação](docs/README.md)
- [Código-fonte e pacotes](src/README.md)
- [Modelagem e scripts SQL](database/README.md)
- [Diagramas e arquitetura](docs/diagrams/README.md)
- [UML](docs/uml/README.md)
- [Wireframes, mockups e protótipos](docs/ui-ux/README.md)
- [Roteiro de apresentação](docs/presentations/README.md)
- [Materiais de apoio](support/README.md)

## Equipe

Projeto desenvolvido pela equipe **Horizon Earth**. Consulte os [integrantes e suas funções no perfil da organização](https://github.com/Horizon-Earth#equipe).

## Histórico de versões

<details>
<summary>Ver histórico</summary>

| Versão | Descrição |
| --- | --- |
| **v3.0.0** | Login com Google via OAuth 2.0, PKCE, navegador externo e callback local. |
| **v2.0.0** | Persistência em MySQL, cadastro de usuários, senhas com hash e sal e validação de credenciais no banco. |
| **v1.4.0** | Organização do código em pacotes por responsabilidade e painel de sessão. |
| **v1.0.0** | Primeira versão funcional com tela de login e painel principal. |

</details>

## Licença e segurança

Os materiais próprios seguem a [licença MIT](LICENSE). Nunca publique senhas do banco, `db.properties`, `google.properties` ou Client Secrets.
