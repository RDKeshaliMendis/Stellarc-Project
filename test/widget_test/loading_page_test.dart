import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stellarc/views/loading_page.dart';

void main() {

  Widget createWidget() {
    return const MaterialApp(
      home: LoadingScreen(),
    );
  }

  /// test 1: UI loads correctly
  testWidgets('should display logo and progress bar', (tester) async {
    await tester.pumpWidget(createWidget());

    // logo
    expect(find.byType(Image), findsOneWidget);

    // progress bar
    expect(find.byType(LinearProgressIndicator), findsOneWidget);
  });

  /// test 2: progress starts at 0
  testWidgets('should start with initial progress', (tester) async {
    await tester.pumpWidget(createWidget());

    final progressBar =
        tester.widget<LinearProgressIndicator>(
            find.byType(LinearProgressIndicator));

    expect(progressBar.value, 0.0);
  });

  /// test 3: progress updates over time
  testWidgets('should update progress over time', (tester) async {
    await tester.pumpWidget(createWidget());

    // move time forward (500ms)
    await tester.pump(const Duration(milliseconds: 500));

    final progressBar =
        tester.widget<LinearProgressIndicator>(
            find.byType(LinearProgressIndicator));

    expect(progressBar.value! > 0.0, true);
  });

  /// test 4: navigate after completion
testWidgets('should navigate to next screen when complete', (tester) async {
  await tester.pumpWidget(
    const MaterialApp(
      home: LoadingScreen(
        nextScreen: Scaffold(
          body: Text('Next Screen'),
        ),
      ),
    ),
  );

  // the timer run fully
  await tester.pump(const Duration(seconds: 6));

  // navigation complete
  await tester.pumpAndSettle();

  expect(find.text('Next Screen'), findsOneWidget);
});
}