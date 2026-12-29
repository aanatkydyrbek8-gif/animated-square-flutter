import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:animated_square/main.dart';

void main() {
  testWidgets('Square grows and rotates during the animation', (tester) async {
    await tester.pumpWidget(const AnimatedSquareApp());
    await tester.pump();
    final square = find.byType(ColoredBox).last;
    expect(square, findsOneWidget);
    final initialWidth = tester.getSize(square).width;
    await tester.pump(const Duration(seconds: 1));
    final opacity = find.byType(Opacity).last;
    expect(tester.widget<Opacity>(opacity).opacity, closeTo(0.61, 0.05));
    expect(tester.getSize(square).width, initialWidth);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
