import 'package:flutter_test/flutter_test.dart';
import 'package:employee_app/app.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const EmployeeApp());

    // Verify that the login screen is displayed.
    // 'Login' text should be present in the AppBar and the Button.
    expect(find.text('Login'), findsWidgets);
  });
}
