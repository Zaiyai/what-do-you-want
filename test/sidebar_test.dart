import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:what_do_you_want/sidebar.dart';

void main() {
  testWidgets(
    'sidebar labels stay hidden when the expanded sidebar is narrow',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SizedBox(
              width: 83.9,
              child: Sidebar(
                selectedIndex: 0,
                onItemSelected: (_) {},
                isExpanded: true,
                onToggle: () {},
              ),
            ),
          ),
        ),
      );

      expect(tester.takeException(), isNull);
      expect(find.text('Home'), findsNothing);
    },
  );

  testWidgets('sidebar labels do not overflow while opening', (
    WidgetTester tester,
  ) async {
    var isExpanded = false;

    await tester.pumpWidget(
      MaterialApp(
        home: StatefulBuilder(
          builder: (context, setState) => Scaffold(
            body: Sidebar(
              selectedIndex: 0,
              onItemSelected: (_) {},
              isExpanded: isExpanded,
              onToggle: () => setState(() => isExpanded = !isExpanded),
            ),
          ),
        ),
      ),
    );

    final collapsedIconX = tester.getTopLeft(find.byIcon(Icons.home)).dx;

    await tester.tap(find.byIcon(Icons.menu));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 150));

    expect(tester.takeException(), isNull);
    expect(
      tester.getTopLeft(find.byIcon(Icons.home)).dx,
      closeTo(collapsedIconX, 0.01),
    );

    await tester.pumpAndSettle();
    expect(find.text('Statistics'), findsOneWidget);
    expect(
      tester.getTopLeft(find.byIcon(Icons.home)).dx,
      closeTo(collapsedIconX, 0.01),
    );
  });
}
