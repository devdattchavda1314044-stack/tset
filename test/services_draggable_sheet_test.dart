import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Services/home_screen/draggable_section/services_draggable_handle.dart';
import 'package:main_user_app/Services/home_screen/draggable_section/services_draggable_section.dart';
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

  testWidgets('Services draggable sheet overlays and expands', (
    WidgetTester tester,
  ) async {
    await pumpServices(tester);

    expect(find.byType(ServicesDraggableSection), findsOneWidget);
    expect(find.byType(ServicesDraggableHandle), findsOneWidget);
    // The six-box section lives inside the sheet, never duplicated on page.
    expect(find.byType(ServicesSixBoxesSection), findsOneWidget);

    final double initialTop = tester
        .getTopLeft(find.byType(ServicesDraggableHandle))
        .dy;
    final double boxesTop = tester
        .getTopLeft(find.byType(ServicesSixBoxesSection))
        .dy;
    expect(boxesTop, greaterThan(initialTop));

    // Drag the grey handle upward: the sheet must rise and cover the page.
    final Offset handle = tester.getCenter(
      find.byType(ServicesDraggableHandle),
    );
    await tester.dragFrom(handle, const Offset(0, -260));
    await tester.pumpAndSettle();

    final double expandedTop = tester
        .getTopLeft(find.byType(ServicesDraggableHandle))
        .dy;
    expect(expandedTop, lessThan(initialTop));

    // Six boxes and banner move together, in order, inside the sheet.
    expect(find.text('List your business'), findsOneWidget);
    final double bannerTop = tester
        .getTopLeft(find.text('List your business'))
        .dy;
    final double expandedBoxesTop = tester
        .getTopLeft(find.byType(ServicesSixBoxesSection))
        .dy;
    expect(expandedBoxesTop, greaterThan(expandedTop));
    expect(bannerTop, greaterThan(expandedBoxesTop));

    // Status bar / header area stays uncovered and bottom nav stays present.
    expect(expandedTop, greaterThan(0));
    expect(find.text('Startup'), findsOneWidget);

    // Drag back down: the sheet collapses again.
    final Offset expandedHandle = tester.getCenter(
      find.byType(ServicesDraggableHandle),
    );
    await tester.dragFrom(expandedHandle, const Offset(0, 300));
    await tester.pumpAndSettle();

    final double collapsedTop = tester
        .getTopLeft(find.byType(ServicesDraggableHandle))
        .dy;
    expect(collapsedTop, greaterThan(expandedTop));
    expect(tester.takeException(), isNull);
  });

  testWidgets('Upward page drag expands the sheet via overscroll', (
    WidgetTester tester,
  ) async {
    await pumpServices(tester);

    final double before = tester
        .getTopLeft(find.byType(ServicesDraggableHandle))
        .dy;

    // The page is shorter than the viewport after moving the six boxes into
    // the sheet, so this drag reaches the page as overscroll.
    await tester.dragFrom(const Offset(200, 180), const Offset(0, -320));
    await tester.pumpAndSettle();

    final double after = tester
        .getTopLeft(find.byType(ServicesDraggableHandle))
        .dy;

    expect(after, lessThan(before));
    expect(tester.takeException(), isNull);
  });
}
