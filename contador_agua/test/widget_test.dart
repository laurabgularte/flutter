import 'package:contador_agua/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
}