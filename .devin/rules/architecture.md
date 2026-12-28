---
description: "Projenin amacı, MVVM + Clean Architecture kuralları ve sınırlar"
trigger: always_on
---

# Benim Günlüğüm: Mimari Kurallar

Kullanıcıların günlük süreçlerini ve alışkanlıklarını takip ettiği bir Flutter uygulaması.
Sunum katmanı **MVVM**, kodun bütünü **Clean Architecture** ile yazılır. Bu iki kural pazarlığa kapalıdır.

## Klasör yapısı (feature-first)

```
lib/
  main.dart                  # Yalnızca runApp
  app/                       # App, tema, router.dart, dependencies.dart (composition root)
  core/                      # Ortak kod: Result, ViewModel, routes.dart, localization.dart, widgets/
  l10n/                      # app_<dil>.arb ve üretilen AppLocalizations
  features/<feature>/
    domain/                  # entities/  repositories/ (arayüz)  use_cases/
    data/                    # models/  data_sources/  repositories/ (implementasyon)
    presentation/            # view_models/  views/  widgets/
```

`test/` klasörü `lib/` yapısını aynen izler.

## Bağımlılık yönü

`presentation → domain ← data`

| Katman | Import edebilir | Import edemez |
| --- | --- | --- |
| domain | `dart:*`, core'un saf Dart dosyaları, domain | Flutter, data, presentation, üçüncü parti paketler |
| data | domain, core, depolama paketleri | presentation, widget kütüphaneleri |
| view_models | domain, core, `package:flutter/foundation.dart` | data, widget kütüphaneleri, `BuildContext` |
| views, widgets | view_models, domain entity'leri, core, l10n, `material_ui`, `go_router` | data, repository, use case |

- Çağrı akışı: View → ViewModel → UseCase → Repository arayüzü → RepositoryImpl → DataSource.
- Somut sınıflar yalnızca `app/dependencies.dart` içinde birbirine bağlanır. Diğer her yerde constructor injection kullanılır.
- Bir feature başka bir feature'ın `data` veya `presentation` klasörünü import etmez. Ortak kod `core/` altına taşınır.

## Sınırlar

- State yönetimi `ChangeNotifier` + `ListenableBuilder` ile yapılır. Riverpod, Bloc, Provider, GetX veya get_it eklenmez.
- Kullanıcı onayı olmadan yeni paket eklenmez. Önce gerekçe ve alternatif sunulur.
- Analitik ve bildirim yalnızca kullanıcı isterse eklenir.
- Günlük verisi kişiseldir: içeriği loglanmaz ve cihaz dışına gönderilmez.
- İstenmeyen özellik eklenmez, istek dışı dosyalarda refactor yapılmaz.

## Yönlendirme

- Sayfa geçişleri `go_router` ile yapılır. Yollar `core/routes.dart`, tanımlar `app/router.dart` içindedir. View'da yol metni elle yazılmaz.
- Oturum kontrolü router'daki `redirect` ile yapılır, View giriş durumuna göre yönlendirme yapmaz.
- `Navigator` yalnızca alt sayfa ve diyalog kapatmak için kullanılır.

## Diller

- Türkçe (varsayılan), İngilizce, İspanyolca ve Almanca desteklenir. Yeni metin dört ARB dosyasına birden eklenir, ardından `flutter gen-l10n` çalıştırılır.
- Kullanıcıya görünen metin, tarih ve saat koda yazılmaz: `context.l10n` ve `core/localization.dart` kullanılır.
- Üretilen `app_localizations*.dart` dosyaları elle düzenlenmez.

## Backend: Supabase

- Backend olarak Supabase kullanılacak. Paket henüz ekli değildir, kullanıcı istediğinde eklenir.
- Supabase kodu yalnızca `data/data_sources/` içinde, var olan data source arayüzlerini uygulayarak yazılır. Değişim yalnızca `app/dependencies.dart` içinde yapılır.
- Supabase türleri ve hataları domain'e sızmaz, hatalar domain exception'larına çevrilir. Model anahtarları `snake_case`, kimlikler UUID'dir.
- Tablolarda RLS zorunludur. `service_role` anahtarı uygulamaya konmaz.
- `InMemory*` data source'ları geçicidir, veriler uygulama kapanınca silinir.

## Tasarım

- UI yazmadan veya değiştirmeden önce `docs/design/README.md` okunur, ilgili ekranın görseli açılır ve HTML'deki karşılığı incelenir.
- Renk, ölçü, metin ve akış HTML'den alınır. Tasarımdan sapmak gerekiyorsa önce kullanıcıya sorulur.
- Onaylı fark: Google ile giriş yoktur.
- Bir özelliğin tasarımda bulunması onu kodlama isteği sayılmaz, yalnızca istenen ekran yapılır.
- `docs/design/` kaynak dosyadır, kullanıcı istemeden değiştirilmez.

## Skill kullanımı

- Yeni feature, ekran veya use case eklerken ya da eski kodu taşırken: `create-feature`
- Mimari uyumu incelerken ve büyük bir değişikliği bitirirken: `review-architecture`

## Mock veri

- Tasarımdaki örnek veriler yalnızca `lib/app/demo/` içindedir ve `app/dependencies.dart` üzerinden bağlanır. Başka yere mock veri yazılmaz.
- Debug ve profile modda açık, release derlemesinde kapalıdır. Kapatmak için: `flutter run --dart-define=DEMO_DATA=false`

## İş bitirme kriteri

`dart format lib test`, `flutter analyze` ve `flutter test` hatasız geçmeden iş tamamlanmış sayılmaz.
