import 'package:flutter_test/flutter_test.dart';

import 'package:studymarket/main.dart';

void main() {
  testWidgets('StudySafe app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const StudySafeApp());

    expect(find.text('StudySafe'), findsWidgets);
    expect(find.text('Level 12'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Tutors'), findsOneWidget);
  });
}
