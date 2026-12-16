import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class DetailHero extends StatelessWidget {
  const DetailHero({super.key, required this.title, required this.image});

  final String title;
  final String image;

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 300,
      pinned: true,
      backgroundColor: AppColors.text,
      foregroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      flexibleSpace: FlexibleSpaceBar(
        title: Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
        background: Stack(
          children: [
            Positioned.fill(child: Image.asset(image, fit: BoxFit.cover)),
            const Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0xB8000000),
                      Colors.transparent,
                      Color(0xE0000000),
                    ],
                    stops: [0, 0.40, 1],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
