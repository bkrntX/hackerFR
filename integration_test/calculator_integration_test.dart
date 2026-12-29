import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:my_first_app/view/calculator_screen.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Adding 10 and 20 displays sum is 30', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: CalculatorScreen()));

    await tester.enterText(find.byKey(const Key('num1')), '10');
    await tester.enterText(find.byKey(const Key('num2')), '20');
    await tester.tap(find.byKey(const Key('btnAdd')));
    await tester.pumpAndSettle();

    expect(find.text('sum is 30'), findsOneWidget);
  });
}
