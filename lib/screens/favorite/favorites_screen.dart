import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/favorites_provider.dart';
import '../../providers/photos_provider.dart';
import '../../shared/favorites_icon.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favIds = context.watch<FavoritesProvider>().ids;
    final photosProvider = context.watch<PhotosProvider>();

    if (favIds.isEmpty) {
      return const Center(
        child: Text(
          'Aún no tienes favoritos.\nToca el corazón en cualquier foto para añadirla.',
          textAlign: TextAlign.center,
        ),
      );
    }

    final favPhotos = favIds
        .map((id) => photosProvider.byId(id))
        .where((p) => p != null)
        .toList();

    return ListView.separated(
      padding: const EdgeInsets.all(12),
      itemCount: favPhotos.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final p = favPhotos[index]!;
        return ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          leading: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              p.assetPath,
              width: 72,
              height: 72,
              fit: BoxFit.cover,
            ),
          ),
          title: Text(p.title),
          trailing: FavoritesIcon(photoId: p.id),
        );
      },
    );
  }
}