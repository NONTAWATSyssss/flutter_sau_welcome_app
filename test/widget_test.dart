import 'package:flutter_sau_welcome_app/views/home_ui.dart';
import 'package:flutter_sau_welcome_app/views/login_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('Password recovery returns to login and clears its routes', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    await tester.pumpWidget(const MaterialApp(home: HomeUI()));

    Future<void> tapLabel(String label) async {
      final target = find.text(label);
      await tester.ensureVisible(target);
      await tester.tap(target);
      await tester.pumpAndSettle();
    }

    await tapLabel('Login');
    await tapLabel('Forgot Password?');
    await tester.enterText(find.byType(TextField), 'student@example.com');
    await tapLabel('Send Code');

    final digits = find.byType(TextField);
    expect(digits, findsNWidgets(4));
    for (var index = 0; index < 4; index++) {
      await tester.enterText(digits.at(index), '${index + 1}');
    }
    await tapLabel('Verify');

    await tester.enterText(find.byType(TextField).first, 'example-password');
    await tester.enterText(find.byType(TextField).last, 'example-password');
    await tapLabel('Reset Password');
    expect(find.text('Password Changed!'), findsOneWidget);
    await tapLabel('Back to Login');

    final login = find.byType(LoginUi);
    expect(login, findsOneWidget);
    expect(Navigator.canPop(tester.element(login)), isFalse);
  });
}
