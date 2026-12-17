import 'package:flutter/material.dart';
import 'app_model.dart';
import 'catalog_item.dart';

/// VERSION 2: only the item comes through the constructor.
/// The favourite state is read from (and written to) the shared model,
/// so no callbacks are needed.
class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.item});

  final CatalogItem item;

  Future<void> _confirmDelete(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete this item?'),
        content: Text('"${item.title}" will be removed from the catalog.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    // Send the answer back to the list screen.
    if (confirmed == true && context.mounted) {
      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return ListenableBuilder(
      listenable: appModel,
      builder: (context, _) {
        final fav = appModel.isFavourite(item);

        return Scaffold(
          appBar: AppBar(
            title: Text(item.title),
            actions: [
              IconButton(
                tooltip: fav ? 'Remove from favourites' : 'Add to favourites',
                icon: Icon(fav ? Icons.favorite : Icons.favorite_border),
                onPressed: () => appModel.toggleFavourite(item),
              ),
            ],
          ),
          body: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 500),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircleAvatar(
                        radius: 48,
                        backgroundColor: cs.primaryContainer,
                        foregroundColor: cs.onPrimaryContainer,
                        child: Icon(item.icon, size: 48),
                      ),
                      const SizedBox(height: 16),
                      Text(item.title, style: tt.headlineMedium),
                      const SizedBox(height: 4),
                      Text(
                        item.subtitle,
                        style: tt.bodyLarge?.copyWith(color: cs.onSurfaceVariant),
                      ),
                      const SizedBox(height: 8),
                      Text('${item.price.toStringAsFixed(0)} SAR', style: tt.titleLarge),
                      const SizedBox(height: 24),
                      FilledButton.icon(
                        onPressed: () => appModel.toggleFavourite(item),
                        icon: Icon(fav ? Icons.favorite : Icons.favorite_border),
                        label: Text(fav ? 'Remove from favourites' : 'Add to favourites'),
                      ),
                      const SizedBox(height: 12),
                      OutlinedButton.icon(
                        onPressed: () => _confirmDelete(context),
                        icon: const Icon(Icons.delete_outline),
                        label: const Text('Delete item'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}