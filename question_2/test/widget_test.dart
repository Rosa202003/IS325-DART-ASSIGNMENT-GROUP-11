import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:question_2/main.dart';

void main() {
  testWidgets('checks a number as even or odd', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Even numbers from 1 to 100:'), findsOneWidget);

    await tester.enterText(find.byType(TextField), '5');
    await tester.tap(find.text('Check Number'));
    await tester.pump();

    expect(find.text('5 is an odd number'), findsOneWidget);
  });
}