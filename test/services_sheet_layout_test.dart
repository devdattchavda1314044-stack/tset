import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Services/home_screen/draggable_section/services_business_listing_banner.dart';
import 'package:main_user_app/Services/home_screen/draggable_section/services_draggable_handle.dart';
import 'package:main_user_app/Services/home_screen/draggable_section/services_draggable_section.dart';
import 'package:main_user_app/Services/home_screen/header/services_header_section.dart';
import 'package:main_user_app/Services/home_screen/services_home_screen.dart';
import 'package:main_user_app/Services/home_screen/six_boxes/services_six_boxes_section.dart';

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
      tester.getBottomLeft(find.byType(GridView)).dy;

  testWidgets('resting sheet sits 5px below the measured grid', (
    WidgetTester tester,
  ) async {
    await pumpServices(tester);

    expect(find.byType(ServicesDraggableSection), findsOneWidget);
    expect(sheetTop(tester) - categoryBottom(tester), closeTo(5, 1.0));
    expect(tester.takeException(), isNull);
  });

  testWidgets('full expansion stops at header bottom and collapses again', (
    WidgetTester tester,
  ) async {
    await pumpServices(tester);

    final double headerBottom =
        tester.getBottomLeft(find.byType(ServicesHeaderSection)).dy;
    final double initialTop = sheetTop(tester);

    await tester.dragFrom(
      tester.getCenter(find.byType(ServicesDraggableHandle)),
      const Offset(0, -420),
    );
    await tester.pumpAndSettle();

    // The header is never overlapped: the sheet top lands on its bottom edge.
    expect(sheetTop(tester), closeTo(headerBottom, 1.0));
    expect(sheetTop(tester), lessThan(initialTop));
    expect(
      tester.getBottomLeft(find.byType(ServicesHeaderSection)).dy,
      closeTo(headerBottom, 0.5),
    );

    await tester.dragFrom(
      tester.getCenter(find.byType(ServicesDraggableHandle)),
      const Offset(0, 420),
    );
    await tester.pumpAndSettle();

    expect(sheetTop(tester) - categoryBottom(tester), closeTo(5, 1.0));
    expect(tester.takeException(), isNull);
  });

  testWidgets('grid expansion moves the resting sheet edge with it', (
    WidgetTester tester,
  ) async {
    await pumpServices(tester);

    final double before = categoryBottom(tester);
    await tester.tap(find.text('Show More'));
    await tester.pumpAndSettle();

    expect(categoryBottom(tester), greaterThan(before));
    expect(sheetTop(tester) - categoryBottom(tester), closeTo(5, 1.0));

    await tester.tap(find.text('Show More'));
    await tester.pumpAndSettle();

    expect(categoryBottom(tester), closeTo(before, 1.0));
    expect(sheetTop(tester) - categoryBottom(tester), closeTo(5, 1.0));
    expect(tester.takeException(), isNull);
  });

  testWidgets('six boxes are white with a compact banner 10px below', (
    WidgetTester tester,
  ) async {
    await pumpServices(tester);

    final ColoredBox background = tester.widget<ColoredBox>(
      find
          .descendant(
            of: find.byType(ServicesSixBoxesSection),
            matching: find.byType(ColoredBox),
          )
          .first,
    );
    expect(background.color, Colors.white);

    final double boxesBottom =
        tester.getBottomLeft(find.byType(ServicesSixBoxesSection)).dy;
    final double bannerTop =
        tester.getTopLeft(find.byType(ServicesBusinessListingBanner)).dy;
    expect(bannerTop - boxesBottom, closeTo(10, 1.0));

    final double bannerHeight =
        tester.getSize(find.byType(ServicesBusinessListingBanner)).height;
    expect(bannerHeight, lessThan(60));
    expect(find.text('List your business'), findsOneWidget);
    expect(find.text('Free'), findsOneWidget);
    expect(find.text('Start Now'), findsOneWidget);
  });
}
