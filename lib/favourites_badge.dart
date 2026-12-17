import 'package:flutter/material.dart';
import 'app_model.dart';

/// Heart icon with a counter. It listens to the model, so it updates
/// immediately on every screen where it is placed.
class FavouritesBadge extends StatelessWidget {
  const FavouritesBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: appModel,
      builder: (context, _) {
        final count = appModel.favouriteCount;
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Badge(
            label: Text('$count'),
            isLabelVisible: count > 0,
            child: const Icon(Icons.favorite),
          ),
        );
      },
    );
  }
}