import 'package:flutter/material.dart';

import '../models/fragrance_collection.dart';
import '../navigation/app_routes.dart';
import 'catalogue_grid_card.dart';

class CollectionCard extends StatelessWidget {
  const CollectionCard({super.key, required this.collection});

  final FragranceCollection collection;

  @override
  Widget build(BuildContext context) {
    return CatalogueGridCard(
      name: collection.name,
      image: collection.image,
      onTap: () =>
          Navigator.of(context)
              .pushNamed<void>(AppRoutes.collection, arguments: collection),
    );
  }
}

class CollectionGrid extends StatelessWidget {
  const CollectionGrid({super.key, required this.collections});

  final List<FragranceCollection> collections;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(20),
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 240,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        mainAxisExtent: 210,
      ),
      itemCount: collections.length,
      itemBuilder: (context, index) =>
          CollectionCard(collection: collections[index]),
    );
  }
}
