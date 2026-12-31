import 'package:flutter_test/flutter_test.dart';

import 'package:civquiz/app.dart';

void main() {
  testWidgets('CivQuiz app shell renders navigation', (tester) async {
    await tester.pumpWidget(const CivQuizApp());
    expect(find.text('CivQuiz'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Quizzes'), findsOneWidget);
    expect(find.text('Progress'), findsOneWidget);
    expect(find.text('About'), findsOneWidget);
  });
}
