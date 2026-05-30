import 'package:flutter_test/flutter_test.dart';
import 'package:medicos/main.dart';

void main() {
  testWidgets('shows MDCAT home and navigates to chat bot', (tester) async {
    await tester.pumpWidget(const MedicosApp());

    expect(find.text('Notes for you'), findsOneWidget);
    expect(find.text('Test Categories'), findsOneWidget);

    await tester.tap(find.text('Chat Bot'));
    await tester.pumpAndSettle();

    expect(find.text('MDCAT AI Assistant'), findsOneWidget);
    expect(find.text('Chat functionality coming soon'), findsOneWidget);
  });
}
