import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../data/app_media.dart';
import '../data/collection_data.dart';
import '../data/fragrance_data.dart';
import '../navigation/app_routes.dart';
import '../theme/app_theme.dart';
import '../widgets/collection_card.dart';
import '../widgets/featured_fragrance_banner.dart';
import '../widgets/fragrance_pass.dart';
import '../widgets/section_heading.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onSearchTap});

  final VoidCallback onSearchTap;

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
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Good morning', style: AppStyles.body),
                      const SizedBox(height: 4),
                      Text("DOt's Fragrance", style: AppStyles.headline1),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: AppColors.blush,
                    borderRadius: BorderRadius.circular(12),
                    image: DecorationImage(
                      fit: BoxFit.cover,
                      image: const AssetImage(AppMedia.logo),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: onSearchTap,
                borderRadius: BorderRadius.circular(12),
                child: Container(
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
              ),
            ),
            const SizedBox(height: 25),
            const FeaturedFragranceBanner(),
            const SizedBox(height: 25),
            SectionHeading(
              title: 'Our fragrances',
              action: TextButton(
                onPressed: () =>
                    Navigator.of(context).pushNamed<void>(AppRoutes.catalogue),
                child: Text('View all', style: AppStyles.body),
              ),
            ),
            const SizedBox(height: 14),

            LayoutBuilder(
              builder: (context, constraints) {
                final cardWidth = (constraints.maxWidth * 0.88)
                    .clamp(0.0, 300.0)
                    .toDouble();
                return _HorizontalShelf(
                  children: [
                    for (final fragrance in fragranceList)
                      SizedBox(
                        width: cardWidth,
                        child: FragrancePass(
                          name: fragrance.name,
                          notes: fragrance.notes,
                          onTap: () => Navigator.of(context).pushNamed<void>(
                            AppRoutes.fragrance,
                            arguments: fragrance,
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
            const SizedBox(height: 25),
            SectionHeading(
              title: 'Collections',
              action: TextButton(
                onPressed: () =>
                    Navigator.of(context)
                        .pushNamed<void>(AppRoutes.collections),
                child: Text('View collections', style: AppStyles.body),
              ),
            ),
            const SizedBox(height: 14),
            _HorizontalShelf(
              children: [
                for (final collection in collectionList)
                  SizedBox(
                    width: 180,
                    height: 160,
                    child: CollectionCard(collection: collection),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _HorizontalShelf extends StatelessWidget {
  const _HorizontalShelf({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final behavior = ScrollConfiguration.of(context);
    return ScrollConfiguration(
      behavior: behavior.copyWith(
        dragDevices: {...behavior.dragDevices, PointerDeviceKind.mouse},
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 12,
          children: children,
        ),
      ),
    );
  }
}
