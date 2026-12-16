import 'package:flutter/material.dart';

import '../models/fragrance_collection.dart';
import '../navigation/app_routes.dart';
import '../theme/app_theme.dart';
import '../widgets/catalogue_grid_card.dart';
import '../widgets/detail_hero.dart';
import '../widgets/section_heading.dart';

class CollectionDetailScreen extends StatelessWidget {
  const CollectionDetailScreen({super.key, required this.collection});

  final FragranceCollection collection;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          DetailHero(title: collection.name, image: collection.image),
          SliverSafeArea(
            top: false,
            sliver: SliverPadding(
              padding: const EdgeInsets.all(20),
              sliver: SliverMainAxisGroup(
                slivers: [
                  SliverList.list(
                    children: [
                      Text(collection.description, style: AppStyles.body),
                      const SizedBox(height: 20),
                      const SectionHeading(title: 'In this collection'),
                      const SizedBox(height: 12),
                    ],
                  ),
                  SliverGrid.builder(
                    gridDelegate:
                        const SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: 240,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          mainAxisExtent: 210,
                        ),
                    itemCount: collection.fragrances.length,
                    itemBuilder: (context, index) {
                      final fragrance = collection.fragrances[index];
                      return CatalogueGridCard(
                        name: fragrance.name,
                        image: fragrance.image,
                        onTap: () => Navigator.of(context).pushNamed<void>(
                          AppRoutes.fragrance,
                          arguments: fragrance,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
