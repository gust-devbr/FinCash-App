# FinCash

FinCash é um aplicativo Flutter para controle financeiro pessoal. Ele permite acompanhar receitas e despesas, organizar categorias, visualizar o resumo financeiro e gerenciar os dados da conta.

O aplicativo se comunica com uma API REST por meio do Dio e usa armazenamento seguro no dispositivo para manter os tokens de autenticação.

## Funcionalidades

- Cadastro, login e encerramento de sessão
- Renovação automática do access token com refresh token
- Visão geral com saldo, receitas e despesas
- Listagem e filtro de transações por tipo
- Criação, edição e exclusão de transações
- Criação, edição e exclusão de categorias
- Seleção de ícone e cor para categorias
- Atualização dos dados do usuário e alteração de senha
- Exclusão da conta
- Preferência de tema claro, escuro ou sistema
- Interface adaptada para tema claro e tema escuro

## Tecnologias

- Flutter 3.47.9
- Dart 3.13.7
- Dio para requisições HTTP
- Flutter Query para consultas e mutations
- Flutter Hooks
- Go Router disponível no projeto
- Flutter Secure Storage para tokens de autenticação
- Flutter Dotenv para configuração por ambiente
- Google Fonts
- Intl
- Shimmer
- Material 3

## Estrutura do projeto

```text
lib/
|-- main.dart                  # Inicializacao do app e rotas
|-- core/
|   |-- api/                   # Configuracao do Dio
|   |-- auth/                  # Sessao, tokens e renovacao
|   |-- query/                 # Configuracao do Flutter Query
|   |-- router/                # Estrutura de navegacao
|   `-- theme/                 # Temas e preferencias visuais
|-- modules/
|   |-- auth/                  # Login, cadastro e logout
|   |-- category/              # Categorias e progressos
|   |-- settings/              # Configuracoes do usuario
|   |-- transaction/           # Transacoes e resumo financeiro
|   `-- user/                  # Perfil e conta do usuario
|-- screens/
|   |-- private/               # Telas autenticadas
|   `-- public/                # Boas-vindas, login e cadastro
|-- utils/                     # Formatacao e tratamento de erros
`-- widgets/                   # Widgets compartilhados e layout
```

## Requisitos

- Flutter SDK 3.47 ou superior
- Dart SDK 3.13 ou superior
- Android Studio ou VS Code com extensoes Flutter/Dart
- Emulador, dispositivo físico ou navegador para execução
- Uma API REST compatível com os endpoints usados pelo projeto

## Configuração

Na raiz do projeto, crie ou atualize o arquivo `.env`:

```dotenv
API_URL=https://sua-api.example.com/api
```

O projeto já inclui `.env` no carregamento de assets e ignora arquivos `.env*` pelo Git. Não versione URLs privadas, tokens ou outras credenciais.

### Executando no Android

```bash
flutter pub get
flutter run
```

### Executando em outros dispositivos

```bash
flutter devices
flutter run -d <device-id>
```

Para execução no Chrome:

```bash
flutter run -d chrome
```

## API utilizada

A URL base é definida pela variável `API_URL`. Por padrão, o cliente HTTP usa `BaseOptions` do Dio e envia o access token no cabeçalho `Authorization: Bearer <token>`.

Os principais recursos utilizados pelo aplicativo são:

| Recurso | Endpoints |
|---|---|
| Autenticação | `/auth/register`, `/auth/sign-in`, `/auth/refresh`, `/auth/logout`, `/auth/logout-all` |
| Usuário | `/users/me`, `/users/me/password` |
| Transações | `/transactions` e `/transactions/:id` |
| Categorias | `/categories` e `/categories/:id` |
| Configurações | `/user-settings` |

Ao receber `401`, o cliente tenta renovar o access token uma vez com o refresh token armazenado. Se a renovação falhar, a sessão é encerrada conforme o fluxo de autenticação da aplicação.

## Comandos úteis

```bash
# Buscar dependencias
flutter pub get

# Executar o aplicativo
flutter run

# Analisar o codigo
flutter analyze

# Formatar o codigo
dart format lib test

# Executar testes
flutter test

# Gerar APK de release
flutter build apk --release

# Gerar aplicativo web
flutter build web
```

## Plataforma Android

O projeto está configurado com:

- Java 17
- `applicationId com.example.fincash`
- SDK mínimo fornecido pelo Flutter
- Permissão de Internet
- Configuração de launcher icons e recursos gráficos

Antes de publicar em uma loja, substitua o application ID, configure uma assinatura de release própria e revise o nome e os identificadores da aplicação.

## Contribuição

1. Crie uma branch a partir da branch principal.
2. Faça alterações pequenas e objetivas.
3. Execute `dart format lib test`.
4. Execute `flutter analyze`.
5. Execute `flutter test` quando houver testes.
6. Abra um pull request descrevendo o comportamento alterado.
