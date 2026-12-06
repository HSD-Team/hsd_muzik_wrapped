// İstatistik görevlerinin testleri. Görevi bitirince o testteki skip: satırını silin.

import 'package:muzik_wrapped/listen.dart';
import 'package:muzik_wrapped/stats.dart';
import 'package:test/test.dart';

Listen listen(String date, String song, String artist, int minutes) => Listen(
      date: DateTime.parse(date),
      song: song,
      artist: artist,
      minutes: minutes,
    );

final sample = [
  listen('2026-01-05', 'Bu Akşam', 'Duman', 4),
  listen('2026-01-05', 'Dönence', 'Barış Manço', 7),
  listen('2026-02-10', 'Bu Akşam', 'Duman', 4),
  listen('2026-03-15', 'Firuze', 'Sezen Aksu', 4),
  listen('2026-10-02', 'Holigan', 'Athena', 3),
  listen('2026-10-02', 'Bu Akşam', 'Duman', 4),
  listen('2026-11-20', 'Dönence', 'Barış Manço', 7),
];

void main() {
  test(
    'W2: en çok dinlenen şarkılar, eşitlikte alfabetik',
    skip: 'W2 görevi',
    () {
      expect(topSongs(sample, count: 2), [
        ('Bu Akşam — Duman', 3),
        ('Dönence — Barış Manço', 2),
      ]);
      expect(topSongs(sample), [
        ('Bu Akşam — Duman', 3),
        ('Dönence — Barış Manço', 2),
        ('Firuze — Sezen Aksu', 1),
        ('Holigan — Athena', 1),
      ]);
    },
  );

  test(
    'W3: toplam dakika',
    skip: 'W3 görevi',
    () {
      expect(totalMinutes(sample), 33);
      expect(totalMinutes([]), 0);
    },
  );

  test(
    'W4: favori sanatçı dakikaya göre, eşitlikte alfabetik',
    skip: 'W4 görevi',
    () {
      expect(favoriteArtist(sample), 'Barış Manço');
      expect(favoriteArtist([]), isNull);
      expect(
        favoriteArtist([
          listen('2026-01-01', 'Şarkı', 'Zeynep', 5),
          listen('2026-01-02', 'Şarkı', 'Ayşe', 5),
        ]),
        'Ayşe',
      );
    },
  );

  test(
    'W5: en hareketli gün, eşitlikte erken tarih',
    skip: 'W5 görevi',
    () {
      expect(busiestDay(sample), (DateTime(2026, 1, 5), 11));
      expect(busiestDay([]), isNull);
      expect(
        busiestDay([
          listen('2026-06-02', 'A', 'X', 5),
          listen('2026-06-01', 'B', 'Y', 5),
        ]),
        (DateTime(2026, 6, 1), 5),
      );
    },
  );

  test(
    'W6: yalnızca ilk kez dinlenen sanatçılar yenidir',
    skip: 'W6 görevi',
    () {
      expect(newArtists(sample, since: DateTime(2026, 10, 1)), {'Athena'});
      expect(newArtists(sample, since: DateTime(2026, 12, 1)), isEmpty);
    },
  );

  test(
    'W7: aylara göre dakika',
    skip: 'W7 görevi (⭐ ekstra)',
    () {
      expect(minutesByMonth(sample), {1: 11, 2: 4, 3: 4, 10: 7, 11: 7});
    },
  );
}
