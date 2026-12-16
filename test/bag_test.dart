import 'package:dots_fragrance/data/bag_data.dart';
import 'package:dots_fragrance/data/fragrance_data.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('combines repeated adds and removes a line at zero', () {
    final bag = Bag();
    addTearDown(bag.dispose);

    bag.add(amberNight);
    bag.add(amberNight);
    bag.add(greenTea);

    expect(bag.lines.map((line) => line.quantity), [2, 1]);
    expect(bag.itemCount, 3);
    bag.decrease(amberNight);
    expect(bag.lines.first.quantity, 1);
    bag.decrease(amberNight);
    expect(bag.lines.single.fragrance, greenTea);
    bag.remove(greenTea);
    expect(bag.lines, isEmpty);
    expect(bag.itemCount, 0);
  });
}
