import 'package:flutter/foundation.dart';
import 'catalog_item.dart';

/// VERSION 2 - CHANGENOTIFIER.
/// One shared model that owns the catalog items and the favourites.
/// Any screen can read it, and when it changes it calls notifyListeners()
/// so every screen listening to it rebuilds.
/// (Only shared data lives here. UI-only values stay in the screens.)
class AppModel extends ChangeNotifier {
  final List<CatalogItem> _items = List.of(sampleItems);
  final Set<String> _favourites = {}; // titles of favourite items

  List<CatalogItem> get items => List.unmodifiable(_items);
  Set<String> get favourites => Set.unmodifiable(_favourites);
  List<CatalogItem> get favouriteItems =>
      _items.where((i) => _favourites.contains(i.title)).toList();
  int get favouriteCount => _favourites.length;

  bool isFavourite(CatalogItem item) => _favourites.contains(item.title);

  void toggleFavourite(CatalogItem item) {
    if (!_favourites.remove(item.title)) {
      _favourites.add(item.title);
    }
    notifyListeners();
  }

  void removeItem(CatalogItem item) {
    _items.remove(item);
    _favourites.remove(item.title);
    notifyListeners();
  }
}

/// The single instance that all screens share.
final AppModel appModel = AppModel();