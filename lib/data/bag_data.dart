import 'package:flutter/foundation.dart';

import '../models/fragrance.dart';

final bag = Bag();

typedef BagLine = ({Fragrance fragrance, int quantity});

class Bag extends ChangeNotifier {
  final _lines = <String, BagLine>{};

  List<BagLine> get lines => List.unmodifiable(_lines.values);
  int get itemCount =>
      _lines.values.fold(0, (count, line) => count + line.quantity);

  void add(Fragrance fragrance) {
    final code = fragrance.sampleCode;
    final quantity = _lines[code]?.quantity ?? 0;
    _lines[code] = (fragrance: fragrance, quantity: quantity + 1);
    notifyListeners();
  }

  void decrease(Fragrance fragrance) {
    final code = fragrance.sampleCode;
    final line = _lines[code];
    if (line == null) return;
    if (line.quantity == 1) {
      remove(fragrance);
      return;
    }
    _lines[code] = (fragrance: line.fragrance, quantity: line.quantity - 1);
    notifyListeners();
  }

  void remove(Fragrance fragrance) {
    if (_lines.remove(fragrance.sampleCode) != null) notifyListeners();
  }
}
