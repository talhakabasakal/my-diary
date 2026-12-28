---
name: create-feature
description: Flutter feature'larını MVVM ve Clean Architecture katmanlarıyla (domain, data, presentation) oluşturur, genişletir veya eski koddan taşır. Yeni özellik, ekran, sayfa, ViewModel, use case, repository ya da veri kaynağı eklenirken kullanılır.
argument-hint: "<feature adı ve ne yapacağı>"
---

# Feature Oluşturma

Katman ve bağımlılık kuralları `.devin/rules/architecture.md` içindedir. Kod kalıpları için [templates.md](templates.md) dosyasını oku.

## Önce karar ver

- **Yeni feature:** Bütün adımları uygula.
- **Var olan feature'a ekleme:** Yalnızca değişen katmanların adımlarını uygula, yeni klasör ağacı açma.
- **Eski koddan taşıma:** Davranışı koruyan testler geçerken taşı, import'ları güncelle. Kaynak dosyaları silmeden önce kullanıcıdan onay al.

İstek veri modelini veya kalıcılığı belirsiz bırakıyorsa kod yazmadan önce sor.

## Tasarımı incele

Feature'ın ekranı varsa `docs/design/README.md` dosyasından ilgili görseli ve HTML bölümünü bul, ikisini de incele. Entity alanlarını, ekran durumlarını ve geçişleri buradan çıkar. Prototipteki sahte verileri sabit değer olarak taşıma.

## Adımlar

1. **Domain:** Entity, repository arayüzü ve her eylem için bir use case yaz. İş kuralları burada durur.
2. **Data:** Model (`fromJson`, `toJson`, `toEntity`, `fromEntity`), data source ve `RepositoryImpl` yaz. Exception'ı `guard` ve `toResults` ile `Failure` yap.
3. **ViewModel:** Use case'leri constructor'dan al, state'i getter'larla sun.
4. **View:** Tasarımdaki yerleşimi uygula. ViewModel'i `ViewModelBuilder` ile oluştur, metinleri dört ARB dosyasına ekle. Yükleniyor, hata, boş ve dolu durumları göster.
5. **Bağlama:** Somut sınıfları `lib/app/dependencies.dart` içinde bağla. Yeni ekranın yolunu `lib/core/routes.dart` ve `lib/app/router.dart` dosyalarına ekle.
6. **Test:** Use case, RepositoryImpl, ViewModel ve View testlerini ekle.
7. **Doğrulama:** `dart format lib test`, `flutter analyze` ve `flutter test` çalıştır. Hata varsa düzelt ve tekrarla.

## Paket gerekiyorsa

Dur ve kullanıcıya paketin adını, gerekçesini ve paketsiz alternatifi sun. Onaydan sonra `flutter pub add <paket>` ile ekle.
