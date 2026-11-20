import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/header/brand_text.dart';
import 'package:main_user_app/Shop/header/delivery_address_section.dart';
import 'package:main_user_app/Shop/header/delivery_address_text.dart';
import 'package:main_user_app/Shop/header/delivery_summary.dart';
import 'package:main_user_app/Shop/header/delivery_time_text.dart';
import 'package:main_user_app/Shop/header/header_bg.dart';
import 'package:main_user_app/Shop/header/header_section.dart';
import 'package:main_user_app/Shop/header/profile_icon.dart';
import 'package:main_user_app/Shop/screen.dart';

void main() {
  group('Task 3.1.2 - Exact Figma Delivery Info & Profile Widgets', () {
    testWidgets('Renders all four elements with exact text content', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: HeaderSection())),
      );

      // 1. Brand text: Blinkit in
      expect(find.text('Blinkit in'), findsOneWidget);
      // 2. Delivery time: 8 minutes
      expect(find.text('8 minutes'), findsOneWidget);
      // 3. Delivery address: HOME - B/h nature park, 130 manas ⌄
      expect(find.text('HOME - B/h nature park, 130 manas ⌄'), findsOneWidget);
      // 4. Profile icon
      expect(find.byType(ProfileIcon), findsOneWidget);
      // Background preserved
      expect(find.byType(HeaderBackground), findsOneWidget);
    });

    testWidgets('Matches exact typography and style properties', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: DeliverySummary())),
      );

      // 1. Brand text style: Inter Bold 11px #FFFFFF
      final brandWidget = tester.widget<Text>(find.text('Blinkit in'));
      expect(brandWidget.style?.fontFamily, 'Inter');
      expect(brandWidget.style?.fontWeight, FontWeight.w700);
      expect(brandWidget.style?.fontSize, 11.0);
      expect(brandWidget.style?.color, Colors.white);

      // 2. Delivery time style: Inter Extra Bold 25px #FFFFFF, line-height 100%
      final timeWidget = tester.widget<Text>(find.text('8 minutes'));
      expect(timeWidget.style?.fontFamily, 'Inter');
      expect(timeWidget.style?.fontWeight, FontWeight.w800);
      expect(timeWidget.style?.fontSize, 25.0);
      expect(timeWidget.style?.height, 1.0);
      expect(timeWidget.style?.color, Colors.white);

      // 3. Address style: Inter Regular 13px #FFFFFF
      final addressWidget = tester.widget<Text>(
        find.text('HOME - B/h nature park, 130 manas ⌄'),
      );
      expect(addressWidget.style?.fontFamily, 'Inter');
      expect(addressWidget.style?.fontWeight, FontWeight.w400);
      expect(addressWidget.style?.fontSize, 13.0);
      expect(addressWidget.style?.color, Colors.white);
      expect(addressWidget.overflow, TextOverflow.ellipsis);
      expect(addressWidget.maxLines, 1);
    });

    testWidgets('ProfileIcon renders with 36x36 dimensions', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: ProfileIcon())),
      );

      final size = tester.getSize(find.byType(ProfileIcon));
      expect(size.width, 36.0);
      expect(size.height, 36.0);
    });

    testWidgets('DeliveryAddressSection itemSpacing is 3px', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: DeliveryAddressSection())),
      );

      final brandBox = tester.getRect(find.byType(BrandText));
      final timeBox = tester.getRect(find.byType(DeliveryTimeText));
      final addressBox = tester.getRect(find.byType(DeliveryAddressText));

      // Spacing between bottom of brand and top of time = 3px
      expect((timeBox.top - brandBox.bottom).round(), 3);
      // Spacing between bottom of time and top of address = 3px
      expect((addressBox.top - timeBox.bottom).round(), 3);
    });

    testWidgets('DeliverySummary has 13px horizontal padding and 70px height', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: Center(
              child: SizedBox(width: 400.0, child: DeliverySummary()),
            ),
          ),
        ),
      );

      final summaryRect = tester.getRect(find.byType(DeliverySummary));
      expect(summaryRect.height, 70.0);

      final brandBox = tester.getRect(find.byType(BrandText));
      final profileBox = tester.getRect(find.byType(ProfileIcon));

      // Left padding = 13 px
      expect((brandBox.left - summaryRect.left).round(), 13);
      // Right padding = 13 px
      expect((summaryRect.right - profileBox.right).round(), 13);
    });
  });

  group('STEP 4 — Responsive Viewport Verification', () {
    const viewports = <String, Size>{
      'Normal portrait phone (400x850)': Size(400, 850),
      'Small portrait phone (360x780)': Size(360, 780),
      'Large portrait phone (440x950)': Size(440, 950),
      'Landscape phone (850x400)': Size(850, 400),
      'Foldable phone folded narrow (320x800)': Size(320, 800),
      'Foldable phone unfolded wide (680x800)': Size(680, 800),
    };

    for (final entry in viewports.entries) {
      testWidgets('Viewport: ${entry.key}', (WidgetTester tester) async {
        tester.view.physicalSize = entry.value;
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        await tester.pumpWidget(const MaterialApp(home: ShopScreen()));
        await tester.pumpAndSettle();

        // 1. All four elements remain visible
        expect(find.text('Blinkit in'), findsOneWidget);
        expect(find.text('8 minutes'), findsOneWidget);
        expect(
          find.text('HOME - B/h nature park, 130 manas ⌄'),
          findsOneWidget,
        );
        expect(find.byType(ProfileIcon), findsOneWidget);

        // 2. Profile icon does NOT overlap the address text
        final addressRect = tester.getRect(find.byType(DeliveryAddressSection));
        final profileRect = tester.getRect(find.byType(ProfileIcon));
        expect(
          addressRect.right <= profileRect.left,
          isTrue,
          reason: 'Address must not overlap profile icon',
        );

        // 3. No layout errors / no overflow
        expect(tester.takeException(), isNull);
      });
    }
  });
}
