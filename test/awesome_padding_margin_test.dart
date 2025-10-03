import 'package:awesome_padding_margin/awesome_extensions.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/widgets.dart';

void main() {
  testWidgets('Padding extension works', (tester) async {
    final widget = const Text("Test").paddingAll(10);
    await tester.pumpWidget(Directionality(
      textDirection: TextDirection.ltr,
      child: widget,
    ));

    expect(find.text("Test"), findsOneWidget);
  });

  testWidgets('Margin extension works', (tester) async {
    final widget = const Text("Test").marginAll(10);
    await tester.pumpWidget(Directionality(
      textDirection: TextDirection.ltr,
      child: widget,
    ));

    expect(find.text("Test"), findsOneWidget);
  });
}
