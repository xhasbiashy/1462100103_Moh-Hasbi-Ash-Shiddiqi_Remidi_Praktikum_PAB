import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:praktikum_pab_remidi/main.dart';

void main() {
  testWidgets('SpaceNews Core app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const SpaceNewsCoreApp());

    expect(find.byType(MaterialApp), findsOneWidget);
  });
}