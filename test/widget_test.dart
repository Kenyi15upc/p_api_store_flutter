import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:p1/main.dart';

void main() {
  testWidgets('Carga TiendaPage smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: TiendaPage(),
      ),
    );

    expect(find.text('Mi tienda Fake'), findsOneWidget);
  });
}
