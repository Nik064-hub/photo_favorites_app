import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/favorites_provider.dart';

class FavoritesIcon extends StatelessWidget {
  final String photoId;
  const FavoritesIcon({super.key, required this.photoId});

  @override
  Widget build(BuildContext context) {
    final favorites = context.watch<FavoritesProvider>();
    final isFav = favorites.isFavorite(photoId);

    return IconButton(
      onPressed: () => context.read<FavoritesProvider>().toggleFavorite(photoId),
      icon: Icon(isFav ? Icons.favorite : Icons.favorite_border),
      color: isFav ? Colors.pink : Colors.white,
      tooltip: isFav ? 'Quitar de favoritos' : 'Añadir a favoritos',
    );
  }
}