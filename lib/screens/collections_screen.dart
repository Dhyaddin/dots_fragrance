import 'package:flutter/material.dart';

import '../data/collection_data.dart';
import '../theme/app_theme.dart';
import '../widgets/collection_card.dart';

class CollectionsScreen extends StatelessWidget {
  const CollectionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('All collections'),
        backgroundColor: AppColors.background,
      ),
      body: const CollectionGrid(collections: collectionList),
    );
  }
}
