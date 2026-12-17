# Assignment 3 - Navigation and State

**Name:** Mane Saleh Ali Alyami  **ID:** 445100501

## Navigation map
```
Home ──push──> Profile
     ──push──> Catalog (3 tabs: List | Grid | Favourites)
     │             └─push──> Detail ──dialog "Delete this item?"──> pop(true) back to Catalog
     ──push──> Favourites (Catalog opened on the Favourites tab)
     ──push──> Registration
Drawer (on every top-level screen): Home, Profile, Catalog, Favourites, Registration
```
- Stack navigation uses `Navigator.push` with `MaterialPageRoute` and `Navigator.pop`. No named routes were used.
- `AppDrawer` is its own widget with a `DrawerHeader` and ListTiles.
- Tabs: `DefaultTabController`, `TabBar`, `TabBarView` with 3 tabs.
- Passing data forward: the list opens `DetailScreen(item: item)` through its constructor.
- Returning a result: the Delete button shows an `AlertDialog`; `true` is returned with `await` to the list screen, which removes the item.

## Shared state: favourites
**Version 1 (tag `a3-lifted-state`)**: `CatalogScreen` is a `StatefulWidget` that owns the items and favourites. It passes data down through constructors and receives changes through callbacks, always with `setState`.

**Version 2 (tag `a3-changenotifier`)**: a `ChangeNotifier` called `AppModel` owns the data. Screens read it with `ListenableBuilder` and call its methods (`toggleFavourite`, `removeItem`), which call `notifyListeners()`.

**What changed and why:**
- In version 1 the data lives inside one screen, so other screens (drawer, Home) cannot see it and it is lost when we leave the screen. Detail needed a callback and a local copy to update its heart.
- In version 2 every screen reads the same model, so no callbacks are passed down and the favourites counter (AppBar, tab, drawer, Home) updates immediately everywhere.
- Only shared data is in the model; UI-only values (theme mode, password visibility) stay outside it.

## Screenshots
| Drawer | Tabs |
|---|---|
| ![](lib/screenshots/drawer.png) | ![](lib/screenshots/tabs.png) |

| Detail screen | Delete dialog |
|---|---|
| ![](lib/screenshots/detail.png) | ![](lib/screenshots/dialog.png) |