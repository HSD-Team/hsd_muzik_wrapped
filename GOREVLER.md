# Görevler — Müzik Wrapped

Program çalışıyor ama istatistikler bilerek boş bırakıldı. Her boş parça bir görev.
Herkes bir görev alır; aynı görevi iki kişi almasın.

## 3 adımda başla

1. Projeyi çalıştırın ([README → Nasıl çalıştırılır?](README.md#nasıl-çalıştırılır)) ve `dart test` ile testlerin geçtiğini görün.
2. Aşağıdaki tablodan bir görev seçin. Issues sekmesinde o görevin issue'su varsa kendinize atayın; yoksa başlığı görev kodu ve adı olan bir issue açın (ör. `W2: En çok dinlenen 5 şarkı`).
3. Kodda görevin etiketini arayın (Android Studio: `Ctrl+Shift+F` → `TODO(W2)`). Yorumdaki adımları izleyin.

Görevin testi hazırdır ama `skip:` ile kapalıdır. Görevi bitirince testteki `skip: '...'` satırını silin; test geçiyorsa görev tamamdır.

## Görev tablosu

| Kod | Zorluk | Görev | Dosya |
|---|---|---|---|
| W1 | Kolay | Hatalı kayıt kuralları (boş sanatçı, negatif dakika) | `lib/listen.dart` |
| W2 | Orta | En çok dinlenen 5 şarkı | `lib/stats.dart` |
| W3 | Kolay | Toplam dinleme dakikası (`fold`) | `lib/stats.dart` |
| W4 | Orta | Favori sanatçı (`Map`) | `lib/stats.dart` |
| W5 | Orta | En hareketli gün (record) | `lib/stats.dart` |
| W6 | Orta | Son 3 ayda keşfedilen sanatçılar (`Set`) | `lib/stats.dart` |
| W7 | ⭐ Ekstra | Aylara göre dinleme grafiği | `lib/stats.dart` |

## Görev kartları

### W1 · Hatalı kayıt kuralları
- **Ne?** Şarkısı ya da sanatçısı boş olan, dakikası 0 ya da negatif olan satırlar da `InvalidListenError` ile reddedilsin.
- **Nerede?** `lib/listen.dart` → `TODO(W1)`
- **Bitti mi?** `test/listen_test.dart` → W1 testi skip'siz geçer. Raporda hatalı kayıt sayısı 3'ten 5'e çıkar.
- **İpucu:** Hata fırlatmak: `throw InvalidListenError(lineNumber, 'mesaj');`. Yakalama işini `loader.dart` zaten yapıyor.

### W2 · En çok dinlenen 5 şarkı
- **Ne?** Her şarkının kaç kez dinlendiğini sayıp en çok dinlenen 5 tanesini `('Bu Akşam — Duman', 6)` biçiminde döndürmek.
- **Nerede?** `lib/stats.dart` → `TODO(W2)`
- **Bitti mi?** W2 testi skip'siz geçer.
- **İpucu:** Saymak için `Map<String, int>`. Dart'ın `sort`'u eşitlikte sırayı korumaz; bu yüzden ikinci kural (alfabetik) şart.

### W3 · Toplam dakika
- **Ne?** Bütün kayıtların dakikalarını toplamak.
- **Nerede?** `lib/stats.dart` → `TODO(W3)`
- **Bitti mi?** W3 testi skip'siz geçer.
- **İpucu:** `fold(başlangıç, (toplam, kayıt) => ...)` listeyi tek bir sayıda biriktirir.

### W4 · Favori sanatçı
- **Ne?** Toplamda en çok dakika dinlenen sanatçıyı bulmak.
- **Nerede?** `lib/stats.dart` → `TODO(W4)`
- **Bitti mi?** W4 testi skip'siz geçer.
- **İpucu:** Önce `Map<String, int>` ile sanatçı başına dakikaları toplayın, sonra en büyüğünü bulun. Liste boşsa `null`.

### W5 · En hareketli gün
- **Ne?** En çok dakika dinlenen günü ve o günün dakikasını `(gün, dakika)` record'u olarak döndürmek.
- **Nerede?** `lib/stats.dart` → `TODO(W5)`
- **Bitti mi?** W5 testi skip'siz geçer.
- **İpucu:** `DateTime` bir Map anahtarı olabilir. Record döndürmek: `return (gun, dakika);`

### W6 · Yeni keşfedilen sanatçılar
- **Ne?** 1 Ekim'den önce hiç dinlenmemiş, sonra dinlenen sanatçılar.
- **Nerede?** `lib/stats.dart` → `TODO(W6)`
- **Bitti mi?** W6 testi skip'siz geçer.
- **İpucu:** İki `Set` tutun (öncesi ve sonrası). Küme farkı: `after.difference(before)`.

### W7 ⭐ · Aylara göre grafik
- **Ne?** Her ayın toplam dakikasını bir `Map<int, int>` olarak döndürmek. Raporun sonundaki çubuklar bu Map'ten çizilir.
- **Nerede?** `lib/stats.dart` → `TODO(W7)`
- **Bitti mi?** W7 testi skip'siz geçer.
- **İpucu:** Anahtar `listen.date.month` (1–12).

## Birlikte: son adım

Bütün görevler merge edildikten sonra `data/dinlemeler.csv`'yi kendi dinleme alışkanlıklarınızla değiştirin: Herkes kendi favori şarkılarından 5–10 satır eklesin, içine bir de bilerek bozuk satır koysun. Grubun ortak Wrapped raporunu son PR'ın açıklamasına ekleyin.

## PR açarken

```powershell
git switch main
git pull
git switch -c feature/2-w2-en-cok-dinlenen      # feature/<issue-no>-<kisa-ad>
```

Kodu yazıp testteki `skip:` satırını sildikten sonra:

```powershell
dart test
dart analyze
git add lib test
git commit -m "feat(W2): en çok dinlenen 5 şarkı"
git push -u origin feature/2-w2-en-cok-dinlenen
```

- PR başlığı görev kodu ve adı olsun: `W2: En çok dinlenen 5 şarkı`.
- Açıklamaya `Closes #<issue-no>` yazın; merge edilince issue kendiliğinden kapanır.
- Bir grup arkadaşınız onaylayınca **Squash and merge** ile birleştirin.
- `lib/stats.dart`'ı birden çok kişi değiştirdiği için conflict çıkabilir: `git switch main`, `git pull`, `git switch -`, `git merge main`. Çözün, `dart test` çalıştırın, sonra commit ve push.
