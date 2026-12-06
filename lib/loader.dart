import 'dart:io';

import 'listen.dart';

/// CSV dosyasını okuyup geçerli kayıtları ve hataları birlikte döndürür. Hazır.
///
/// Dönüş tipi bir record: (geçerli kayıtlar, hatalar). Çağıran taraf ikisini
/// birden alır: final (listens, errors) = loadListens('data/dinlemeler.csv');
/// Bozuk bir satır programı durdurmaz: hata yakalanır, listeye eklenir ve
/// bir sonraki satıra geçilir.
(List<Listen>, List<InvalidListenError>) loadListens(String path) {
  final lines = File(path).readAsLinesSync();
  final listens = <Listen>[];
  final errors = <InvalidListenError>[];

  // 0. satır başlık (tarih,sarki,sanatci,dakika), o yüzden 1'den başlıyoruz.
  for (var i = 1; i < lines.length; i++) {
    if (lines[i].trim().isEmpty) continue;
    try {
      listens.add(Listen.fromCsvLine(lines[i], lineNumber: i + 1));
    } on InvalidListenError catch (error) {
      errors.add(error);
    }
  }
  return (listens, errors);
}
