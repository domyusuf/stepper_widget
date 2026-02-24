import 'package:flutter_test/flutter_test.dart';
import 'package:stepper_widget/main.dart';

void main() {
  testWidgets('Stepper smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const StepperDemoApp());

    // Verify that the first step title is present.
    expect(find.text('Account Details'), findsOneWidget);
    
    // Verify that the "Continue" button exists (it's usually a TextButton or similar within Stepper)
    // By default, it says 'CONTINUE' in uppercase or 'Continue' depending on Flutter version/theme
    expect(find.text('CONTINUE'), findsOneWidget);

    // Tap 'CONTINUE' to move to the next step.
    await tester.tap(find.text('CONTINUE'));
    await tester.pump();

    // Verify that we are on the next step by checking for its content or activity
    expect(find.text('Address Info'), findsOneWidget);
  });
}
