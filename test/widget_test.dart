import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:healthmateapp/main.dart'; // <-- Update to your new project name

void main() {
  testWidgets('App launches and shows HomeScreen', (WidgetTester tester) async {
    // Build the app
    await tester.pumpWidget(const HealthMateApp());

    // Verify that the welcome screen (HomeScreen) is displayed
    expect(find.byType(Scaffold), findsOneWidget);

    // Verify that the "Get Started" button exists
    expect(find.text('Get Started'), findsOneWidget);
  });
}
