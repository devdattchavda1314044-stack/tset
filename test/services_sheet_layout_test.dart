import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Services/home_screen/category/services_category_section.dart';
import 'package:main_user_app/Services/home_screen/draggable_section/services_draggable_handle.dart';
import 'package:main_user_app/Services/home_screen/draggable_section/services_draggable_section.dart';
import 'package:main_user_app/Services/home_screen/draggable_section/slider/services_slider_section.dart';
import 'package:main_user_app/Services/home_screen/gifting_corner/services_chocolates_hampers_card.dart';
import 'package:main_user_app/Services/home_screen/gifting_corner/services_dry_fruits_card.dart';
import 'package:main_user_app/Services/home_screen/gifting_corner/services_gifting_corner_section.dart';
import 'package:main_user_app/Services/home_screen/gifting_corner/services_indian_sweets_card.dart';
import 'package:main_user_app/Services/home_screen/services_home_screen.dart';

void main() {
  Future<void> pumpServices(WidgetTester tester) async {
    tester.view.physicalSize = const Size(400, 850);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(const MaterialApp(home: ServicesHomeScreen()));
    await tester.pumpAndSettle();
  }

  double sheetTop(WidgetTester tester) =>
      tester.getTopLeft(find.byType(ServicesDraggableHandle)).dy;

  double categoryBottom(WidgetTester tester) =>
      tester.getBottomLeft(find.byType(ServicesCategorySection)).dy;

  testWidgets('categories sit inside the sheet above the slider', (
    WidgetTester tester,
  ) async {
    await pumpServices(tester);

    expect(find.byType(ServicesDraggableSection), findsOneWidget);
    expect(find.byType(ServicesCategorySection), findsOneWidget);
    expect(find.byType(ServicesDraggableHandle), findsOneWidget);

    final double handleTop = sheetTop(tester);
    final double categoryTop = tester
        .getTopLeft(find.byType(ServicesCategorySection))
        .dy;
    final double sliderTop = tester
        .getTopLeft(find.byType(ServicesSliderSection))
        .dy;

    expect(categoryTop, greaterThan(handleTop));
    expect(sliderTop, greaterThan(categoryTop));
    expect(tester.takeException(), isNull);
  });

  testWidgets('Show More expands the category grid inside the sheet', (
    WidgetTester tester,
  ) async {
    await pumpServices(tester);

    // The collapsed sheet rests immediately below the Gifting Corner section,
    // so the category grid is revealed by expanding the model box first.
    await tester.dragFrom(
      tester.getCenter(find.byType(ServicesDraggableHandle)),
      const Offset(0, -320),
    );
    await tester.pumpAndSettle();

    final double before = categoryBottom(tester);
    await tester.tap(find.text('Show More'));
    await tester.pumpAndSettle();

    expect(categoryBottom(tester), greaterThan(before));
    expect(
      tester.getTopLeft(find.byType(ServicesSliderSection)).dy,
      greaterThan(categoryBottom(tester)),
    );

    await tester.tap(find.text('Show More'));
    await tester.pumpAndSettle();

    expect(categoryBottom(tester), closeTo(before, 1.0));
    expect(tester.takeException(), isNull);
  });

  testWidgets('gifting corner section has the required composition', (
    WidgetTester tester,
  ) async {
    await pumpServices(tester);

    expect(find.byType(ServicesGiftingCornerSection), findsOneWidget);
    expect(find.text('Gifting Corner'), findsOneWidget);
    expect(find.text('Chocolates &\nHampers'), findsOneWidget);
    expect(find.text('Dry Fruits'), findsOneWidget);
    expect(find.text('Indian Sweets'), findsOneWidget);
    expect(find.byType(ServicesChocolatesHampersCard), findsOneWidget);
    expect(find.byType(ServicesDryFruitsCard), findsOneWidget);
    expect(find.byType(ServicesIndianSweetsCard), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
