import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class AppColors {
  static const Color background = Color(0xFFECE6F0);
  static const Color card = Color(0xFFF3EEF6);
  static const Color text = Color(0xFF3B2A4A);
  static const Color accent = Color(0xFF7B6A9B);
  static const Color blush = Color(0xFFDCC8CF);
  static const Color imageBox = Color(0xFFCDB9DC);
}

// Text styles. They are "static final" (not const) because GoogleFonts
// creates the font at runtime. Cormorant Garamond = headings, Jost = body.
class AppStyles {
  static final TextStyle headline1 = GoogleFonts.cormorantGaramond(
    fontSize: 38,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.5,
    color: AppColors.text,
  );
  static final TextStyle headline3 = GoogleFonts.cormorantGaramond(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.3,
    color: AppColors.text,
  );
  static final TextStyle body = GoogleFonts.jost(
    fontSize: 14,
    fontWeight: FontWeight.w300,
    letterSpacing: 0.6,
    color: AppColors.accent,
  );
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

  static const List<Widget> _screens = [
    HomeScreen(),
    Center(child: Text('Search')),
    Center(child: Text('Bag')),
    Center(child: Text('Profile')),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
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
          BottomNavigationBarItem(
              icon: Icon(Icons.shopping_bag), label: 'Bag'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

final List<Map<String, String>> fragranceList = [
  {
    'name': 'Violet Hour',
    'notes': 'Violet, cedar, musk',
    'image': 'assets/images/2.jpg',
  },
  {
    'name': 'Green Tea',
    'notes': 'Tea leaf, fig, moss',
    'image': 'assets/images/3.jpg',
  },
  {
    'name': 'Amber Night',
    'notes': 'Amber, vanilla, wood',
    'image': 'assets/images/4.jpg',
  },
];

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          children: [
            // Header: greeting + title on the left, logo on the right.
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Good morning', style: AppStyles.body),
                    const SizedBox(height: 4),
                    Text("DOt's Fragrance", style: AppStyles.headline1),
                  ],
                ),
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: AppColors.blush,
                    borderRadius: BorderRadius.circular(12),
                    image: DecorationImage(
                      fit: BoxFit.cover,
                      image: const AssetImage('assets/images/logo.jpg'),
                      onError: (error, stackTrace) {},
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Search bar (look only).
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.search, color: AppColors.accent),
                  const SizedBox(width: 10),
                  Text('Search fragrances', style: AppStyles.body),
                ],
              ),
            ),
            const SizedBox(height: 25),

            // Section title row.
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('Our fragrances', style: AppStyles.headline3),
                Text('View all', style: AppStyles.body),
              ],
            ),
            const SizedBox(height: 14),

            // Each tile now has its own image path.
            const ScentTile(
              name: 'Violet Hour',
              notes: 'Violet, cedar, musk',
              image: 'assets/images/2.jpg',
            ),
            const ScentTile(
              name: 'Green Tea',
              notes: 'Tea leaf, fig, moss',
              image: 'assets/images/3.jpg',
            ),
            const ScentTile(
              name: 'Amber Night',
              notes: 'Amber, vanilla, wood',
              image: 'assets/images/4.jpg4',
            ),
          ],
        ),
      ),
    );
  }
}

// Reusable tile: image box on top, name and notes underneath.
class ScentTile extends StatelessWidget {
  final String name;
  final String notes;
  final String image; // asset path of this fragrance's picture

  const ScentTile({
    super.key,
    required this.name,
    required this.notes,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: AppColors.blush,
        borderRadius: BorderRadius.circular(16),
      ),
      // clipBehavior makes the image follow the rounded corners of the tile.
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image box: shows lilac until the picture file exists.
          Container(
            width: double.infinity,
            height: 180,
            decoration: BoxDecoration(
              color: AppColors.imageBox,
              image: DecorationImage(
                fit: BoxFit.cover,
                image: AssetImage(image),
                onError: (error, stackTrace) {},
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: AppStyles.headline3),
                const SizedBox(height: 2),
                Text(notes, style: AppStyles.body),
              ],
            ),
          ),
        ],
      ),
    );
  }
}