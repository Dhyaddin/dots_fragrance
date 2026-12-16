import 'package:dots_fragrance/data/fragrance_data.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('every catalogue fragrance has a bundled image', () async {
    expect(fragranceList, isNotEmpty);

    for (final fragrance in fragranceList) {
      final image = await rootBundle.load(fragrance.image);
      expect(image.lengthInBytes, greaterThan(0), reason: fragrance.name);
    }
  });
}
