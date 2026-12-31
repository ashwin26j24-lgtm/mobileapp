import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../models/models.dart';
import '../widgets/widgets.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({
    super.key,
    this.currentUser,
    this.onSignOut,
  });

  final UserAccount? currentUser;
  final VoidCallback? onSignOut;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          if (currentUser != null) ...[
            Card(
              child: ListTile(
                leading: Icon(
                  currentUser!.isGuest ? Icons.explore_outlined : Icons.person,
                  color: colors.primary,
                ),
                title: Text(currentUser!.fullName),
                subtitle: Text(
                  currentUser!.isGuest ? 'Guest session (offline)' : currentUser!.email,
                ),
                trailing: onSignOut != null
                    ? TextButton(
                        onPressed: onSignOut,
                        child: const Text('Sign Out'),
                      )
                    : null,
              ),
            ),
            const SizedBox(height: 12),
          ],
          Card(
            child: ListTile(
              leading: Icon(Icons.phone_android, color: colors.primary),
              title: const Text(AppConstants.appName),
              subtitle: const Text(
                'Version ${AppConstants.appVersion} (${AppConstants.packageId})',
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: Icon(Icons.wifi_off, color: colors.tertiary),
              title: const Text('Offline-first design'),
              subtitle: const Text('Works without an internet connection on Android.'),
            ),
          ),
          const SizedBox(height: 12),
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Theme Palette',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  SizedBox(height: 8),
                  Text('Navy Blue, White, Saffron, and Green.'),
                  SizedBox(height: 12),
                  TricolorAccentBar(
                    height: 6,
                    borderRadius: BorderRadius.all(Radius.circular(999)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
