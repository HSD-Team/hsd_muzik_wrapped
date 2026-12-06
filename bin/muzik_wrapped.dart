// Müzik Wrapped. Çalıştırmak için: dart run

import 'package:muzik_wrapped/loader.dart';
import 'package:muzik_wrapped/report.dart';

void main() {
  final (listens, errors) = loadListens('data/dinlemeler.csv');
  print(buildWrappedReport(listens, errors, year: 2026));
}
