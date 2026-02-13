import 'package:flutter_test/flutter_test.dart';

import 'package:personal_profile_app/main.dart';

void main() {
  testWidgets('Profile screen renders expected UI', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('My Profile'), findsOneWidget);
    expect(find.text('View Friends'), findsOneWidget);
    expect(find.text('Marc Ignacio'), findsOneWidget);
  });
}
