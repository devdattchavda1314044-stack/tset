import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Services/home_screen/draggable_section/christmas_services/christmas_category_tab.dart';
import 'package:main_user_app/Services/home_screen/draggable_section/christmas_services/christmas_services_data.dart';
import 'package:main_user_app/Services/home_screen/draggable_section/christmas_services/christmas_services_section.dart';

void main() {
  test('every Christmas category has provider cards', () {
    for (final category in ChristmasServicesData.categories) {
      expect(
        ChristmasServicesData.providersFor(category.id).length,
        greaterThanOrEqualTo(4),
        reason: '${category.name} needs enough cards to scroll horizontally.',
      );
    }
  });

  test('top picks uses featured providers from different categories', () {
    final providers = ChristmasServicesData.providersFor(
      ChristmasServicesData.topPicksCategoryId,
    );
    expect(providers.length, greaterThanOrEqualTo(4));
    expect(
      providers.map((provider) => provider.categoryId).toSet().length,
      greaterThanOrEqualTo(4),
    );
  });

  testWidgets('Christmas Services renders and switches categories', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(child: ChristmasServicesSection()),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Top Picks'), findsOneWidget);
    expect(find.text('Glow & Co. Cleaning'), findsOneWidget);
    expect(find.text('See all services'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.widgetWithText(ChristmasCategoryTab, 'Tailors'));
    await tester.pumpAndSettle();

    expect(find.text('North Star Tailors'), findsOneWidget);
    expect(find.text('Glow & Co. Cleaning'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('last Christmas category selects and switches services', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(child: ChristmasServicesSection()),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final Finder homeRepairsTab = find.widgetWithText(
      ChristmasCategoryTab,
      'Home Repairs',
    );
    await tester.ensureVisible(homeRepairsTab);
    await tester.pumpAndSettle();
    await tester.tap(homeRepairsTab);
    await tester.pumpAndSettle();

    expect(find.text('FixIt Home Services'), findsOneWidget);
    expect(find.text('Glow & Co. Cleaning'), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
