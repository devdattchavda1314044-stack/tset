import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Services/home_screen/category/services_category_item.dart';
import 'package:main_user_app/Services/home_screen/category/services_category_section.dart';

void main() {
  Future<void> pumpCategory(WidgetTester tester) async {
    tester.view.physicalSize = const Size(400, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Align(
            alignment: Alignment.topCenter,
            child: ServicesCategorySection(),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('shows 3 rows with 11 categories plus Show More', (
    WidgetTester tester,
  ) async {
    await pumpCategory(tester);

    expect(find.byType(ServicesCategoryItem), findsNWidgets(12));
    expect(find.text('Show More'), findsOneWidget);
    expect(find.text('Jobs'), findsNothing);
    expect(find.text('Loans'), findsNothing);
    expect(find.text('Real Estate'), findsNothing);
    expect(find.text('PG/Hostel'), findsNothing);

    // 400px wide / 4 columns = 100px cells; each row is 0.76 * cell width.
    final Size gridSize = tester.getSize(find.byType(GridView));
    expect(gridSize.height, closeTo(3 * 100 * 0.76, 0.5));

    final ColoredBox background = tester.widget<ColoredBox>(
      find
          .descendant(
            of: find.byType(ServicesCategorySection),
            matching: find.byType(ColoredBox),
          )
          .first,
    );
    expect(background.color, const Color(0xFFFFFFFF));
  });

  testWidgets('Show More expands and collapses the grid', (
    WidgetTester tester,
  ) async {
    await pumpCategory(tester);

    await tester.tap(find.text('Show More'));
    await tester.pumpAndSettle();

    expect(find.byType(ServicesCategoryItem), findsNWidgets(16));
    expect(find.text('Jobs'), findsOneWidget);
    expect(find.text('Loans'), findsOneWidget);
    expect(find.text('Real Estate'), findsOneWidget);
    expect(find.text('PG/Hostel'), findsOneWidget);
    expect(find.text('Show More'), findsOneWidget);
    final Size expandedGridSize = tester.getSize(find.byType(GridView));
    expect(expandedGridSize.height, closeTo(4 * 100 * 0.76, 0.5));

    await tester.tap(find.text('Show More'));
    await tester.pumpAndSettle();

    expect(find.byType(ServicesCategoryItem), findsNWidgets(12));
    expect(find.text('Jobs'), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
