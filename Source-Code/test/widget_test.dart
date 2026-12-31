import 'package:flutter_test/flutter_test.dart';

import 'package:civquiz/app.dart';
import 'package:civquiz/widgets/civquiz_logo.dart';

void main() {
  testWidgets('CivQuiz splash screen animates and transitions to app shell', (tester) async {
    await tester.pumpWidget(const CivQuizApp());

    expect(find.byType(CivQuizLogo), findsOneWidget);
    expect(find.text('CivQuiz'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 2300));
    await tester.pumpAndSettle();

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Quizzes'), findsOneWidget);
    expect(find.text('Progress'), findsOneWidget);
    expect(find.text('About'), findsOneWidget);
  });

  testWidgets('CivQuiz app shell renders navigation directly', (tester) async {
    await tester.pumpWidget(const CivQuizApp(showSplash: false));
    expect(find.text('CivQuiz'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Quizzes'), findsOneWidget);
    expect(find.text('Progress'), findsOneWidget);
    expect(find.text('About'), findsOneWidget);
  });
}
