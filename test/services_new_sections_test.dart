import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Services/home_screen/draggable_section/beauty_and_grooming/services_beauty_and_grooming_section.dart';
import 'package:main_user_app/Services/home_screen/draggable_section/rent_and_hire/services_rent_and_hire_section.dart';
import 'package:main_user_app/Services/home_screen/draggable_section/services_business_listing_banner.dart';
import 'package:main_user_app/Services/home_screen/draggable_section/services_draggable_content.dart';
import 'package:main_user_app/Services/home_screen/draggable_section/trending_categories/services_trending_categories_section.dart';

void main() {
  Future<void> pumpContent(WidgetTester tester) async {
    tester.view.physicalSize = const Size(400, 2600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ServicesDraggableContent(scrollController: ScrollController()),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('new sections appear in order after the business banner', (
    WidgetTester tester,
  ) async {
    await pumpContent(tester);

    final double bannerTop =
        tester.getTopLeft(find.byType(ServicesBusinessListingBanner)).dy;
    final double beautyTop = tester
        .getTopLeft(find.byType(ServicesBeautyAndGroomingSection))
        .dy;
    final double rentTop =
        tester.getTopLeft(find.byType(ServicesRentAndHireSection)).dy;
    final double trendingTop =
        tester.getTopLeft(find.byType(ServicesTrendingCategoriesSection))
            .dy;

    expect(beautyTop, greaterThan(bannerTop));
    expect(rentTop, greaterThan(beautyTop));
    expect(trendingTop, greaterThan(rentTop));

    expect(find.text('Beauty and Grooming'), findsOneWidget);
    expect(find.text('Rent & Hire'), findsOneWidget);
    expect(find.text('Trending Categories near you'), findsOneWidget);
  });

  testWidgets('all reference labels and images are present', (
    WidgetTester tester,
  ) async {
    await pumpContent(tester);

    // Beauty labels are part of the extracted reference artwork.
    expect(
      find.image(const AssetImage(
        'assets/services/draggable_section/beauty_and_grooming/beauty_parlour.png',
      )),
      findsOneWidget,
    );
    expect(
      find.image(const AssetImage(
        'assets/services/draggable_section/beauty_and_grooming/beauty_makeup.png',
      )),
      findsOneWidget,
    );

    for (final String label in <String>[
      'HIRE\nVEHICLES',
      'RENT\nCLOTHES',
      'RENT\nFURNITURE',
      'RENT\nAPPLIANCE',
    ]) {
      expect(find.text(label), findsOneWidget);
    }

    for (final String label in <String>[
      'Car Rental',
      'Taxi Services',
      'Restaurants',
    ]) {
      expect(find.text(label), findsOneWidget);
    }
    for (final String count in <String>[
      '256 Searches',
      '368 Searches',
      '250 Searches',
    ]) {
      expect(find.text(count), findsOneWidget);
    }

    expect(
      find.image(const AssetImage(
        'assets/services/draggable_section/trending_categories/trending_car_rental.png',
      )),
      findsOneWidget,
    );

    final Finder horizontalLists = find.byWidgetPredicate(
      (Widget widget) =>
          widget is ListView && widget.scrollDirection == Axis.horizontal,
    );
    expect(horizontalLists, findsWidgets);
    final ListView horizontal = tester.widget<ListView>(horizontalLists.first);
    expect(horizontal.scrollDirection, Axis.horizontal);
    expect(tester.takeException(), isNull);
  });
}
