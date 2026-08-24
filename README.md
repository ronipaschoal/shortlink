# shortlink

Aplicativo Flutter cliente de um encurtador de URLs, consumindo a API pública em `https://url-shortener-server.onrender.com/api/alias`.

## Funcionalidades

- Encurtar uma URL e visualizar o link gerado.
- Histórico local dos 3 links encurtados mais recentes (persistido com `shared_preferences`), com opção de copiar cada link e de limpar o histórico.

## Stack

- Flutter / Dart
- `flutter_bloc` (Cubit) para gerenciamento de estado
- `get_it` para injeção de dependências
- `dio` para chamadas HTTP
- `shared_preferences` para persistência local

## Arquitetura

O projeto segue uma camada estrita `view → view_model (Cubit) → repository → service → core/network`, com cada camada dependendo apenas de interfaces (`abstract interface class`) da camada abaixo, registradas via `GetIt` em `lib/core/di/dependencies.dart`. Cada tela fica em `lib/pages/<feature>/`, dividida em `view/` e `view_model/`. Detalhes completos da arquitetura e convenções de código estão em [`CLAUDE.md`](CLAUDE.md).

## Como rodar

```bash
flutter pub get
flutter run
```

## Testes

```bash
flutter analyze
flutter test
flutter test --coverage   # gera coverage/lcov.info
```

A pasta `test/` espelha a estrutura de `lib/` — o teste de cada arquivo fica no mesmo caminho relativo, com sufixo `_test.dart`.
