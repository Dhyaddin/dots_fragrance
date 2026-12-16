import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'sample_barcode.dart';

class FragrancePass extends StatelessWidget {
  final String name;
  final String notes;
  final String? sampleCode;
  final VoidCallback? onTap;

  const FragrancePass({
    super.key,
    required this.name,
    required this.notes,
    this.sampleCode,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final code = sampleCode;
    return Material(
      color: AppColors.blush,
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('FRAGRANCE PASS', style: AppStyles.body),
                  const SizedBox(height: 8),
                  Text(name, style: AppStyles.headline3),
                ],
              ),
            ),

            // The circles and dashed line make a ticket-like divider.
            Row(
              children: [
                const _PassCutout(),
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      const dashWidth = 6.0;
                      const dashSpacing = 4.0;
                      final dashCount =
                          (constraints.maxWidth / (dashWidth + dashSpacing))
                              .floor();

                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: List.generate(
                          dashCount,
                          (index) => Container(
                            width: dashWidth,
                            height: 1,
                            color: AppColors.accent,
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const _PassCutout(),
              ],
            ),

            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Fragrance notes', style: AppStyles.headline3),
                  const SizedBox(height: 6),
                  Text(notes, style: AppStyles.body),
                  if (code != null) ...[
                    const SizedBox(height: 16),
                    SampleBarcode(code: code),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PassCutout extends StatelessWidget {
  const _PassCutout();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 16,
      height: 16,
      decoration: const BoxDecoration(
        color: AppColors.background,
        shape: BoxShape.circle,
      ),
    );
  }
}
