import 'package:flutter_test/flutter_test.dart';
import 'package:grievances_portal/main.dart';

void main() {
  testWidgets('App loads smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const GrievanceApp());

    // Verify that the login screen appears.
    expect(find.text('Login'), findsOneWidget);
    expect(find.text('Welcome Back'), findsOneWidget);
  });
}
