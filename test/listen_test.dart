// Kayıt okuma testleri. İlk testler baştan beri açıktır; W1 testi skip ile kapalıdır.

import 'package:muzik_wrapped/listen.dart';
import 'package:test/test.dart';

void main() {
  test('geçerli satır okunur', () {
    final listen = Listen.fromCsvLine('2026-07-04,Dönence,Barış Manço,7');

    expect(listen.date, DateTime(2026, 7, 4));
    expect(listen.song, 'Dönence');
    expect(listen.artist, 'Barış Manço');
    expect(listen.minutes, 7);
  });

  test('sütun sayısı, tarih ve dakika bozuksa InvalidListenError', () {
    final broken = [
      '2026-07-19,Dönence,Barış Manço', // 3 sütun
      '2026-13-01,Gülpembe,Barış Manço,5', // 13. ay yok
      '2026-08-08,Kiss Me,Tarkan,dört', // dakika sayı değil
    ];
    for (final line in broken) {
      expect(
        () => Listen.fromCsvLine(line, lineNumber: 7),
        throwsA(isA<InvalidListenError>()),
        reason: line,
      );
    }
  });

  test(
    'W1: boş sanatçı ve 0 ya da negatif dakika reddedilir',
    skip: 'W1 görevi',
    () {
      for (final line in [
        '2026-05-02,Bir Sevmek,,4',
        '2026-05-02,,Sezen Aksu,4',
        '2026-03-14,Sen Ağlama,Sezen Aksu,-3',
        '2026-03-14,Sen Ağlama,Sezen Aksu,0',
      ]) {
        expect(
          () => Listen.fromCsvLine(line),
          throwsA(isA<InvalidListenError>()),
          reason: line,
        );
      }
    },
  );
}
