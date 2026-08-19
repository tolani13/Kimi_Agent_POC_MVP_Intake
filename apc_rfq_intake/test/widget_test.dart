import 'package:flutter_test/flutter_test.dart';

import 'package:apc_rfq_intake/main.dart';

void main() {
  testWidgets('RFQ intake app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const RfqIntakeApp());
    await tester.pumpAndSettle();

    expect(find.text('APC Guided Opportunity Intake'), findsOneWidget);
    expect(find.text('Opportunity'), findsWidgets);
    expect(find.textContaining('/100'), findsWidgets);
  });
}
