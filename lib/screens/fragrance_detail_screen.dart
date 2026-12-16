import 'package:flutter/material.dart';

import '../data/bag_data.dart';
import '../models/fragrance.dart';
import '../theme/app_theme.dart';
import '../widgets/detail_hero.dart';
import '../widgets/fragrance_pass.dart';
import '../widgets/section_heading.dart';

class FragranceDetailScreen extends StatelessWidget {
  const FragranceDetailScreen({super.key, required this.fragrance});

  final Fragrance fragrance;

  @override
  Widget build(BuildContext context) {
    final Fragrance(:name, :notes, :image, :description, :sampleCode) =
        fragrance;
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          DetailHero(title: name, image: image),
          SliverSafeArea(
            top: false,
            sliver: SliverPadding(
              padding: const EdgeInsets.all(20),
              sliver: SliverList.list(
                children: [
                  const SectionHeading(title: 'About this scent'),
                  const SizedBox(height: 8),
                  Text(description, style: AppStyles.body),
                  const SizedBox(height: 24),
                  FragrancePass(
                    name: name,
                    notes: notes,
                    sampleCode: sampleCode,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: () {
                      bagItems.value = [
                        ...bagItems.value,
                        {'name': name, 'notes': notes, 'image': image},
                      ];
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('$name added to your bag')),
                      );
                    },
                    icon: const Icon(Icons.shopping_bag_outlined),
                    label: const Text('Add to bag'),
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
