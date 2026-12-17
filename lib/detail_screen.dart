import 'package:flutter/material.dart';
import 'catalog_item.dart';

/// VERSION 1: receives the item (and callbacks) through its constructor.
class DetailScreen extends StatefulWidget {
  const DetailScreen({
    super.key,
    required this.item,
    required this.isFavourite,
    required this.onToggleFavourite,
  });

  final CatalogItem item;
  final bool isFavourite;
  final VoidCallback onToggleFavourite;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  // Local copy so the heart changes at once on this screen.
  late bool _fav = widget.isFavourite;

  void _toggle() {
    setState(() => _fav = !_fav);
    widget.onToggleFavourite(); // tell the parent
  }

  Future<void> _confirmDelete() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete this item?'),
        content: Text('"${widget.item.title}" will be removed from the catalog.'),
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
    if (confirmed == true && mounted) {
      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final item = widget.item;

    return Scaffold(
      appBar: AppBar(
        title: Text(item.title),
        actions: [
          IconButton(
            tooltip: _fav ? 'Remove from favourites' : 'Add to favourites',
            icon: Icon(_fav ? Icons.favorite : Icons.favorite_border),
            onPressed: _toggle,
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
                    onPressed: _toggle,
                    icon: Icon(_fav ? Icons.favorite : Icons.favorite_border),
                    label: Text(_fav ? 'Remove from favourites' : 'Add to favourites'),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: _confirmDelete,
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
  }
}