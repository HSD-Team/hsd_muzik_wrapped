# Müzik Wrapped

HSD Mobil · 4. hafta ekip projesi. Bir yıllık dinleme geçmişinden (şarkı, sanatçı, dakika, tarih) "yıl sonu özeti" çıkaran konsol programı.

Bu proje **bilerek eksik**: program dosyayı okuyor, bozuk satırları ayıklıyor ve raporu yazıyor ama istatistiklerin her biri görev olarak boş bırakıldı. Herkes bir görev alır ve kendi PR'ı ile ekler.

- Görevler: [GOREVLER.md](GOREVLER.md)
- Bu hafta öğrendiklerimiz: `List`, `Set`, `Map`, `where` / `map` / `fold` / `sort`, records `(String, int)`, `try` / `catch`, kendi hata sınıfımız

## Nasıl çalıştırılır?

Android Studio'da projeyi açın, alttaki **Terminal**'de:

```powershell
dart pub get
dart run
```

## Testler

```powershell
dart test
dart analyze
```

Görevlerin testleri hazırdır ama `skip:` ile kapalıdır. Görevi bitirince testteki `skip: '...'` satırını silersiniz; test geçiyorsa görev tamamdır.

## Şu anki çıktı

```text
=== 2026 Müzik Wrapped ===
Kayıtlar: 37 geçerli, 3 hatalı
  ! 26. satır: 4 sütun olmalı, 3 var
  ! 28. satır: dakika sayı olmalı: dört
  ! 41. satır: tarih okunamadı: 2026-13-01

Toplam dinleme: — (W3 görevi bekliyor)
En çok dinlenen şarkılar:
  — (W2 görevi bekliyor)
Favori sanatçı: — (W4 görevi bekliyor)
En hareketli gün: — (W5 görevi bekliyor)
Son 3 ayda keşfettiklerin: — (W6 görevi bekliyor)
Aylara göre: — (W7 ⭐ görevi bekliyor)
```

## Hedef: görevler bitince

```text
=== 2026 Müzik Wrapped ===
Kayıtlar: 35 geçerli, 5 hatalı
  ! 11. satır: dakika 0'dan büyük olmalı
  ! 16. satır: şarkı ve sanatçı boş olamaz
  ! 26. satır: 4 sütun olmalı, 3 var
  ! 28. satır: dakika sayı olmalı: dört
  ! 41. satır: tarih okunamadı: 2026-13-01

Toplam dinleme: 155 dakika (2 saat 35 dk)
En çok dinlenen şarkılar:
  1. Bu Akşam — Duman (6 kez)
  2. Dönence — Barış Manço (4 kez)
  3. Cevapsız Sorular — maNga (3 kez)
  4. Firuze — Sezen Aksu (3 kez)
  5. Gülpembe — Barış Manço (3 kez)
Favori sanatçı: Barış Manço
En hareketli gün: 4 Temmuz 2026 (19 dk)
Son 3 ayda keşfettiklerin: Athena, Daft Punk
Aylara göre (her kare 2 dakika):
  Oca █████████ 19
  Şub ██████ 13
  Mar ███████ 15
  Nis █████ 11
  May ████ 8
  Haz ████ 9
  Tem ███████████ 23
  Ağu ████ 8
  Eyl ████ 9
  Eki █████ 11
  Kas ████████ 16
  Ara ██████ 13
```

## Dosyalar

```
data/dinlemeler.csv     dinleme geçmişi; içine bilerek 5 bozuk satır kondu
lib/listen.dart         Listen sınıfı ve InvalidListenError; satır kuralları → W1
lib/loader.dart         dosyayı okur, bozuk satırları ayıklar (hazır)
lib/stats.dart          istatistikler → W2, W3, W4, W5, W6, W7
lib/report.dart         raporu birleştirir (hazır)
bin/muzik_wrapped.dart  programın başladığı yer
```

## Kurallar

- İstatistik fonksiyonları ekrana yazdırmaz, sonucu **döndürür**. Yazdırma işi `report.dart`'ta.
- Fonksiyonlar kendilerine verilen listeyi değiştirmez; sıralamak gerekirse kopyasını sıralar.
- Bozuk bir kayıt programı durdurmaz: `InvalidListenError` fırlatılır, `loader.dart` yakalar ve rapora yazar.
- Kod İngilizce, açıklamalar ve commit mesajları Türkçe.
