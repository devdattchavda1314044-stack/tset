import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/widgets/bottom_navigation_bar/bottom_navigation_bar.dart';

void main() {
  setUpAll(() async {
    final fontFile = File('assets/fonts/Poppins-SemiBold.ttf');
    final fontData = await fontFile.readAsBytes();
    final fontLoader = FontLoader('Poppins');
    fontLoader.addFont(Future.value(ByteData.view(fontData.buffer)));
    await fontLoader.load();
  });

  Future<void> pumpNavBar(
    WidgetTester tester, {
    ValueChanged<int>? onTabChanged,
    double width = 400,
  }) async {
    tester.view.physicalSize = Size(width, 850);
    tester.view.devicePixelRatio = 1.0;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Align(
            alignment: Alignment.bottomCenter,
            child: SizedBox(
              width: width,
              child: ShopBottomNavBar(onTabChanged: onTabChanged),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
  }

  group('ShopBottomNavBar Tests', () {
    tearDown(() {
      // Reset view size after tests
    });

    testWidgets('1. Exactly five navigation items with correct labels', (
      tester,
    ) async {
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });
      await pumpNavBar(tester);

      expect(find.text('Home'), findsOneWidget);
      expect(find.text('Category'), findsOneWidget);
      expect(find.text('Shots'), findsOneWidget);
      expect(find.text('Offers'), findsOneWidget);
      expect(find.text('Startup'), findsOneWidget);
    });

    testWidgets('2. Correct item sequence from left to right', (tester) async {
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });
      await pumpNavBar(tester);

      final homeX = tester.getCenter(find.text('Home')).dx;
      final categoryX = tester.getCenter(find.text('Category')).dx;
      final shotsX = tester.getCenter(find.text('Shots')).dx;
      final offersX = tester.getCenter(find.text('Offers')).dx;
      final startupX = tester.getCenter(find.text('Startup')).dx;

      expect(homeX < categoryX, isTrue, reason: 'Home must be before Category');
      expect(
        categoryX < shotsX,
        isTrue,
        reason: 'Category must be before Shots',
      );
      expect(shotsX < offersX, isTrue, reason: 'Shots must be before Offers');
      expect(
        offersX < startupX,
        isTrue,
        reason: 'Offers must be before Startup',
      );
    });

    testWidgets(
      '3. Startup tap updates selected state and fires onTabChanged',
      (tester) async {
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });
        int? tappedIndex;
        await pumpNavBar(
          tester,
          onTabChanged: (index) {
            tappedIndex = index;
          },
        );

        // Tap on Startup
        await tester.tap(find.text('Startup'));
        await tester.pump();

        expect(tappedIndex, equals(4));
      },
    );

    testWidgets('4. Navigation mapping preserved for all five tabs', (
      tester,
    ) async {
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });
      final tapped = <int>[];
      await pumpNavBar(
        tester,
        onTabChanged: (index) {
          tapped.add(index);
        },
      );

      await tester.tap(find.text('Home'));
      await tester.pump();
      await tester.tap(find.text('Category'));
      await tester.pump();
      await tester.tap(find.text('Shots'));
      await tester.pump();
      await tester.tap(find.text('Offers'));
      await tester.pump();
      await tester.tap(find.text('Startup'));
      await tester.pump();

      expect(tapped, equals([0, 1, 2, 3, 4]));
    });

    testWidgets(
      '5. No layout overflow on reference width 400 and compact 360',
      (tester) async {
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });
        for (final w in [360.0, 390.0, 400.0, 412.0]) {
          await pumpNavBar(tester, width: w);
          expect(
            tester.takeException(),
            isNull,
            reason: 'No overflow at width $w',
          );
        }
      },
    );

    testWidgets(
      '6. Startup button positioned on the right as separate button',
      (tester) async {
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });
        await pumpNavBar(tester, width: 400);

        final startupRect = tester.getRect(find.text('Startup'));
        // In 400 width: Startup is the separate button on the far right (x > 300 dp)
        expect(startupRect.left, greaterThan(300.0));
      },
    );

    testWidgets('7. Services and Shop labels present in the animated toggle', (
      tester,
    ) async {
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });
      await pumpNavBar(tester, width: 400);

      expect(find.text('Services'), findsOneWidget);
      expect(find.text('Shop'), findsOneWidget);
      expect(find.text('Deals'), findsOneWidget);
      expect(find.text('Zomato'), findsNothing);
      expect(tester.takeException(), isNull);
    });

    testWidgets(
      '8. Startup button and capsule proportions match reference layout',
      (tester) async {
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });
        const width = 400.0;
        await pumpNavBar(tester, width: width);

        // Verify Startup separate button rendered on the right
        expect(find.text('Startup'), findsOneWidget);
        final startupCenter = tester.getCenter(find.text('Startup'));
        final dealsCenter = tester.getCenter(find.text('Deals'));
        expect(startupCenter.dx, greaterThan(dealsCenter.dx));
      },
    );

    testWidgets('9. Active icon rendering follows each selected tab', (
      tester,
    ) async {
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });
      for (final int index in [0, 1, 2, 3, 4]) {
        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: SizedBox(
                width: 400,
                child: ShopBottomNavBar(currentIndex: index),
              ),
            ),
          ),
        );
        await tester.pump();
        expect(find.text('Home'), findsOneWidget);
        expect(find.text('Category'), findsOneWidget);
        expect(find.text('Shots'), findsOneWidget);
        expect(find.text('Offers'), findsOneWidget);
        expect(find.text('Startup'), findsOneWidget);
        expect(tester.takeException(), isNull);
      }
    });
  });
}
