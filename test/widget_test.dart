import 'package:repository_practice/main.dart' as app;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('filters names without regard to case and clears the filter', (
    tester,
  ) async {
    app.main();
    await tester.pumpAndSettle();

    expect(find.text('Ani'), findsOneWidget);
    expect(find.text('Karthik'), findsOneWidget);

    final searchField = find.byType(TextField);
    await tester.enterText(searchField, 'ANI');
    await tester.pumpAndSettle();

    expect(find.text('Ani'), findsOneWidget);
    expect(find.text('Karthik'), findsNothing);

    await tester.enterText(searchField, '');
    await tester.pumpAndSettle();

    expect(find.text('Karthik'), findsOneWidget);
  });

  testWidgets('toggles the name search title', (tester) async {
    app.main();
    await tester.pumpAndSettle();

    final toggle = find.text('Toggle Title');
    final title = find.text('Name Search');
    expect(title, findsNothing);

    await tester.tap(toggle);
    await tester.pumpAndSettle();
    expect(title, findsOneWidget);

    await tester.tap(toggle);
    await tester.pumpAndSettle();
    expect(title, findsNothing);
  });
}
