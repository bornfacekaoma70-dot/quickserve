import 'package:flutter_test/flutter_test.dart';
import 'package:quickserve/app.dart';

void main() {
  testWidgets('App starts on the component gallery', (tester) async {
    await tester.pumpWidget(const QuickServeApp());
    expect(find.text('Component gallery'), findsOneWidget);
  });
}
