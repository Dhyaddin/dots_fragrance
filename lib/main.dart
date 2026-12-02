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
    SearchScreen(),
    BagScreen(),
    ProfileScreen(),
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

final ValueNotifier<List<Map<String, String>>> bagItems =
ValueNotifier<List<Map<String, String>>>([]);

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
            const FeaturedFragranceBanner(),
            const SizedBox(height: 25),
            // Section title row.
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('Our fragrances', style: AppStyles.headline3),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const CatalogueScreen(),
                      ),
                    );
                  },
                  child: Text('View all', style: AppStyles.body),
                ),
              ],
            ),
            const SizedBox(height: 14),

            // Each tile now has its own image path.
            ...fragranceList.map(
                  (fragrance) => ScentTile(
                name: fragrance['name']!,
                notes: fragrance['notes']!,
                image: fragrance['image']!,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CatalogueScreen extends StatelessWidget {
  const CatalogueScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('All fragrances'),
        backgroundColor: AppColors.background,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(20),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.72,
        ),
        itemCount: fragranceList.length,
        itemBuilder: (context, index) {
          final fragrance = fragranceList[index];

          return FragranceGridCard(
            name: fragrance['name']!,
            notes: fragrance['notes']!,
            image: fragrance['image']!,
          );
        },
      ),
    );
  }
}

// Reusable tile: image box on top, name and notes underneath.
class ScentTile extends StatelessWidget {
  final String name;
  final String notes;
  final String image;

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
      clipBehavior: Clip.antiAlias,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => FragranceDetailScreen(
                  name: name,
                  notes: notes,
                  image: image,
                ),
              ),
            );
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(
                image,
                width: double.infinity,
                height: 180,
                fit: BoxFit.cover,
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
        ),
      ),
    );
  }
}

class FragranceDetailScreen extends StatelessWidget {
  final String name;
  final String notes;
  final String image;

  const FragranceDetailScreen({
    super.key,
    required this.name,
    required this.notes,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 280,
            pinned: true,
            backgroundColor: AppColors.accent,
            foregroundColor: Colors.white,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(name),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    image,
                    fit: BoxFit.cover,
                  ),
                  Container(
                    color: Colors.black.withValues(alpha: 0.3),
                  ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: AppStyles.headline1),
                  const SizedBox(height: 8),
                  Text(
                    'Discover the notes behind this fragrance.',
                    style: AppStyles.body,
                  ),
                  const SizedBox(height: 20),
                  FragrancePass(
                    name: name,
                    notes: notes,
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        bagItems.value = [
                          ...bagItems.value,
                          {
                            'name': name,
                            'notes': notes,
                            'image': image,
                          },
                        ];

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('$name added to your bag')),
                        );
                      },
                      icon: const Icon(Icons.shopping_bag_outlined),
                      label: const Text('Add to bag'),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text('About this scent', style: AppStyles.headline3),
                  const SizedBox(height: 8),
                  Text(
                    'Explore the combination of $notes in $name.',
                    style: AppStyles.body,
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class FragrancePass extends StatelessWidget {
  final String name;
  final String notes;

  const FragrancePass({
    super.key,
    required this.name,
    required this.notes,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.blush,
        borderRadius: BorderRadius.circular(16),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('FRAGRANCE PASS', style: AppStyles.body),
                const SizedBox(height: 8),
                Text(name, style: AppStyles.headline3),
              ],
            ),
          ),

          // The circles and dashed line make a ticket-like divider.
          Row(
            children: [
              const _PassCutout(),
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    const dashWidth = 6.0;
                    const dashSpacing = 4.0;
                    final dashCount =
                    (constraints.maxWidth / (dashWidth + dashSpacing))
                        .floor();

                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List.generate(
                        dashCount,
                            (index) => Container(
                          width: dashWidth,
                          height: 1,
                          color: AppColors.accent,
                        ),
                      ),
                    );
                  },
                ),
              ),
              const _PassCutout(),
            ],
          ),

          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Fragrance notes', style: AppStyles.headline3),
                const SizedBox(height: 6),
                Text(notes, style: AppStyles.body),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PassCutout extends StatelessWidget {
  const _PassCutout();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 16,
      height: 16,
      decoration: const BoxDecoration(
        color: AppColors.background,
        shape: BoxShape.circle,
      ),
    );
  }
}

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String query = '';

  @override
  Widget build(BuildContext context) {
    final results = fragranceList.where((fragrance) {
      final name = fragrance['name']!.toLowerCase();
      final notes = fragrance['notes']!.toLowerCase();
      final searchText = query.trim().toLowerCase();

      return name.contains(searchText) || notes.contains(searchText);
    }).toList();

    return DefaultTabController(
      length: 2,
      child: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
              child: TextField(
                onChanged: (value) {
                  setState(() {
                    query = value;
                  });
                },
                decoration: InputDecoration(
                  hintText: 'Search fragrances or notes',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: AppColors.card,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            const TabBar(
              labelColor: AppColors.text,
              indicatorColor: AppColors.accent,
              tabs: [
                Tab(text: 'Fragrances'),
                Tab(text: 'Scent notes'),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  // Show the matching fragrance cards.
                  results.isEmpty
                      ? const Center(child: Text('No fragrances found'))
                      : ListView(
                    padding: const EdgeInsets.all(20),
                    children: [
                      ...results.map(
                            (fragrance) => ScentTile(
                          name: fragrance['name']!,
                          notes: fragrance['notes']!,
                          image: fragrance['image']!,
                        ),
                      ),
                    ],
                  ),

                  // Show the notes belonging to the matching fragrances.
                  results.isEmpty
                      ? const Center(child: Text('No scent notes found'))
                      : ListView(
                    padding: const EdgeInsets.all(20),
                    children: [
                      ...results.map(
                            (fragrance) => ListTile(
                          title: Text(fragrance['name']!),
                          subtitle: Text(fragrance['notes']!),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class FeaturedFragranceBanner extends StatelessWidget {
  const FeaturedFragranceBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: SizedBox(
        height: 200,
        width: double.infinity,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              'assets/images/1.jpg',
              fit: BoxFit.cover,
            ),

            // Dark overlay makes the white text easier to read.
            Container(
              color: Colors.black.withValues(alpha: 0.35),
            ),

            Positioned(
              left: 20,
              right: 20,
              bottom: 20,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'DISCOVER YOUR SCENT',
                    style: AppStyles.body.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'A fragrance for every moment',
                    style: AppStyles.headline3.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class FragranceGridCard extends StatelessWidget {
  final String name;
  final String notes;
  final String image;

  const FragranceGridCard({
    super.key,
    required this.name,
    required this.notes,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.blush,
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => FragranceDetailScreen(
                name: name,
                notes: notes,
                image: image,
              ),
            ),
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Image.asset(
                image,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Text(
                name,
                style: AppStyles.headline3.copyWith(fontSize: 20),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text('My profile', style: AppStyles.headline1),
          const SizedBox(height: 24),

          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 35,
                  backgroundColor: AppColors.blush,
                  child: Icon(
                    Icons.person,
                    size: 38,
                    color: AppColors.text,
                  ),
                ),
                const SizedBox(height: 12),
                Text('Fragrance lover', style: AppStyles.headline3),
                const SizedBox(height: 4),
                Text('Welcome to DOt’s', style: AppStyles.body),
              ],
            ),
          ),

          const SizedBox(height: 24),
          Text('About DOt’s', style: AppStyles.headline3),
          const SizedBox(height: 8),
          Text(
            'Discover fragrances and explore their scent notes.',
            style: AppStyles.body,
          ),
        ],
      ),
    );
  }
}

class BagScreen extends StatelessWidget {
  const BagScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Text('My bag', style: AppStyles.headline1),
          ),
          Expanded(
            child: ValueListenableBuilder<List<Map<String, String>>>(
              valueListenable: bagItems,
              builder: (context, items, child) {
                if (items.isEmpty) {
                  return const Center(
                    child: Text('Your bag is empty.'),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final item = items[index];

                    return Card(
                      color: AppColors.card,
                      child: ListTile(
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(
                            item['image']!,
                            width: 50,
                            height: 50,
                            fit: BoxFit.cover,
                          ),
                        ),
                        title: Text(item['name']!),
                        subtitle: Text(item['notes']!),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete_outline),
                          tooltip: 'Remove from bag',
                          onPressed: () {
                            final updatedItems =
                            List<Map<String, String>>.from(items);
                            updatedItems.removeAt(index);
                            bagItems.value = updatedItems;
                          },
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}