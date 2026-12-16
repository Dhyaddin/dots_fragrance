import 'package:flutter/material.dart';

import '../data/app_media.dart';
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
                  foregroundImage: AssetImage(AppMedia.logo),
                  child: Icon(Icons.person_outline, color: AppColors.text),
                ),
                const SizedBox(height: 12),
                Text('Guest profile', style: AppStyles.headline3),
                const SizedBox(height: 4),
                Text(
                  'Explore DOt’s as a guest.',
                  style: AppStyles.body,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),
          Text('About DOt’s', style: AppStyles.headline3),
          const SizedBox(height: 8),
          Text(
            'DOt’s Fragrance is a Lab 3 app for exploring scent notes, '
            'collections, and sample passes.',
            style: AppStyles.body,
          ),
        ],
      ),
    );
  }
}
