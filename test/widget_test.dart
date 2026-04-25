import 'package:flutter_test/flutter_test.dart';
import 'package:calendario_semanal/main.dart';

void main() {
  testWidgets('Calendario app loads', (WidgetTester tester) async {
    await tester.pumpWidget(const CalendarioApp());
    expect(find.text('Calendario'), findsOneWidget);
  });
}
