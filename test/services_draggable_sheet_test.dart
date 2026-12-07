import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Services/home_screen/category/services_category_section.dart';
import 'package:main_user_app/Services/home_screen/draggable_section/services_draggable_handle.dart';
import 'package:main_user_app/Services/home_screen/draggable_section/services_draggable_section.dart';
import 'package:main_user_app/Services/home_screen/draggable_section/slider/services_slider_section.dart';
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

  testWidgets('Services draggable sheet overlays and expands', (
    WidgetTester tester,
  ) async {
    await pumpServices(tester);

    expect(find.byType(ServicesDraggableSection), findsOneWidget);
    expect(find.byType(ServicesDraggableHandle), findsOneWidget);
    // Both categories and slider live inside the same draggable sheet.
    expect(find.byType(ServicesSliderSection), findsOneWidget);
    expect(find.byType(ServicesCategorySection), findsOneWidget);
    final double handleTop = tester
        .getTopLeft(find.byType(ServicesDraggableHandle))
        .dy;
    final double categoryTop = tester
        .getTopLeft(find.byType(ServicesCategorySection))
        .dy;
    final double sliderTop = tester
        .getTopLeft(find.byType(ServicesSliderSection))
        .dy;
    expect(categoryTop, greaterThan(handleTop));
    expect(sliderTop, greaterThan(categoryTop));

    final double initialTop = handleTop;

    final Offset handle = tester.getCenter(
      find.byType(ServicesDraggableHandle),
    );
    await tester.dragFrom(handle, const Offset(0, -260));
    await tester.pumpAndSettle();

    final double expandedTop = tester
        .getTopLeft(find.byType(ServicesDraggableHandle))
        .dy;
    expect(expandedTop, lessThan(initialTop));

    expect(find.text('List your business'), findsOneWidget);
    final double bannerTop = tester
        .getTopLeft(find.text('List your business'))
        .dy;
    expect(bannerTop, greaterThan(expandedTop));
    expect(
      bannerTop,
      greaterThan(tester.getBottomLeft(find.byType(ServicesSliderSection)).dy),
    );

    expect(expandedTop, greaterThan(0));
    expect(find.text('Startup'), findsOneWidget);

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

    await tester.dragFrom(const Offset(200, 180), const Offset(0, -320));
    await tester.pumpAndSettle();

    final double after = tester
        .getTopLeft(find.byType(ServicesDraggableHandle))
        .dy;

    expect(after, lessThan(before));
    expect(tester.takeException(), isNull);
  });
}
