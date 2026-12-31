import 'package:material_ui/material_ui.dart';

class QuizzesScreen extends StatelessWidget {
  const QuizzesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Quizzes')),
      body: const Center(
        child: Text('Offline quiz modules will appear here.'),
      ),
    );
  }
}
