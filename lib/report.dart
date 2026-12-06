import 'listen.dart';
import 'stats.dart';

const _months = [
  'Ocak',
  'Şubat',
  'Mart',
  'Nisan',
  'Mayıs',
  'Haziran',
  'Temmuz',
  'Ağustos',
  'Eylül',
  'Ekim',
  'Kasım',
  'Aralık',
];

/// Bütün istatistikleri tek bir "Wrapped" raporunda birleştirir. Hazır.
///
/// Bir istatistik henüz yazılmadıysa onun yerine hangi görevin beklendiği yazılır.
String buildWrappedReport(
  List<Listen> listens,
  List<InvalidListenError> errors, {
  required int year,
}) {
  String waiting(String task) => '— ($task görevi bekliyor)';
  final lines = <String>[
    '=== $year Müzik Wrapped ===',
    'Kayıtlar: ${listens.length} geçerli, ${errors.length} hatalı',
  ];
  for (final error in errors) {
    lines.add('  ! $error');
  }

  final total = totalMinutes(listens);
  lines.add('');
  lines.add(
    total > 0
        ? 'Toplam dinleme: $total dakika (${total ~/ 60} saat ${total % 60} dk)'
        : 'Toplam dinleme: ${waiting('W3')}',
  );

  final top = topSongs(listens);
  lines.add('En çok dinlenen şarkılar:');
  if (top.isEmpty) lines.add('  ${waiting('W2')}');
  for (var i = 0; i < top.length; i++) {
    lines.add('  ${i + 1}. ${top[i].$1} (${top[i].$2} kez)');
  }

  lines.add('Favori sanatçı: ${favoriteArtist(listens) ?? waiting('W4')}');

  final busiest = busiestDay(listens);
  lines.add(
    busiest == null
        ? 'En hareketli gün: ${waiting('W5')}'
        : 'En hareketli gün: ${_trDate(busiest.$1)} (${busiest.$2} dk)',
  );

  final discovered = newArtists(listens, since: DateTime(year, 10, 1)).toList()
    ..sort();
  lines.add(
    'Son 3 ayda keşfettiklerin: '
    '${discovered.isEmpty ? waiting('W6') : discovered.join(', ')}',
  );

  final byMonth = minutesByMonth(listens);
  if (byMonth.isEmpty) {
    lines.add('Aylara göre: ${waiting('W7 ⭐')}');
  } else {
    lines.add('Aylara göre (her kare 2 dakika):');
    for (var month = 1; month <= 12; month++) {
      final minutes = byMonth[month] ?? 0;
      final name = _months[month - 1].substring(0, 3);
      lines.add('  $name ${'█' * (minutes ~/ 2)} $minutes');
    }
  }

  return lines.join('\n');
}

String _trDate(DateTime date) =>
    '${date.day} ${_months[date.month - 1]} ${date.year}';
