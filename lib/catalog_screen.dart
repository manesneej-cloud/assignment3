import 'package:flutter/material.dart';
import 'app_drawer.dart';
import 'app_model.dart';
import 'catalog_item.dart';
import 'detail_screen.dart';
import 'favourites_badge.dart';
import 'item_views.dart';
import 'theme_toggle.dart';

/// VERSION 2 - CHANGENOTIFIER.
/// No state and no callbacks here. The screen just reads the shared
/// model inside a ListenableBuilder and rebuilds when it changes.
class CatalogScreen extends StatelessWidget {
  const CatalogScreen({super.key, this.initialTab = 0});

  final int initialTab; // 0 = List, 1 = Grid, 2 = Favourites

  // Open the detail screen, wait for its result, then update the model.
  Future<void> _openDetail(BuildContext context, CatalogItem item) async {
    final deleted = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => DetailScreen(item: item)), // data passed forward
    );
    if (deleted == true) {
      appModel.removeItem(item);
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      initialIndex: initialTab,
      child: ListenableBuilder(
        listenable: appModel,
        builder: (context, _) {
          final count = appModel.favouriteCount;
          void open(CatalogItem item) => _openDetail(context, item);

          return Scaffold(
            drawer: const AppDrawer(current: AppPage.catalog),
            appBar: AppBar(
              title: const Text('Catalog'),
              actions: const [FavouritesBadge(), ThemeToggleButton()],
              bottom: TabBar(
                tabs: [
                  const Tab(icon: Icon(Icons.view_list), text: 'List'),
                  const Tab(icon: Icon(Icons.grid_view), text: 'Grid'),
                  Tab(
                    icon: Badge(
                      label: Text('$count'),
                      isLabelVisible: count > 0,
                      child: const Icon(Icons.favorite),
                    ),
                    text: 'Favourites',
                  ),
                ],
              ),
            ),
            body: SafeArea(
              child: TabBarView(
                children: [
                  ItemListView(items: appModel.items, favourites: appModel.favourites, onOpen: open),
                  ItemGridView(items: appModel.items, favourites: appModel.favourites, onOpen: open),
                  ItemListView(
                    items: appModel.favouriteItems,
                    favourites: appModel.favourites,
                    onOpen: open,
                    emptyMessage: 'No favourites yet. Open an item and tap the heart.',
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}