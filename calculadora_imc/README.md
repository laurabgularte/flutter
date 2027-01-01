# ⚖️ Calculadora de IMC

Aplicativo em Flutter que calcula o Índice de Massa Corporal (IMC) a partir do peso e da altura.

Este é um projeto de estudo, parte do meu aprendizado em Flutter.

## Funcionalidades

- Calcular o IMC a partir do peso (kg) e da altura (cm)
- Mostrar a classificação do resultado
- Aceitar números com vírgula ou ponto
- Avisar quando o valor está fora da faixa aceita
- Limpar os campos

| Campo | Faixa aceita |
|---|---|
| Peso | 2 a 500 kg |
| Altura | 50 a 250 cm |

## Classificação

| IMC | Classificação |
|---|---|
| Menor que 18,5 | Abaixo do peso |
| De 18,5 a menos de 25 | Peso normal |
| De 25 a menos de 30 | Sobrepeso |
| 30 ou mais | Obesidade |

> A referência vale para adultos. O IMC não substitui a avaliação de um profissional de saúde.

## O que pratiquei

- Formulários e validação com `Form` e `TextFormField`
- Leitura de campos com `TextEditingController`
- Criação de um widget reutilizável
- Separação da lógica de cálculo em um arquivo próprio
- Testes de widget

## Estrutura do projeto

```
lib/
├── main.dart              # Inicia o app e define o tema
├── models/
│   └── imc.dart           # Cálculo e classificação
├── pages/
│   └── imc_page.dart      # Tela principal
└── widgets/
    └── campo_numero.dart  # Campo numérico com validação
test/
└── widget_test.dart       # Testa o cálculo e a validação
```

## Como rodar

Com o [Flutter](https://docs.flutter.dev/get-started/install) instalado:

```bash
git clone https://github.com/laurabgularte/flutter.git
cd flutter/calculadora_imc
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