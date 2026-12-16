import 'package:flutter/material.dart';

import '../data/bag_data.dart';
import '../theme/app_theme.dart';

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
                  return const Center(child: Text('Your bag is empty.'));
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
                            final updatedItems = List<Map<String, String>>.from(
                              items,
                            );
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
