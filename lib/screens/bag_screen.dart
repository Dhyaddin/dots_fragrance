import 'package:flutter/material.dart';

import '../data/bag_data.dart';
import '../theme/app_theme.dart';

class BagScreen extends StatelessWidget {
  const BagScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListenableBuilder(
        listenable: bag,
        builder: (context, child) {
          final lines = bag.lines;
          final count = bag.itemCount;
          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Text('My bag', style: AppStyles.headline1),
              const SizedBox(height: 8),
              if (lines.isEmpty) ...[
                Text('Your bag is empty.', style: AppStyles.headline3),
                const SizedBox(height: 4),
                const Text('Open a fragrance and tap Add to bag.'),
              ] else ...[
                Text(count == 1 ? '1 item' : '$count items'),
                const SizedBox(height: 12),
                for (final line in lines) _BagCard(line: line),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _BagCard extends StatelessWidget {
  const _BagCard({required this.line});

  final BagLine line;

  @override
  Widget build(BuildContext context) {
    final (fragrance: fragrance, quantity: quantity) = line;
    return Card(
      color: AppColors.card,
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    fragrance.image,
                    width: 56,
                    height: 56,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(fragrance.name, style: AppStyles.headline3),
                      Text(fragrance.notes),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                IconButton(
                  onPressed: () => bag.decrease(fragrance),
                  tooltip: 'Decrease quantity of ${fragrance.name}',
                  icon: const Icon(Icons.remove),
                ),
                Semantics(label: 'Quantity', child: Text('$quantity')),
                IconButton(
                  onPressed: () => bag.add(fragrance),
                  tooltip: 'Increase quantity of ${fragrance.name}',
                  icon: const Icon(Icons.add),
                ),
                TextButton(
                  onPressed: () => bag.remove(fragrance),
                  child: const Text('Remove'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
