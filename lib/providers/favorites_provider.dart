import 'package:flutter/foundation.dart';

class FavoritesProvider extends ChangeNotifier {
  final Set<String> _favoriteIds = <String>{};

  bool isFavorite(String photoId) => _favoriteIds.contains(photoId);

  void toggleFavorite(String photoId) {
    if (isFavorite(photoId)) {
      _favoriteIds.remove(photoId);
    } else {
      _favoriteIds.add(photoId);
    }
    notifyListeners();
  }

  List<String> get ids => _favoriteIds.toList(growable: false);
  int get count => _favoriteIds.length;

  void clear() {
    _favoriteIds.clear();
    notifyListeners();
  }
}