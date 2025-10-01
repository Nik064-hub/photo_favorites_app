import 'package:flutter/foundation.dart';
import '../models/photo.dart';

class PhotosProvider extends ChangeNotifier {
  final List<Photo> _photos = [];

  void bootstrap() {
    if (_photos.isNotEmpty) return;

    for (int i = 1; i <= 8; i++) {
      _photos.add(
        Photo(
          id: i.toString(),
          title: 'Foto $i',
          assetPath: 'assets/foto$i.png',
        ),
      );
    }
    notifyListeners();
  }

  List<Photo> get all => List.unmodifiable(_photos);

  Photo? byId(String id) {
    try {
      return _photos.firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }
}