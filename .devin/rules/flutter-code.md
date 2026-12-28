---
description: "Dart ve Flutter kod yazım kuralları"
trigger: glob
globs: "lib/**/*.dart"
---

# Flutter Kod Kuralları

## Genel

- Material widget'ları `package:material_ui/material_ui.dart` üzerinden gelir. `package:flutter/material.dart` import edilmez.
- Kod İngilizce yazılır, kullanıcıya görünen metinler ARB dosyalarından gelir.
- Dosyalar `snake_case`, sınıflar `PascalCase`. Ekler: `HabitsView`, `HabitsViewModel`, `HabitModel`, `HabitRepository`, `HabitRepositoryImpl`, `HabitLocalDataSource`. Use case adı fiille başlar: `ToggleHabit`.
- Entity ve model sınıfları değişmezdir: `final` alanlar, `const` constructor, `copyWith`.
- `!` ve `dynamic` kullanmaktan kaçınılır. `dynamic` yalnızca JSON sınırında kabul edilir.

## View

- İş kuralı, veri erişimi ve hesaplama içermez. ViewModel'i dinler ve kullanıcı eylemini ona iletir.
- `setState` yalnızca animasyon, odak gibi geçici UI durumu içindir.
- Büyük `build` metotları `_buildX()` yerine ayrı widget sınıflarına bölünür.
- Renk ve yazı stili `context.colors`, `context.texts` ve `context.statusColors` ile alınır, sabit renk yazılmaz.
- ViewModel `ViewModelBuilder` ile oluşturulur ve kapatılır. `core/widgets/` içinde karşılığı olan widget yeniden yazılmaz.
- Yükleniyor, hata, boş ve dolu durumların hepsi gösterilir.
- `IconData` ve `Color` entity'ye girmez, eşleme presentation katmanında yapılır.

## ViewModel

- `core/view_model.dart` içindeki `ViewModel` sınıfından türer. State private alanlarda durur ve getter ile okunur.
- Listeler `UnmodifiableListView` ile dışarı verilir.
- Kullanıcıya gösterilecek metin üretmez, durum bildirir (`hasError`). Metni View seçer.

## Hata yönetimi

- Repository `Result<T>` döndürür. Exception yalnızca `RepositoryImpl` içinde, `guard` ve `toResults` ile `Failure` yapılır.
- `Error` türleri (programlama hataları) yakalanmaz: `on Exception catch (e)` kullanılır.
- Hata sessizce yutulmaz, `Failure` her zaman ele alınır.
