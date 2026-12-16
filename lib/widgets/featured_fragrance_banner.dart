import 'package:flutter/material.dart';

import '../data/app_media.dart';
import '../theme/app_theme.dart';

class FeaturedFragranceBanner extends StatelessWidget {
  const FeaturedFragranceBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: SizedBox(
        height: 200,
        width: double.infinity,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(AppMedia.homeBanner, fit: BoxFit.cover),

            // Dark overlay makes the white text easier to read.
            Container(color: Colors.black.withValues(alpha: 0.35)),

            Positioned(
              left: 20,
              right: 20,
              bottom: 20,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'DISCOVER YOUR SCENT',
                    style: AppStyles.body.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'A fragrance for every moment',
                    style: AppStyles.headline3.copyWith(color: Colors.white),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
