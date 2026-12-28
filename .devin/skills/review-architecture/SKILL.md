---
name: review-architecture
description: Flutter kodunun MVVM ve Clean Architecture kurallarına uyumunu denetler, katman ihlallerini dosya ve satırla raporlar. Mimari inceleme, kod inceleme veya katman kontrolü istendiğinde ve büyük bir değişiklik tamamlanırken kullanılır.
argument-hint: "[dosya veya feature]"
---

# Mimari İnceleme

Ölçüt `.devin/rules/` altındaki kurallardır. Kapsam verilmediyse `git status` ve `git diff HEAD` ile değişen Dart dosyalarını, değişiklik yoksa bütün `lib/` klasörünü incele.

## 1. Otomatik tarama

Aşağıdaki desenleri ara. Her eşleşme bir adaydır, raporlamadan önce dosyayı okuyup doğrula.

| Nerede | Desen | İhlal |
| --- | --- | --- |
| `lib/features/*/domain/` | `package:\|/data/\|/presentation/` | Domain dışa bağımlı |
| `lib/features/*/data/` | `/presentation/\|material_ui\|flutter/(material\|widgets\|cupertino)` | Data UI'a bağımlı |
| `lib/features/*/presentation/` | `/data/` | Presentation data'ya bağımlı |
| `lib/features/*/presentation/view_models/` | `material_ui\|flutter/(material\|widgets\|cupertino)\|BuildContext` | ViewModel UI'a bağımlı |
| `lib/features/*/presentation/{views,widgets}/` | `/use_cases/\|/repositories/` | View, ViewModel'i atlıyor |
| `lib/` | `package:flutter/material.dart` | `material_ui` kullanılmalı |
| `lib/` | `print\(` | Kişisel veri loglanabilir |

Tablodaki `\|` regex'te `|` olarak yazılır.

## 2. Elle inceleme

- View içinde iş kuralı, hesaplama veya geçici UI durumu dışında `setState` var mı?
- Somut repository veya data source `app/dependencies.dart` dışında oluşturuluyor mu?
- `Failure` her yerde ele alınıyor mu? Exception `RepositoryImpl` dışına sızıyor mu?
- Feature'lar birbirinin `data` veya `presentation` klasörüne erişiyor mu?
- Değişen use case, ViewModel, RepositoryImpl ve View'ların testi var mı?
- Onaysız paket eklenmiş mi?

## 3. Doğrulama

`dart format --output=none --set-exit-if-changed lib test`, `flutter analyze` ve `flutter test` çalıştır.

## 4. Rapor

Bulguları önem sırasıyla yaz. Kullanıcı istemedikçe kodu değiştirme.

- **Kritik:** Bağımlılık yönü ihlali, veri kaybı veya kişisel veri sızıntısı
- **Önemli:** Yanlış katmandaki mantık, ele alınmayan hata, eksik test
- **Öneri:** İsimlendirme ve okunabilirlik

Her bulgu için dosya ve satırı, ihlal edilen kuralı ve somut düzeltmeyi belirt. İhlal yoksa bunu açıkça söyle.
