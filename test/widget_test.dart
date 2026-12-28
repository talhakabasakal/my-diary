import 'package:benim_gunlugum/main.dart' as app;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('uygulama giriş ekranıyla açılır', (tester) async {
    app.main();
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.login), findsOneWidget);
  });
}
