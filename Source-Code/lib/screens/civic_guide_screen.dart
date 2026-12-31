import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

/// Offline civic guide tab displaying core learning modules.
class CivicGuideScreen extends StatelessWidget {
  const CivicGuideScreen({super.key});

  static const List<({String title, String subtitle, IconData icon})> _topics = [
    (
      title: 'Indian Constitution Basics',
      subtitle: 'Preamble, key features, and constitutional framework.',
      icon: Icons.gavel_outlined,
    ),
    (
      title: 'Fundamental Rights & Duties',
      subtitle: 'Citizen protections and civic responsibilities.',
      icon: Icons.balance_outlined,
    ),
    (
      title: 'Parliament & Governance',
      subtitle: 'Union executive, legislature, and judiciary overview.',
      icon: Icons.account_balance_outlined,
    ),
    (
      title: 'Local Self-Government',
      subtitle: 'Panchayati Raj institutions and municipal bodies.',
      icon: Icons.location_city_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Civic Guide')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Icon(Icons.menu_book_rounded, color: colors.primary, size: 32),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      'Offline civic reference topics ready to explore anytime.',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          ..._topics.map(
            (topic) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Card(
                child: ListTile(
                  leading: Icon(topic.icon, color: AppColors.saffronDeep),
                  title: Text(
                    topic.title,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Text(topic.subtitle),
                  trailing: const Icon(Icons.chevron_right),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
