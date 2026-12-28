import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:benim_gunlugum/main.dart';

void main() {
  testWidgets('Anasayfada alışkanlıklar listelenir ve işaretlenebilir', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Günlük Alışkanlıklarım'), findsOneWidget);
    expect(find.byType(CheckboxListTile), findsNWidgets(5));
    expect(find.text('0/5'), findsOneWidget);

    await tester.tap(find.text('Kitap oku'));
    await tester.pumpAndSettle();
    expect(find.text('1/5'), findsOneWidget);

    await tester.tap(find.text('Kitap oku'));
    await tester.pumpAndSettle();
    expect(find.text('0/5'), findsOneWidget);
  });
}
