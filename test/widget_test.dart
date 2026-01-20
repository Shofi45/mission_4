import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mission4/screens/home_screen.dart';

void main() {
  testWidgets('HomeScreen tampil tanpa error', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: HomeScreen(),
      ),
    );

    expect(find.text('Habit Tracker'), findsOneWidget);
  });
}
