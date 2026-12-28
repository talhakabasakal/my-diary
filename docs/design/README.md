# UI Tasarımı

Uygulamanın hedef tasarımı. Bir ekranı kodlamadan önce ilgili görseli aç, ardından [benim-gunlugum.html](benim-gunlugum.html) içindeki karşılığını oku.

- **Görseller:** Yerleşim ve görünüm için.
- **HTML:** Ölçü, renk, metin ve akış için. Bazı görseller geçiş animasyonu sırasında alındığından soluktur, renkler görselden örneklenmez.

## Ekranlar

| Görsel | HTML bölümü | Ekran |
| --- | --- | --- |
| [01](01-auth/01-giris-yap.png) | `#screen-login` | Giriş Yap |
| [02](01-auth/02-kayit-ol.png) | `#screen-register` | Kayıt Ol |
| [03](01-auth/03-sifremi-unuttum.png), [04](01-auth/04-sifre-sifirlama-onay.png) | `#screen-forgot` | Şifre sıfırlama ve onayı |
| [05](02-anasayfa/05-ana-sayfa-tumu.png) | `#screen-home` | Ana Sayfa |
| [06](02-anasayfa/06-ana-sayfa-filtre-is.png), [07](02-anasayfa/07-ana-sayfa-filtre-kisisel.png), [08](02-anasayfa/08-ana-sayfa-filtre-saglik.png), [09](02-anasayfa/09-ana-sayfa-filtre-egitim.png) | `#screen-home` | Kategori filtreleri: İş, Kişisel, Sağlık, Eğitim |
| [10](02-anasayfa/10-gorev-detay-alt-sayfa.png) | `#detailSheet` | Görev detayı (alt sayfa) |
| [11](02-anasayfa/11-yeni-gorev-ekle.png), [12](02-anasayfa/12-gorev-duzenle.png) | `#screen-form` | Görev ekleme ve düzenleme |
| [13](03-takvim-ve-istatistik/13-takvim-ve-gecmis.png), [14](03-takvim-ve-istatistik/14-takvim-tamamlanan-gun-detay.png) | `#screen-calendar` | Takvim, bugün ve geçmiş gün seçili |
| [15](03-takvim-ve-istatistik/15-istatistikler.png) | `#screen-stats` | İstatistik |
| [16](04-profil-ve-ayarlar/16-profil-ve-ayarlar.png) | `#screen-profile` | Profil ve ayarlar |
| [17](04-profil-ve-ayarlar/17-profil-bilgileri-duzenle.png) | `#profileEditSheet` | Profil düzenleme (alt sayfa) |
| [18](04-profil-ve-ayarlar/18-dil-secimi-alt-sayfa.png) | `#langSheet` | Dil seçimi (alt sayfa) |

## HTML'de nereye bakılır

Dosya büyüktür, tamamını okumak yerine `id` veya fonksiyon adıyla ara.

| Aranan | Yer |
| --- | --- |
| Renk, köşe ve gölge token'ları (açık ve koyu tema) | `--md-` ile başlayan CSS değişkenleri |
| Metinler (TR, EN, ES, DE) | `const i18n` |
| Veri alanları ve örnek görevler | `const initialTasks`, `const state` |
| Ekran geçişleri | `navigateTo` |
| Ana sayfa, takvim, istatistik mantığı | `renderHome`, `renderCalendar`, `renderStats` |
| Görev işlemleri | `toggleTask`, `handleSaveTask`, `editDetailTask`, `deleteDetailTask` |

Uygulamaya ait olmayan, Flutter'a taşınmayacak kısımlar: `data-bard-client-injected` script'leri (Gemini önizlemesi), telefon çerçevesi ve durum çubuğu, `stage`, `gallery` ve `jump` öğeleri, `exportAllScreensZip`.

## Akış

- Giriş, Google ile giriş ve kayıt → Ana Sayfa. Çıkış Yap → Giriş.
- Alt menü: Ana Sayfa, Takvim, İstatistik, Profil. Giriş, kayıt ve şifre ekranlarında gizlidir. Form açıkken Ana Sayfa seçili kalır.
- "Yeni Görev" butonu yalnızca Ana Sayfa'da görünür ve formu açar. Kaydet, İptal ve geri → Ana Sayfa.
- Ana Sayfa veya Takvim'de göreve dokunma → detay alt sayfası → tamamla, düzenle veya sil.
- Ana Sayfa'da "Tümünü gör" → Takvim.
- Kategori filtresi yalnızca "Bugünün Görevleri" listesini etkiler. İlerleme kartı ve kalan görev sayısı bütün günü gösterir.
- İşlem sonuçları snackbar ile bildirilir.

## Görev alanları

Başlık (zorunlu), açıklama, tarih, başlangıç, bitiş, kategori (İş, Kişisel, Sağlık, Eğitim), öncelik (Düşük, Orta, Yüksek), hatırlatıcı, tamamlandı.

Öncelik noktası: Yüksek `error`, Orta `primary`, Düşük `outline`.

## Prototipte sahte olanlar

Bunlar tasarım örneğidir, uygulamaya sabit değer olarak taşınmaz:

- 28 Aralık 2026 tarihi, "Günaydın!" metni ve formdaki "Çarşamba" seçeneği
- Takvimdeki geçmiş kayıtlar (`pastRecords`) ve geçmiş günlerin görev listesi
- İstatistik değerleri ve 12 günlük seri
- Giriş, kayıt, şifre sıfırlama ve bildirim anahtarları (gerçek bir işlem yapmaz)
