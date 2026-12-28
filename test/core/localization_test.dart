import 'package:benim_gunlugum/core/id.dart';
import 'package:benim_gunlugum/core/localization.dart';
import 'package:benim_gunlugum/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  setUpAll(initializeDateFormatting);

  AppLocalizations l10n(String code) => lookupAppLocalizations(Locale(code));
  final day = DateTime(2026, 12, 28);

  test('uzun tarih her dilde tasarımdaki biçimdedir', () {
    expect(l10n('tr').longDate(day), 'Pazartesi, 28 Aralık');
    expect(l10n('en').longDate(day), 'Monday, Dec 28');
    expect(l10n('es').longDate(day), 'Lunes, 28 de dic');
    expect(l10n('de').longDate(day), startsWith('Montag, 28. Dez'));
  });

  test('gün başlığı bugünü belirtir', () {
    expect(l10n('tr').dayTitle(day, day), 'Pazartesi, 28 Aralık (Bugün)');
    expect(l10n('tr').dayTitle(DateTime(2026, 12, 27), day), '27 Aralık 2026');
  });

  test('Türkçe sayı ekleri doğrudur', () {
    String text(int done) => l10n('tr').tasksProgress(done: done, total: 200);
    for (final suffixed in [
      "0'ı", "1'i", "2'si", "4'ü", "6'sı", "9'u", "10'u", //
      "20'si", "30'u", "40'ı", "100'ü", "101'i", "110'u",
    ]) {
      final number = int.parse(suffixed.split("'").first);
      expect(text(number), "200 görevden $suffixed tamamlandı");
    }
  });

  test('yüzde işareti dile göre yerleşir', () {
    expect(l10n('tr').vsLastWeek('+', 6), 'Geçen haftaya göre +%6');
    expect(l10n('de').vsLastWeek('-', 6), '-6% zur Vorwoche');
  });

  test('Türkçe büyük harf dönüşümü', () {
    expect(l10n('tr').upperCase('ik'), 'İK');
    expect(l10n('en').upperCase('ik'), 'IK');
  });

  test('newId Postgres uuid biçimindedir', () {
    expect(
      newId(),
      matches(
        RegExp(
          r'^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$',
        ),
      ),
    );
  });
}
