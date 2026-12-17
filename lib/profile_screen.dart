
import 'app_drawer.dart';
import 'favourites_badge.dart';
import 'package:flutter/material.dart';
import 'theme_toggle.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Only theme values are used here: no Colors.xxx in screen widgets.
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Scaffold(
      drawer: const AppDrawer(current: AppPage.profile),
      appBar: AppBar(
        title: const Text('Profile Card'),
       actions: const [FavouritesBadge(), ThemeToggleButton()],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: Container(
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: cs.surfaceContainerHighest,
                  border: Border.all(color: cs.primary, width: 2),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: cs.shadow.withValues(alpha: 0.25),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        ClipOval(
                          child: Image.network(
                            'https://i.pravatar.cc/300?img=12',
                            width: 120,
                            height: 120,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stack) => Container(
                              width: 120,
                              height: 120,
                              color: cs.primaryContainer,
                              child: Icon(Icons.person, size: 70, color: cs.onPrimaryContainer),
                            ),
                          ),
                        ),
                        Positioned(
                          right: 0,
                          bottom: 0,
                          child: CircleAvatar(
                            radius: 16,
                            backgroundColor: cs.tertiary,
                            child: Icon(Icons.verified, size: 18, color: cs.onTertiary),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Mane Saleh Ali Alyami',
                      textAlign: TextAlign.center,
                      style: tt.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Computer Science Student',
                      style: tt.bodyLarge?.copyWith(color: cs.onSurfaceVariant),
                    ),
                    const Divider(height: 32),
                    const _ContactRow(icon: Icons.email, text: 'maneSaleh@example.com'),
                    const _ContactRow(icon: Icons.phone, text: '+966 530073494'),
                    const _ContactRow(icon: Icons.location_on, text: 'Najran, Saudi Arabia'),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ContactRow extends StatelessWidget {
  final IconData icon;
  final String text;
  const _ContactRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, color: cs.primary),
          const SizedBox(width: 12),
          // Expanded gives the Text the remaining width of the Row, so a long
          // text is cut with "..." instead of overflowing on narrow screens.
          Expanded(
            child: Text(text, style: tt.bodyMedium, overflow: TextOverflow.ellipsis),
          ),
        ],
      ),
    );
  }
}