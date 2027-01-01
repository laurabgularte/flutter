import 'package:calculadora_imc/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('calcula o IMC', (tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.enterText(find.byType(TextFormField).at(0), '70');
    await tester.enterText(find.byType(TextFormField).at(1), '175');
    await tester.tap(find.text('Calcular'));
    await tester.pump();

    expect(find.text('22,9'), findsOneWidget);
    expect(find.text('Peso normal'), findsOneWidget);
  });
    testWidgets('recusa altura digitada em metros', (tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.enterText(find.byType(TextFormField).at(0), '70');
    await tester.enterText(find.byType(TextFormField).at(1), '1,75');
    await tester.tap(find.text('Calcular'));
    await tester.pump();

    expect(find.text('Digite um valor entre 50 e 250'), findsOneWidget);
    expect(find.text('Peso normal'), findsNothing);
  });
}