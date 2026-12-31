import 'package:flutter_test/flutter_test.dart';

import 'package:civquiz/app.dart';
import 'package:civquiz/widgets/civquiz_logo.dart';

void main() {
  testWidgets('CivQuiz splash screen transitions to onboarding', (tester) async {
    await tester.pumpWidget(const CivQuizApp(showOnboarding: true, showAuth: true));

    expect(find.byType(CivQuizLogo), findsOneWidget);
    expect(find.text('CivQuiz'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 2300));
    await tester.pumpAndSettle();

    expect(find.text('Learn Civic Guides Offline'), findsOneWidget);
  });

  testWidgets('Onboarding walks through three pages to auth screen', (tester) async {
    await tester.pumpWidget(
      const CivQuizApp(showSplash: false, showOnboarding: true, showAuth: true),
    );

    expect(find.text('Learn Civic Guides Offline'), findsOneWidget);
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();

    expect(find.text('Practice With Interactive Quizzes'), findsOneWidget);
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();

    expect(find.text('Track Your Progress Locally'), findsOneWidget);
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    expect(find.text('Continue as Guest'), findsOneWidget);
  });

  testWidgets('Guest login enters app shell', (tester) async {
    await tester.pumpWidget(
      const CivQuizApp(showSplash: false, showOnboarding: false, showAuth: true),
    );

    await tester.tap(find.text('Continue as Guest'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome, Guest Learner'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Quizzes'), findsOneWidget);
    expect(find.text('Progress'), findsOneWidget);
    expect(find.text('About'), findsOneWidget);
  });

  testWidgets('CivQuiz app shell renders navigation directly', (tester) async {
    await tester.pumpWidget(
      const CivQuizApp(showSplash: false, showOnboarding: false, showAuth: false),
    );
    expect(find.text('CivQuiz'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Quizzes'), findsOneWidget);
    expect(find.text('Progress'), findsOneWidget);
    expect(find.text('About'), findsOneWidget);
  });
}
