import 'package:benim_gunlugum/app/app.dart';
import 'package:benim_gunlugum/app/dependencies.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  WidgetController.hitTestWarningShouldBeFatal = true;

  Future<void> waitForMessageToClose(WidgetTester tester) async {
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
  }

  Future<void> openApp(
    WidgetTester tester, {
    String language = 'tr',
    bool useDemoData = true,
  }) async {
    tester.view.physicalSize = const Size(360, 740);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.localesTestValue = [Locale(language)];
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    await tester.pumpWidget(
      App(
        createDependencies: () => Dependencies(
          now: () => DateTime(2026, 12, 28, 9),
          useDemoData: useDemoData,
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> signIn(WidgetTester tester) async {
    await tester.tap(find.byIcon(Icons.login));
    await tester.pumpAndSettle();
    await waitForMessageToClose(tester);
  }

  Future<void> openTab(WidgetTester tester, int index) async {
    await tester.tap(find.byType(NavigationDestination).at(index));
    await tester.pumpAndSettle();
  }

  Future<void> tapText(WidgetTester tester, String text) async {
    await tester.pumpAndSettle();
    await Scrollable.ensureVisible(
      tester.element(find.text(text).last),
      alignment: 0.5,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text(text).last);
    await tester.pumpAndSettle();
    await waitForMessageToClose(tester);
  }

  testWidgets('girişte Google seçeneği yoktur, hatalı şifre reddedilir', (
    tester,
  ) async {
    await openApp(tester);
    expect(find.textContaining('Google'), findsNothing);
    expect(find.text('benimgunlugum@masterfabric.co'), findsOneWidget);
    expect(
      tester.getRect(find.widgetWithText(TextButton, 'Şifremi Unuttum?')).right,
      tester.getRect(find.byType(FilledButton)).right,
    );

    await tester.enterText(find.byType(TextFormField).first, '');
    await tester.enterText(find.byType(TextFormField).last, '');

    await tester.tap(find.byIcon(Icons.login));
    await tester.pumpAndSettle();
    expect(find.text('Bu alan zorunludur'), findsNWidgets(2));

    await tester.enterText(
      find.byType(TextFormField).first,
      'benimgunlugum@masterfabric.co',
    );
    await tester.enterText(find.byType(TextFormField).last, 'yanlış');
    await tester.tap(find.byIcon(Icons.login));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('E-posta veya şifre hatalı'), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
  });

  testWidgets('kayıt olan kullanıcı boş ana sayfaya geçer', (tester) async {
    await openApp(tester);
    await tapText(tester, 'Kayıt Ol');
    final fields = find.byType(TextFormField);
    for (final (index, text) in [
      'Ada',
      'ada@example.com',
      'gizli123',
      'gizli123',
    ].indexed) {
      await tester.enterText(fields.at(index), text);
    }
    await tapText(tester, 'Kayıt Ol');
    expect(find.text('Günaydın!'), findsOneWidget);
  });

  testWidgets('şifre sıfırlama onayı gösterir ve girişe döner', (tester) async {
    await openApp(tester);
    await tapText(tester, 'Şifremi Unuttum?');
    await tester.enterText(find.byType(TextFormField), 'ada@example.com');
    await tapText(tester, 'Sıfırlama Bağlantısı Gönder');
    expect(find.text('E-posta Gönderildi!'), findsOneWidget);
    await tapText(tester, 'Giriş Ekranına Dön');
    expect(find.byIcon(Icons.login), findsOneWidget);
  });

  testWidgets('görev eklenir, düzenlenir, tamamlanır ve silinir', (
    tester,
  ) async {
    await openApp(tester);
    await signIn(tester);
    expect(find.text("7 görevden 4'ü tamamlandı"), findsOneWidget);

    await tapText(tester, 'Yeni Görev');
    await tapText(tester, 'Görevi Kaydet');
    expect(find.text('Bu alan zorunludur'), findsOneWidget);
    await tester.enterText(find.byType(TextFormField).first, 'Test görevi');
    await tapText(tester, 'Görevi Kaydet');
    expect(find.text("8 görevden 4'ü tamamlandı"), findsOneWidget);

    await tapText(tester, 'Test görevi');
    await tapText(tester, 'Düzenle');
    expect(find.text('Görevi Düzenle'), findsOneWidget);
    await tester.enterText(find.byType(TextFormField).first, 'Yeni ad');
    await tapText(tester, 'Görevi Güncelle');

    await tapText(tester, 'Yeni ad');
    await tapText(tester, 'Tamamlandı Olarak İşaretle');
    expect(find.text('Tamamlanmadı Olarak İşaretle'), findsOneWidget);
    await tapText(tester, 'Sil');
    expect(find.text('Yeni ad'), findsNothing);
    expect(find.text("7 görevden 4'ü tamamlandı"), findsOneWidget);
  });

  testWidgets('kategori filtresi listeyi daraltır', (tester) async {
    await openApp(tester);
    await signIn(tester);
    await tester.ensureVisible(find.text('Sağlık').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sağlık').first);
    await tester.pumpAndSettle();
    expect(find.text('30 dakika tempolu yürüyüş'), findsOneWidget);
    expect(find.text('Sabah planlaması ve e-posta kontrolü'), findsNothing);
  });

  testWidgets('takvimde gün seçilir ve kaydırınca ay değişir', (tester) async {
    await openApp(tester);
    await signIn(tester);
    await openTab(tester, 1);
    expect(find.text('Pazartesi, 28 Aralık (Bugün)'), findsOneWidget);

    await tester.tap(find.text('27'));
    await tester.pumpAndSettle();
    expect(find.text('27 Aralık 2026'), findsOneWidget);
    expect(find.text('5 tamamlandı · 0 bekliyor'), findsOneWidget);

    await tester.fling(find.text('16'), const Offset(-200, 0), 1000);
    await tester.pumpAndSettle();
    expect(find.text('Ocak 2027'), findsOneWidget);
  });

  testWidgets('istatistikler tasarımdaki mock değerleri gösterir', (
    tester,
  ) async {
    await openApp(tester);
    await signIn(tester);
    await openTab(tester, 2);
    for (final text in [
      '82%',
      'Geçen haftaya göre +%6',
      'Perşembe',
      '%94 görev tamamlandı',
      '57%',
      '86%',
      '38',
      '8',
      '18/21 görev (86%)',
      '4/6 görev (67%)',
    ]) {
      expect(find.text(text), findsOneWidget, reason: text);
    }
  });

  testWidgets('hazır dolu kayıt formu demo hesabını açar', (tester) async {
    await openApp(tester);
    await tapText(tester, 'Kayıt Ol');
    await tapText(tester, 'Kayıt Ol');
    expect(find.text("7 görevden 4'ü tamamlandı"), findsOneWidget);
  });

  testWidgets('mock veri kapalıyken giriş formu boş başlar', (tester) async {
    await openApp(tester, useDemoData: false);
    expect(find.text('benimgunlugum@masterfabric.co'), findsNothing);
  });

  testWidgets('dil ve tema profilden değişir, çıkış girişe döner', (
    tester,
  ) async {
    await openApp(tester);
    await signIn(tester);
    await openTab(tester, 3);
    expect(find.text('12 Günlük Seri'), findsOneWidget);

    await tester.tap(find.byType(Switch).last);
    await tester.pumpAndSettle();
    expect(
      Theme.of(tester.element(find.byType(NavigationBar))).brightness,
      Brightness.dark,
    );

    await tapText(tester, 'Uygulama Dili');
    await tapText(tester, 'English (US)');
    expect(find.text('Profile'), findsWidgets);

    await tapText(tester, 'Log Out');
    expect(find.text('Sign In'), findsOneWidget);
  });

  for (final language in ['tr', 'en', 'es', 'de']) {
    testWidgets('bütün ekranlar küçük telefonda taşmadan açılır: $language', (
      tester,
    ) async {
      await openApp(tester, language: language);
      await signIn(tester);
      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();
      for (var index = 0; index < 4; index++) {
        await openTab(tester, index);
      }
      await tester.tap(find.byIcon(Icons.edit_outlined));
      await tester.pumpAndSettle();
      expect(find.byType(TextFormField), findsNWidgets(2));
    });
  }
}
