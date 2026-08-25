import 'package:flutter_test/flutter_test.dart';
import 'package:reshare/main.dart';

void main() {
  testWidgets('ReShare App initial launch test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const ReShareApp());

    // Verify that the title or OTP screen loads
    expect(find.text('ReShare'), findsWidgets);
    expect(find.text('Send Verification Code'), findsOneWidget);
  });
}
