# nero

App de controle de finanças pessoais feito em Flutter. A ideia é registrar
transações de **entrada** e **saída**, organizá-las por categoria e conseguir
filtrar por categoria e período — tudo local, sem backend: o banco roda no
próprio dispositivo (Isar), então o app funciona offline.

> **Status:** em desenvolvimento inicial. A camada de dados (models, Isar,
> repositórios, DI) e o store de transações já existem; a tela inicial ainda
> renderiza uma lista mockada e a `TransactionsPage` é um esqueleto.

## Stack

| Camada | Escolha |
| --- | --- |
| Banco local | [`isar_community`](https://pub.dev/packages/isar_community) 3.3 (+ `isar_community_flutter_libs`) |
| Estado | [MobX](https://pub.dev/packages/mobx) (`@observable` / `@action` + `mobx_codegen`) |
| Injeção de dependência | [GetIt](https://pub.dev/packages/get_it) |
| Codegen | `build_runner` (schemas do Isar e stores do MobX) |
| Tipografia | Inter (empacotada em `assets/fonts/`) |

## Arquitetura

Organização por feature, com as camadas separadas dentro de cada uma:

```
lib/
├── core/
│   ├── models/      # entidades Isar (@collection) + .g.dart gerados
│   ├── services/    # IsarService: abre o banco e expõe CRUD genérico
│   ├── utils/       # Di (GetIt), app_theme (AppColors/AppTextStyles), formatters
│   └── widgets/     # widgets reaproveitáveis (TransactionItem, SearchInput, FilterChipGroup)
├── features/
│   └── transactions/
│       ├── domain/      # contratos dos repositórios + TransactionsWithCategory
│       ├── data/        # implementações dos repositórios sobre o IsarService
│       └── presenter/   # pages, store (MobX) e widgets da feature
└── main.dart        # configura o DI, inicializa o Isar e sobe o MaterialApp
```

Pontos que valem saber ao mexer no código:

- `Transaction` guarda o valor em **centavos** (`amountInCents`, `int`) para não
  ter erro de ponto flutuante; a formatação em reais fica em
  `core/utils/formatters.dart`.
- A relação com categoria é frouxa: `Transaction.categoryId` aponta para
  `Category` e o par é montado em memória como `TransactionsWithCategory`.
- O `enum Flow` (`entry` / `exit`) colide com o `Flow` do Material, então quem
  importa os dois usa `import 'package:flutter/material.dart' hide Flow;`.
- Cores e estilos de texto ficam centralizados em `AppColors` e
  `AppTextStyles` — evite `Color(0x...)` solto nos widgets.
- Os arquivos `*.g.dart` são versionados, mas sempre gerados: edite o arquivo
  fonte e rode o `build_runner`, nunca o `.g.dart`.

## Como rodar

**Requisitos:** Flutter stable com Dart >= 3.9 (validado no Flutter 3.44 /
Dart 3.12). Para Android/iOS, o toolchain do `flutter doctor` precisa estar OK.

```bash
# 1. dependências
flutter pub get

# 2. código gerado (schemas do Isar + stores do MobX)
dart run build_runner build --delete-conflicting-outputs

# 3. rodar
flutter run
```

Durante o desenvolvimento, deixe o codegen observando as mudanças em outro
terminal:

```bash
dart run build_runner watch --delete-conflicting-outputs
```

Escolhendo a plataforma (o projeto tem os targets de Android, iOS, macOS,
Linux, Windows e Web):

```bash
flutter devices            # lista o que está disponível
flutter run -d macos       # ou -d chrome, -d <id-do-emulador>
```

> **Web não funciona hoje:** o `IsarService` abre o banco em
> `getApplicationCacheDirectory()` (`path_provider`), que não tem
> implementação para web. Use um device mobile ou desktop.

O banco é aberto em `getApplicationCacheDirectory()` com o inspector
habilitado: ao rodar em modo debug, o console imprime a URL do
[Isar Inspector](https://isar.dev/inspector.html) para ver e editar os dados.

## Comandos úteis

```bash
flutter analyze            # lint (regras em analysis_options.yaml)
flutter test               # testes
flutter clean              # limpa build; útil depois de mexer em deps nativas
```
