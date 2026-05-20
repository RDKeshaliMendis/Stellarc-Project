import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stellarc/views/welcome_page.dart';

void main() {
  Widget createWidget() {
    return const MaterialApp(
      home: WelcomeScreen(),
    );
  }

  testWidgets('Welcome screen loads correctly', (WidgetTester tester) async {
    await tester.pumpWidget(createWidget());
    await tester.pumpAndSettle();

    // check main screen loads
    expect(find.byType(WelcomeScreen), findsOneWidget);

    // check welcome text (uses partial matches because of \n)
    expect(find.textContaining('Hello Explorer'), findsOneWidget);

    // check buttons exist
    expect(find.text('Login'), findsOneWidget);
    expect(find.text('Sign Up'), findsOneWidget);
  });

  testWidgets('Login button is displayed', (WidgetTester tester) async {
    await tester.pumpWidget(createWidget());
    await tester.pumpAndSettle();

    expect(find.text('Login'), findsOneWidget);
  });

  testWidgets('Sign Up button is displayed', (WidgetTester tester) async {
    await tester.pumpWidget(createWidget());
    await tester.pumpAndSettle();

    expect(find.text('Sign Up'), findsOneWidget);
  });
}