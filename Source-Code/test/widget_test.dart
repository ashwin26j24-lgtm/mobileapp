import 'package:flutter_test/flutter_test.dart';

import 'package:civquiz/app.dart';
import 'package:civquiz/services/civic_category_service.dart';
import 'package:civquiz/widgets/civquiz_logo.dart';

void main() {
  test('CivicCategoryService exposes ten Indian civic categories', () {
    const service = CivicCategoryService();
    final all = service.getAll();
    expect(all.length, 10);
    expect(service.search('RTI').single.id, 'public-admin-rti');
  });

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

  testWidgets('Guest login enters five-tab app shell', (tester) async {
    await tester.pumpWidget(
      const CivQuizApp(showSplash: false, showOnboarding: false, showAuth: true),
    );

    await tester.tap(find.text('Continue as Guest'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome, Guest Learner'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Civic Guide'), findsOneWidget);
    expect(find.text('Quiz'), findsOneWidget);
    expect(find.text('Progress'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
  });

  testWidgets('Home dashboard displays welcome banner, daily challenge, and scores',
      (tester) async {
    await tester.pumpWidget(
      const CivQuizApp(showSplash: false, showOnboarding: false, showAuth: false),
    );

    expect(find.text('Build your civic knowledge every day'), findsOneWidget);
    expect(find.text('Daily Challenge'), findsOneWidget);
    expect(find.text('Constitution Quick Check'), findsOneWidget);
    expect(find.text('Recent Quiz Scores'), findsOneWidget);
    expect(find.text('No quiz scores yet'), findsOneWidget);
  });

  testWidgets('Five navigation tabs switch screens', (tester) async {
    await tester.pumpWidget(
      const CivQuizApp(showSplash: false, showOnboarding: false, showAuth: false),
    );

    expect(find.text('CivQuiz'), findsOneWidget);

    await tester.tap(find.text('Civic Guide'));
    await tester.pumpAndSettle();
    expect(find.text('10 Indian Civic Categories'), findsOneWidget);
    expect(find.text('Indian Constitution'), findsOneWidget);

    await tester.tap(find.text('Quiz'));
    await tester.pumpAndSettle();
    expect(find.text('Offline quiz modules will appear here.'), findsOneWidget);

    await tester.tap(find.text('Progress'));
    await tester.pumpAndSettle();
    expect(find.text('No saved quiz attempts yet.'), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Theme Palette'), findsOneWidget);
  });
}
