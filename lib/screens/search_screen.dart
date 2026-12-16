import 'package:flutter/material.dart';

import '../data/collection_data.dart';
import '../data/fragrance_data.dart';
import '../theme/app_theme.dart';
import '../widgets/collection_card.dart';
import '../widgets/scent_tile.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final searchText = _query.trim().toLowerCase();
    bool matches(String value) => value.toLowerCase().contains(searchText);

    final results = fragranceList
        .where(
          (fragrance) => matches(fragrance.name) || matches(fragrance.notes),
        )
        .toList();
    final collections = collectionList
        .where(
          (collection) =>
              matches(collection.name) ||
              matches(collection.description) ||
              collection.fragrances.any(
                (fragrance) =>
                    matches(fragrance.name) || matches(fragrance.notes),
              ),
        )
        .toList();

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
                    _query = value;
                  });
                },
                decoration: InputDecoration(
                  hintText: 'Search by name, note, or collection',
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
                Tab(text: 'Collections'),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  // Show the matching fragrance cards.
                  results.isEmpty
                      ? const Center(child: Text('No fragrances found'))
                      : ListView.builder(
                          padding: const EdgeInsets.all(20),
                          keyboardDismissBehavior:
                              ScrollViewKeyboardDismissBehavior.onDrag,
                          itemCount: results.length,
                          itemBuilder: (context, index) =>
                              ScentTile(fragrance: results[index]),
                        ),

                  collections.isEmpty
                      ? const Center(child: Text('No collections found'))
                      : CollectionGrid(collections: collections),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
