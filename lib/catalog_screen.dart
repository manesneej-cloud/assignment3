import 'package:flutter/material.dart';
import 'app_drawer.dart';
import 'catalog_item.dart';
import 'detail_screen.dart';
import 'item_views.dart';
import 'theme_toggle.dart';

/// VERSION 1 - LIFTED STATE.
/// This StatefulWidget is the PARENT: it owns the item list and the
/// favourites. It passes data DOWN (constructors) and gets changes UP
/// (callbacks). Every change goes through setState.
class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  final List<CatalogItem> _items = List.of(sampleItems);
  final Set<String> _favourites = {}; // titles of favourite items

  void _toggleFavourite(CatalogItem item) {
    setState(() {
      if (!_favourites.remove(item.title)) {
        _favourites.add(item.title);
      }
    });
  }

  // Open the detail screen, wait for its result, then update the list.
  Future<void> _openDetail(CatalogItem item) async {
    final deleted = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => DetailScreen(
          item: item, // data passed forward
          isFavourite: _favourites.contains(item.title),
          onToggleFavourite: () => _toggleFavourite(item), // callback up
        ),
      ),
    );

    if (deleted == true && mounted) {
      setState(() {
        _items.remove(item);
        _favourites.remove(item.title);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final favItems = _items.where((i) => _favourites.contains(i.title)).toList();
    final count = _favourites.length;

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        drawer: const AppDrawer(current: AppPage.catalog),
        appBar: AppBar(
          title: const Text('Catalog'),
          actions: const [ThemeToggleButton()],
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
              ItemListView(items: _items, favourites: _favourites, onOpen: _openDetail),
              ItemGridView(items: _items, favourites: _favourites, onOpen: _openDetail),
              ItemListView(
                items: favItems,
                favourites: _favourites,
                onOpen: _openDetail,
                emptyMessage: 'No favourites yet. Open an item and tap the heart.',
              ),
            ],
          ),
        ),
      ),
    );
  }
}