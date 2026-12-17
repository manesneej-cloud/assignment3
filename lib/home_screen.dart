import 'package:flutter/material.dart';
import 'app_drawer.dart';
import 'app_model.dart';
import 'catalog_screen.dart';
import 'favourites_badge.dart';
import 'profile_screen.dart';
import 'register_screen.dart';
import 'theme_toggle.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // Stack navigation: push a new screen on top of Home.
  void _open(BuildContext context, Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(current: AppPage.home),
      appBar: AppBar(
        title: const Text('Home'),
        actions: const [FavouritesBadge(), ThemeToggleButton()],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _HomeCard(
              icon: Icons.person,
              title: 'Profile card',
              subtitle: 'Assignment 1 - layout',
              onTap: () => _open(context, const ProfileScreen()),
            ),
            _HomeCard(
              icon: Icons.storefront,
              title: 'Catalog',
              subtitle: 'List, grid and favourites (tabs)',
              onTap: () => _open(context, const CatalogScreen()),
            ),
            _HomeCard(
              icon: Icons.favorite,
              title: 'Favourites',
              subtitle: 'Items you marked with a heart',
              onTap: () => _open(context, const CatalogScreen(initialTab: 2)),
              // Live counter: it listens to the shared model.
              trailing: ListenableBuilder(
                listenable: appModel,
                builder: (context, _) => Badge(
                  label: Text('${appModel.favouriteCount}'),
                  isLabelVisible: appModel.favouriteCount > 0,
                  child: const Icon(Icons.chevron_right),
                ),
              ),
            ),
            _HomeCard(
              icon: Icons.app_registration,
              title: 'Registration form',
              subtitle: 'Assignment 2 - forms',
              onTap: () => _open(context, const RegisterScreen()),
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeCard extends StatelessWidget {
  const _HomeCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.trailing,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Icon(icon, color: cs.primary, size: 32),
        title: Text(title, style: tt.titleMedium),
        subtitle: Text(subtitle),
        trailing: trailing ?? const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}