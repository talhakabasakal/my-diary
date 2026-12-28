---
description: "Test yazım kuralları"
trigger: glob
globs: "test/**/*.dart"
---

# Test Kuralları

- Her use case, ViewModel ve RepositoryImpl için unit test, her View için en az bir widget testi yazılır.
- Başarı ve `Failure` yolları ayrı ayrı test edilir.
- Mock paketi yerine arayüzü uygulayan elle yazılmış fake sınıflar kullanılır (`FakeHabitRepository`).
- Hata düzeltmesi, hatayı yakalayan ve önce başarısız olan bir testle başlar.
- Testler gerçek depolamaya, ağa veya `DateTime.now()` değerine bağlı olmaz. Zaman dışarıdan verilir.
- Testi geçirmek için beklenti gevşetilmez, `skip` kullanılmaz.
