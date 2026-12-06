// Dosya okuma testi. Baştan beri açıktır ve geçer.

import 'package:muzik_wrapped/loader.dart';
import 'package:test/test.dart';

void main() {
  test('bozuk satırlar programı durdurmaz, hatalar listesine düşer', () {
    final (listens, errors) = loadListens('data/dinlemeler.csv');

    expect(listens.length + errors.length, 40); // başlık hariç 40 satır
    expect(errors.length, greaterThanOrEqualTo(3)); // W1 bitince 5 olur
    expect(errors.map((e) => e.lineNumber), containsAll([26, 28, 41]));
  });
}
