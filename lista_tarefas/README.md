# ✅ Lista de Tarefas

Aplicativo em Flutter para anotar tarefas e acompanhar o que já foi concluído.

Este é um projeto de estudo, parte do meu aprendizado em Flutter.

## Funcionalidades

- Adicionar uma tarefa pelo botão ou pela tecla Enter
- Marcar e desmarcar como concluída
- Excluir uma tarefa
- Salvar a lista no aparelho

## O que pratiquei

- Listas dinâmicas com `ListView.builder`
- Conversão de objetos para JSON
- Persistência com `shared_preferences`
- Comunicação entre widgets com callbacks
- Testes de widget

## Estrutura do projeto

```
lib/
├── main.dart                # Inicia o app e define o tema
├── models/
│   └── tarefa.dart          # Dados da tarefa e conversão para JSON
├── pages/
│   └── tarefas_page.dart    # Tela principal
├── services/
│   └── tarefa_storage.dart  # Salva e carrega a lista
└── widgets/
    └── item_tarefa.dart     # Linha da lista
test/
└── widget_test.dart         # Testa adicionar e excluir
```

## Como rodar

Com o [Flutter](https://docs.flutter.dev/get-started/install) instalado:

```bash
git clone https://github.com/laurabgularte/flutter.git
cd flutter/lista_tarefas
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