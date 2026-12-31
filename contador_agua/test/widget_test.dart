import 'package:contador_agua/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:contador_agua/services/agua_storage.dart';

void main() {
  testWidgets('salva a água registrada', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('+ 200 ml'));
    await tester.pumpAndSettle();

    // Recria o app para conferir se o valor continua lá.
    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('200 ml'), findsOneWidget);
  });
    testWidgets('pede confirmação antes de zerar', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('+ 200 ml'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Zerar'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancelar'));
    await tester.pumpAndSettle();
    expect(find.text('200 ml'), findsOneWidget);

    await tester.tap(find.text('Zerar'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Apagar'));
    await tester.pumpAndSettle();
    expect(find.text('0 ml'), findsOneWidget);
  });
    testWidgets('avisa quando a meta é inválida', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Alterar meta'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField), '0');
    await tester.tap(find.text('Salvar'));
    await tester.pumpAndSettle();
    expect(find.text('Digite um número maior que zero'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField), '2500');
    await tester.tap(find.text('Salvar'));
    await tester.pumpAndSettle();
    expect(find.text('Meta: 2500 ml'), findsOneWidget);
  });
    testWidgets('desfaz o último registro', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('+ 200 ml'));
    await tester.tap(find.text('+ 500 ml'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Desfazer'));
    await tester.pumpAndSettle();
    expect(find.text('200 ml'), findsOneWidget);
  });

  testWidgets('mostra o dia no histórico', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('+ 500 ml'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Histórico'));
    await tester.pumpAndSettle();

    final data = chaveDoDia(DateTime.now()).split('-').reversed.join('/');
    expect(find.text(data), findsOneWidget);
    expect(find.text('500 ml'), findsOneWidget);
  });
}