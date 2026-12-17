import 'package:flutter/material.dart';
import 'catalog_item.dart';

/// Shows items as cards in a ListView. It only displays what it is given;
/// it owns no state.
class ItemListView extends StatelessWidget {
  const ItemListView({
    super.key,
    required this.items,
    required this.favourites,
    required this.onOpen,
    this.emptyMessage = 'Nothing here yet',
  });

  final List<CatalogItem> items;
  final Set<String> favourites; // titles of favourite items
  final void Function(CatalogItem item) onOpen;
  final String emptyMessage;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    if (items.isEmpty) {
      return Center(child: Text(emptyMessage, style: tt.bodyLarge));
    }
    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: ListTile(
            onTap: () => onOpen(item),
            leading: CircleAvatar(
              backgroundColor: cs.primaryContainer,
              foregroundColor: cs.onPrimaryContainer,
              child: Icon(item.icon),
            ),
            title: Text(item.title, style: tt.titleMedium),
            subtitle: Text(item.subtitle),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (favourites.contains(item.title)) ...[
                  Icon(Icons.favorite, color: cs.error, size: 18),
                  const SizedBox(width: 6),
                ],
                Text('${item.price.toStringAsFixed(0)} SAR', style: tt.labelLarge),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// Same items shown in a GridView.
class ItemGridView extends StatelessWidget {
  const ItemGridView({
    super.key,
    required this.items,
    required this.favourites,
    required this.onOpen,
  });

  final List<CatalogItem> items;
  final Set<String> favourites;
  final void Function(CatalogItem item) onOpen;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return GridView.extent(
      maxCrossAxisExtent: 200,
      padding: const EdgeInsets.all(12),
      mainAxisSpacing: 10,
      crossAxisSpacing: 10,
      childAspectRatio: 0.95,
      children: items.map((item) {
        final isFav = favourites.contains(item.title);
        return Card(
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () => onOpen(item),
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(item.icon, size: 40, color: cs.primary),
                  const SizedBox(height: 8),
                  Text(item.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: tt.titleSmall),
                  Text(
                    item.subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('${item.price.toStringAsFixed(0)} SAR', style: tt.labelLarge),
                      if (isFav) ...[
                        const SizedBox(width: 6),
                        Icon(Icons.favorite, color: cs.error, size: 16),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}