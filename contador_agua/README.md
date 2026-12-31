# 💧 Contador de Água

Aplicativo em Flutter para registrar a água consumida e acompanhar o progresso até uma meta de 2000 ml.

Este é um projeto de estudo, parte do meu aprendizado em Flutter.

## Funcionalidades

- Adicionar 200 ml ou 500 ml com um toque
- Ver o total consumido e quanto falta para a meta
- Acompanhar o progresso em uma barra
- Desfazer o último registro
- Zerar a contagem
- Aviso de "Meta batida!"
- Alterar a meta diária (o padrão é 2000 ml)
- Consultar o histórico por dia

> Os registros e a meta ficam salvos no aparelho, e a contagem começa do zero a cada dia.

## O que pratiquei

- `StatelessWidget` e `StatefulWidget`
- Atualização de tela com `setState`
- Separação em telas (`pages`) e componentes (`widgets`)
- Passagem de dados entre widgets
- Listas em Dart e soma com `fold`
- Testes de widget

## Estrutura do projeto

```
lib/
├── main.dart               # Inicia o app e define o tema
├── pages/
│   └── home_page.dart      # Tela principal, estado e botões
    └── historico_page.dart # Exibe histórico diário de consumo
└── widgets/
    └── progresso_agua.dart # Total, meta e barra de progresso
    └── services/
    └── agua_storage.dart   # Lê e grava a meta diária
test/
└── widget_test.dart        # Testa adicionar e desfazer
```

## Como rodar

Você precisa ter o [Flutter](https://docs.flutter.dev/get-started/install) instalado. Para conferir o ambiente, use `flutter doctor`.

```bash
git clone https://github.com/laurabgularte/flutter.git
cd flutter/contador_agua
flutter pub get
flutter run
```

## Como testar

```bash
flutter analyze
flutter test
```


## Autora

[Laura Gularte](https://github.com/laurabgularte)