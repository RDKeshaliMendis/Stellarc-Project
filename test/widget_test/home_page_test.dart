import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stellarc/views/home_page.dart';

void main() {

  Widget createHomeScreen() {
    return const MaterialApp(
      home: MediaQuery(
        data: MediaQueryData(size: Size(800, 1200)),
        child: HomeScreen(),
      ),
    );
  }

  testWidgets('should load HomeScreen correctly', (tester) async {
    await tester.pumpWidget(createHomeScreen());
    await tester.pump();

    expect(find.text('Stellarc'), findsOneWidget);
  });

  testWidgets('should show loading indicator initially', (tester) async {
    await tester.pumpWidget(createHomeScreen());
    await tester.pump();

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('should display feature buttons', (tester) async {
    await tester.pumpWidget(createHomeScreen());
    await tester.pump();

    expect(find.byKey(const Key('nasa-gallery-btn')), findsOneWidget);
    expect(find.byKey(const Key('star-quiz-btn')), findsOneWidget);
    expect(find.byKey(const Key('my-gallery-btn')), findsOneWidget);
  });

  testWidgets('should show bottom navigation items', (tester) async {
    await tester.pumpWidget(createHomeScreen());
    await tester.pump();

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);
  });

  testWidgets('should show profile icon button', (tester) async {
    await tester.pumpWidget(createHomeScreen());
    await tester.pump();

    expect(find.byKey(const Key('profile-btn')), findsOneWidget);
  });

  testWidgets('should show menu button', (tester) async {
    await tester.pumpWidget(createHomeScreen());
    await tester.pump();

    expect(find.byKey(const Key('menu-btn')), findsOneWidget);
  });
}