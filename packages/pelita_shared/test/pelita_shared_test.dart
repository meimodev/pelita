import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pelita_shared/pelita_shared.dart';

void main() {
  test('design tokens expose brand palette', () {
    expect(PColors.flame, const Color(0xFFE8A53D));
    expect(PColors.cream, const Color(0xFFFBF7F0));
    expect(PRadii.pill, 999.0);
  });

  testWidgets('PFrameBase renders child', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: PFrameBase(child: Text('hello'))),
    );
    expect(find.text('hello'), findsOneWidget);
  });
}
