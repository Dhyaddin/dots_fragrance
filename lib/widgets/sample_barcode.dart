import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class SampleBarcode extends StatelessWidget {
  const SampleBarcode({super.key, required this.code});

  final String code;

  @override
  Widget build(BuildContext context) {
    final digits = code.split('').map(int.tryParse).toList();
    if (digits.isEmpty || digits.any((digit) => digit == null)) {
      return const Text('Sample code unavailable');
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 240),
            child: SizedBox(
              width: double.infinity,
              height: 54,
              child: CustomPaint(painter: _Code39Painter(code)),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Demo sample code $code',
            style: AppStyles.body,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _Code39Painter extends CustomPainter {
  const _Code39Painter(this.code);

  final String code;

  // Code 39 digit patterns, most significant bit first. A set bit is wide.
  static const _digits = [
    0x034,
    0x121,
    0x061,
    0x160,
    0x031,
    0x130,
    0x070,
    0x025,
    0x124,
    0x064,
  ];
  static const _startStop = 0x094;

  @override
  void paint(Canvas canvas, Size size) {
    final symbols = [
      _startStop,
      for (final digit in code.split('')) _digits[int.parse(digit)],
      _startStop,
    ];
    const quietZone = 10;
    const symbolModules =
        15; // Six narrow elements and three triple-width ones.
    final modules =
        2 * quietZone + symbols.length * symbolModules + symbols.length - 1;
    final unit = size.width / modules;
    final ink = Paint()..color = Colors.black;
    var offset = quietZone;
    for (final pattern in symbols) {
      for (var element = 0; element < 9; element++) {
        final width = (pattern & (1 << (8 - element))) == 0 ? 1 : 3;
        if (element.isEven) {
          canvas.drawRect(
            Rect.fromLTWH(offset * unit, 0, width * unit, size.height),
            ink,
          );
        }
        offset += width;
      }
      offset++; // Narrow space between symbols.
    }
  }

  @override
  bool shouldRepaint(covariant _Code39Painter oldDelegate) =>
      oldDelegate.code != code;
}
