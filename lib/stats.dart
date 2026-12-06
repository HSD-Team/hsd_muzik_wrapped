// Wrapped istatistikleri. Her fonksiyon bir görev: TODO(W2) … TODO(W7).
//
// Kurallar:
// - Her fonksiyon listeyi alır, sonucu DÖNDÜRÜR; ekrana yazdırmaz. Yazdırma işi report.dart'ta.
// - Liste değiştirilmez (sort, listenin kopyasında yapılır).
// - Görev bitene kadar fonksiyon boş bir sonuç döndürür; program yine de çalışır.

import 'listen.dart';

/// En çok dinlenen [count] şarkı: (etiket, kaç kez) çiftleri, çoktan aza.
///
/// Etiket şarkı ve sanatçıdır: 'Bu Akşam — Duman'.
/// Dinlenme sayısı eşitse etiketler alfabetik sıralanır.
List<(String, int)> topSongs(List<Listen> listens, {int count = 5}) {
  // TODO(W2) · Orta: En çok dinlenen 5 şarkı
  // Ne yapacaksınız: Her şarkının kaç kez dinlendiğini sayıp en çok dinlenenleri döndürün.
  // Adımlar:
  //   1) final counts = <String, int>{};  her kayıt için etiket: '${l.song} — ${l.artist}'
  //      counts[etiket] = (counts[etiket] ?? 0) + 1;
  //   2) Çiftleri listeye çevirin: counts.entries.map((e) => (e.key, e.value)).toList()
  //   3) sort ile sıralayın: önce sayıya göre büyükten küçüğe, eşitse etikete göre:
  //      pairs.sort((a, b) => b.$2 != a.$2 ? b.$2.compareTo(a.$2) : a.$1.compareTo(b.$1));
  //   4) İlk count tanesini döndürün: pairs.take(count).toList()
  // Bitti mi?: test/stats_test.dart → W2 testi skip'siz geçer.
  return [];
}

/// Toplam dinleme dakikası.
int totalMinutes(List<Listen> listens) {
  // TODO(W3) · Kolay: Toplam dakika
  // Ne yapacaksınız: Bütün kayıtların dakikalarını toplayın.
  // Adımlar:
  //   1) fold, bir listeyi tek bir değerde biriktirir:
  //      listens.fold(0, (sum, listen) => sum + listen.minutes)
  //   2) Sonucu döndürün. (Döngüyle de yazabilirsiniz; ama fold'u deneyin.)
  // Bitti mi?: W3 testi skip'siz geçer.
  return 0;
}

/// Toplamda en çok dakika dinlenen sanatçı. Eşitlikte alfabetik ilk. Liste boşsa null.
String? favoriteArtist(List<Listen> listens) {
  // TODO(W4) · Orta: Favori sanatçı
  // Ne yapacaksınız: Sanatçılara göre dakikaları toplayıp en yükseğini bulun.
  // Adımlar:
  //   1) final minutes = <String, int>{}; her kayıtta minutes[sanatçı] artsın.
  //   2) Map boşsa null döndürün.
  //   3) En yüksek dakikalı sanatçıyı bulun. Eşitlikte alfabetik önce gelen kazansın:
  //      sanatçıları sıralı gezmek işinizi kolaylaştırır (minutes.keys.toList()..sort()).
  // Bitti mi?: W4 testi skip'siz geçer.
  return null;
}

/// En çok dakika dinlenen gün ve o günün toplam dakikası. Eşitlikte erken tarih. Liste boşsa null.
(DateTime, int)? busiestDay(List<Listen> listens) {
  // TODO(W5) · Orta: En hareketli gün
  // Ne yapacaksınız: Günlere göre dakikaları toplayın, en yüksek günü record olarak döndürün.
  // Adımlar:
  //   1) final byDay = <DateTime, int>{}; anahtar kaydın tarihi (listen.date).
  //   2) Map boşsa null döndürün.
  //   3) En yüksek dakikalı günü bulun; eşitlikte erken olan kazansın (date.isBefore).
  //   4) return (gün, dakika);
  // Bitti mi?: W5 testi skip'siz geçer.
  return null;
}

/// [since] tarihinde ya da sonrasında İLK KEZ dinlenen sanatçılar.
///
/// Daha önce dinlenmiş bir sanatçı, sonradan yeniden dinlense de yeni sayılmaz.
Set<String> newArtists(List<Listen> listens, {required DateTime since}) {
  // TODO(W6) · Orta: Yeni keşfedilen sanatçılar
  // Ne yapacaksınız: since'ten önce dinlenen sanatçıları bir kümede toplayın,
  // since ve sonrasında dinlenip o kümede olmayanları döndürün.
  // Adımlar:
  //   1) final before = <String>{}; final after = <String>{};  (Set: tekrar tutmaz)
  //   2) Her kaydı tarihine göre (listen.date.isBefore(since)) kümelerden birine ekleyin.
  //   3) Küme farkı: after.difference(before)
  // Bitti mi?: W6 testi skip'siz geçer.
  return {};
}

/// ⭐ Aylara göre toplam dakika: {1: 15, 2: 13, ...}. Hiç dinleme olmayan ay yer almaz.
Map<int, int> minutesByMonth(List<Listen> listens) {
  // TODO(W7) · ⭐ Ekstra: Aylara göre dinleme
  // Adımlar: Bir Map<int, int> kurun; anahtar listen.date.month, değer o ayın dakikaları.
  // Bitti mi?: W7 testi skip'siz geçer; raporun sonunda aylık çubuklar çıkar.
  return {};
}
