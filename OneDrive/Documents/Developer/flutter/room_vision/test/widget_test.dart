import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:room_vision/main.dart';

Future<void> _startOnboarding(WidgetTester tester) async {
  await tester.pumpWidget(const DecorAI());
  await tester.pump(const Duration(seconds: 1));
  await tester.pumpAndSettle();
}

Future<void> _advanceToLogin(WidgetTester tester) async {
  await _startOnboarding(tester);
  await tester.tap(find.text('Next'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Next'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Get Started'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('splash, onboarding, signup, and dashboard flow works', (
    tester,
  ) async {
    await tester.pumpWidget(const DecorAI());
    expect(find.text('DecorAI'), findsOneWidget);
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(find.text('Beautiful Home Starts Here'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Visualize Before You Buy'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('AI Recommendations'), findsOneWidget);

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    expect(find.text('Welcome Back'), findsOneWidget);

    await tester.ensureVisible(find.text('Sign Up'));
    await tester.tap(find.text('Sign Up'));
    await tester.pumpAndSettle();
    expect(find.text('Create Account'), findsOneWidget);

    final fields = find.byType(TextField);
    await tester.enterText(fields.at(0), 'Decor AI User');
    await tester.enterText(fields.at(1), 'user@example.com');
    await tester.enterText(fields.at(2), 'password123');
    await tester.enterText(fields.at(3), 'password123');

    await tester.ensureVisible(find.text('Sign Up  →'));
    await tester.tap(find.text('Sign Up  →'));
    await tester.pumpAndSettle();
    expect(find.text('Welcome to DecorAI'), findsOneWidget);
  });

  testWidgets('valid login opens the dashboard', (tester) async {
    await _advanceToLogin(tester);

    final fields = find.byType(TextField);
    await tester.enterText(fields.at(0), 'user@example.com');
    await tester.enterText(fields.at(1), 'password123');
    await tester.ensureVisible(find.text('Log In  →'));
    await tester.tap(find.text('Log In  →'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome to DecorAI'), findsOneWidget);
  });
}
