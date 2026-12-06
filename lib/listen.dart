/// Bozuk bir dinleme kaydı bulunduğunda fırlatılan hata. Hazır.
///
/// Kendi hata sınıfımız: hangi satırda ve neden bozuk olduğunu taşır.
class InvalidListenError implements Exception {
  InvalidListenError(this.lineNumber, this.reason);

  final int lineNumber;
  final String reason;

  @override
  String toString() => '$lineNumber. satır: $reason';
}

/// Bir dinleme kaydı: ne zaman, hangi şarkı, hangi sanatçı, kaç dakika.
class Listen {
  const Listen({
    required this.date,
    required this.song,
    required this.artist,
    required this.minutes,
  });

  final DateTime date;
  final String song;
  final String artist;
  final int minutes;

  /// "2026-03-14,Şımarık,Tarkan,4" biçimindeki bir satırdan Listen oluşturur.
  ///
  /// Satır bozuksa InvalidListenError fırlatır. lineNumber, hata mesajında
  /// kaçıncı satır olduğunu göstermek içindir.
  factory Listen.fromCsvLine(String line, {int lineNumber = 0}) {
    final parts = line.split(',');
    if (parts.length != 4) {
      throw InvalidListenError(
          lineNumber, '4 sütun olmalı, ${parts.length} var');
    }

    final date = _parseDate(parts[0].trim());
    if (date == null) {
      throw InvalidListenError(lineNumber, 'tarih okunamadı: ${parts[0]}');
    }

    final minutes = int.tryParse(parts[3].trim());
    if (minutes == null) {
      throw InvalidListenError(lineNumber, 'dakika sayı olmalı: ${parts[3]}');
    }

    final song = parts[1].trim();
    final artist = parts[2].trim();

    // TODO(W1) · Kolay: Hatalı kayıt kuralları
    // Ne yapacaksınız: Şu an şarkısı ya da sanatçısı boş olan, dakikası 0 ya da negatif olan
    // kayıtlar geçerli sayılıyor. Bunları da InvalidListenError ile reddedin.
    // Adımlar:
    //   1) song ya da artist boşsa (isEmpty):
    //      throw InvalidListenError(lineNumber, 'şarkı ve sanatçı boş olamaz');
    //   2) minutes <= 0 ise:
    //      throw InvalidListenError(lineNumber, 'dakika 0\'dan büyük olmalı');
    // Bitti mi?: test/listen_test.dart → W1 testi skip'siz geçer; rapordaki hatalı kayıt
    //   sayısı 3'ten 5'e çıkar.

    return Listen(date: date, song: song, artist: artist, minutes: minutes);
  }

  @override
  String toString() => '$song — $artist ($minutes dk)';
}

/// "2026-07-04" metnini tarihe çevirir; geçersizse null döndürür.
///
/// Dart, "2026-13-01" gibi bir tarihi hata vermeden 2027-01-01 yapar. Bu yüzden
/// okunan tarihi yeniden metne çevirip asıl metinle karşılaştırıyoruz.
DateTime? _parseDate(String text) {
  final date = DateTime.tryParse(text);
  if (date == null) return null;
  final back = '${date.year.toString().padLeft(4, '0')}-'
      '${date.month.toString().padLeft(2, '0')}-'
      '${date.day.toString().padLeft(2, '0')}';
  return back == text ? date : null;
}
