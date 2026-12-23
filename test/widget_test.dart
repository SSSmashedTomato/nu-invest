import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:nu_invest/main.dart';

void main() {
  testWidgets('abre na Home (Total investido) e navega para Caixinhas', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(472, 1024);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const NuInvestApp());
    await tester.pumpAndSettle();

    expect(find.text('Total investido'), findsOneWidget);
    expect(find.text('R\$ 11.720,30'), findsOneWidget);
    expect(find.text('5 Caixinhas'), findsOneWidget);

    await tester.tap(find.text('5 Caixinhas'));
    await tester.pumpAndSettle();

    expect(find.text('Caixinhas'), findsOneWidget);
    expect(find.text('R\$ 11.720,30'), findsOneWidget);

    await tester.tap(find.byTooltip('Fechar'));
    await tester.pumpAndSettle();

    expect(find.text('Total investido'), findsOneWidget);
  });
}
