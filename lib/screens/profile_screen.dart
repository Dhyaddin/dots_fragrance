import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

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
                  child: Icon(Icons.person, size: 38, color: AppColors.text),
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
