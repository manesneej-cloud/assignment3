import 'package:flutter/material.dart';
import 'app_model.dart';
import 'catalog_screen.dart';
import 'home_screen.dart';
import 'profile_screen.dart';
import 'register_screen.dart';

enum AppPage { home, profile, catalog, favourites, register }

/// The drawer is its own widget. Every top-level screen uses it.
class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key, required this.current});

  final AppPage current; // highlights the screen we are on

  Widget _screenFor(AppPage page) {
    switch (page) {
      case AppPage.home:
        return const HomeScreen();
      case AppPage.profile:
        return const ProfileScreen();
      case AppPage.catalog:
        return const CatalogScreen();
      case AppPage.favourites:
        return const CatalogScreen(initialTab: 2); // opens the Favourites tab
      case AppPage.register:
        return const RegisterScreen();
    }
  }

  void _go(BuildContext context, AppPage page) {
    Navigator.pop(context); // close the drawer
    if (page == current) return;
    if (page == AppPage.home) {
      // Going Home: clear the whole stack and start again from Home.
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => _screenFor(page)),
        (route) => false,
      );
      return;
    }
    // Replace this screen so top-level screens do not pile up on the stack.
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => _screenFor(page)),
    );
  }

  Widget _tile(BuildContext context, AppPage page, IconData icon, String label) {
    return ListTile(
      leading: Icon(icon),
      title: Text(label),
      selected: current == page,
      onTap: () => _go(context, page),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: cs.primaryContainer),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 26,
                  backgroundColor: cs.primary,
                  foregroundColor: cs.onPrimary,
                  child: const Icon(Icons.person, size: 30),
                ),
                const SizedBox(height: 10),
                Text(
                  'Mane Saleh Ali Alyami',
                  style: tt.titleMedium?.copyWith(color: cs.onPrimaryContainer),
                ),
                Text(
                  'Navigation and State',
                  style: tt.bodySmall?.copyWith(color: cs.onPrimaryContainer),
                ),
              ],
            ),
          ),
          _tile(context, AppPage.home, Icons.home, 'Home'),
          _tile(context, AppPage.profile, Icons.person, 'Profile'),
          _tile(context, AppPage.catalog, Icons.storefront, 'Catalog'),
          // Favourites tile with a live counter from the shared model.
          ListenableBuilder(
            listenable: appModel,
            builder: (context, _) {
              final count = appModel.favouriteCount;
              return ListTile(
                leading: const Icon(Icons.favorite),
                title: const Text('Favourites'),
                trailing: count > 0 ? Badge(label: Text('$count')) : null,
                selected: current == AppPage.favourites,
                onTap: () => _go(context, AppPage.favourites),
              );
            },
          ),
          _tile(context, AppPage.register, Icons.app_registration, 'Registration'),
        ],
      ),
    );
  }
}