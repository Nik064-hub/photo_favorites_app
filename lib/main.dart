import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'models/photo.dart';
import 'providers/favorites_provider.dart';
import 'providers/photos_provider.dart';
import 'screens/home/home_screen.dart';
import 'screens/favorite/favorites_screen.dart';

void main() {
  runApp(const PhotoApp());
}

class PhotoApp extends StatelessWidget {
  const PhotoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => PhotosProvider()..bootstrap()),
        ChangeNotifierProvider(create: (_) => FavoritesProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Photo Favorites',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
          useMaterial3: true,
        ),
        home: const _RootScaffold(),
      ),
    );
  }
}

class _RootScaffold extends StatefulWidget {
  const _RootScaffold({super.key});

  @override
  State<_RootScaffold> createState() => _RootScaffoldState();
}

class _RootScaffoldState extends State<_RootScaffold> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final screens = const [
      HomeScreen(),
      FavoritesScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(_index == 0 ? 'Photos' : 'Favorites'),
        centerTitle: true,
      ),
      body: screens[_index],
      bottomNavigationBar: BottomAppBar(
        height: 64,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            IconButton.filledTonal(
              tooltip: 'All Photos',
              onPressed: () => setState(() => _index = 0),
              icon: const Icon(Icons.photo_library_outlined),
              selectedIcon: const Icon(Icons.photo_library),
              isSelected: _index == 0,
            ),
            IconButton.filledTonal(
              tooltip: 'Favorites',
              onPressed: () => setState(() => _index = 1),
              icon: const Icon(Icons.favorite_border),
              selectedIcon: const Icon(Icons.favorite),
              isSelected: _index == 1,
            ),
          ],
        ),
      ),
    );
  }
}