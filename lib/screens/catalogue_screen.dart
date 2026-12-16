import 'package:flutter/material.dart';

import '../data/fragrance_data.dart';
import '../navigation/app_routes.dart';
import '../theme/app_theme.dart';
import '../widgets/catalogue_grid_card.dart';

class CatalogueScreen extends StatelessWidget {
  const CatalogueScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final fragrances = fragranceList;

    final grid = GridView.builder(
      padding: const EdgeInsets.all(20),
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 240,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        mainAxisExtent: 210,
      ),
      itemCount: fragrances.length,
      itemBuilder: (context, index) {
        final fragrance = fragrances[index];

        return CatalogueGridCard(
          name: fragrance.name,
          image: fragrance.image,
          onTap: () =>
              Navigator.of(context)
                  .pushNamed<void>(AppRoutes.fragrance, arguments: fragrance),
        );
      },
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('All fragrances'),
        backgroundColor: AppColors.background,
      ),
      body: grid,
    );
  }
}
