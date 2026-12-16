import 'package:flutter/material.dart';

import 'models/fragrance.dart';
import 'models/fragrance_collection.dart';
import 'navigation/app_routes.dart';
import 'screens/catalogue_screen.dart';
import 'screens/collection_detail_screen.dart';
import 'screens/collections_screen.dart';
import 'screens/fragrance_detail_screen.dart';
import 'theme/app_theme.dart';
import 'screens/home_screen.dart';
import 'screens/search_screen.dart';
import 'screens/bag_screen.dart';
import 'screens/profile_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "DOt's",
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.background,
        // Applies Jost to everything that has no custom style (e.g. nav labels).
        // textTheme: GoogleFonts.jostTextTheme(),
      ),
      home: const BottomNavBar(),
      routes: {
        AppRoutes.catalogue: (_) => const CatalogueScreen(),
        AppRoutes.collections: (_) => const CollectionsScreen(),
      },
      onGenerateRoute: (settings) {
        final arguments = settings.arguments;
        final Widget? screen = switch ((settings.name, arguments)) {
          (AppRoutes.fragrance, final Fragrance fragrance) =>
            FragranceDetailScreen(fragrance: fragrance),
          (AppRoutes.collection, final FragranceCollection collection) =>
            CollectionDetailScreen(collection: collection),
          _ => null,
        };

        if (screen == null) return null;
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => screen,
        );
      },
    );
  }
}

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: [
        HomeScreen(onSearchTap: () => _onItemTapped(1)),
        const SearchScreen(),
        const BagScreen(),
        const ProfileScreen(),
      ][_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.card,
        selectedItemColor: AppColors.accent,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_bag), label: 'Bag'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
