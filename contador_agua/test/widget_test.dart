import 'package:contador_agua/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('adiciona e desfaz água', (tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('+ 200 ml'));
    await tester.pump();
    expect(find.text('200 ml'), findsOneWidget);

    await tester.tap(find.text('Desfazer'));
    await tester.pump();
    expect(find.text('0 ml'), findsOneWidget);
  });
}