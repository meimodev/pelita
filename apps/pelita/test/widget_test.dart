import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pelita/main.dart';

void main() {
  testWidgets('PelitaApp builds without crashing', (WidgetTester tester) async {
    await tester.binding.setSurfaceSize(const Size(402, 874));
    await tester.pumpWidget(const ProviderScope(child: PelitaApp()));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.byType(MaterialApp), findsOneWidget);
    await tester.binding.setSurfaceSize(null);
  });
}
