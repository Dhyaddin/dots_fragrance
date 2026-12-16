import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../models/fragrance.dart';
import '../navigation/app_routes.dart';

class ScentTile extends StatelessWidget {
  final Fragrance fragrance;

  const ScentTile({super.key, required this.fragrance});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: AppColors.blush,
        borderRadius: BorderRadius.circular(16),
      ),
      clipBehavior: Clip.antiAlias,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            Navigator.of(context)
                .pushNamed<void>(AppRoutes.fragrance, arguments: fragrance);
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(
                fragrance.image,
                width: double.infinity,
                height: 180,
                fit: BoxFit.cover,
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(fragrance.name, style: AppStyles.headline3),
                    const SizedBox(height: 2),
                    Text(fragrance.notes, style: AppStyles.body),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
