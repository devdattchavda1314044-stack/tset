import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Services/bottom_nav_bar/services_bottom_nav_bar.dart';
import 'package:main_user_app/Shop/widgets/bottom_navigation_bar/bottom_navigation_bar.dart';

void main() {
  setUpAll(() async {
    final fontFile = File('assets/fonts/Poppins-SemiBold.ttf');
    final fontData = await fontFile.readAsBytes();
    final fontLoader = FontLoader('Poppins');
    fontLoader.addFont(Future.value(ByteData.view(fontData.buffer)));
    await fontLoader.load();
  });
  testWidgets('Golden snapshot of Shop and Services bottom nav',
      (WidgetTester tester) async {
    const double width = 400.0;
    const double height = 150.0;
    tester.view.physicalSize = const Size(width, height);
    tester.view.devicePixelRatio = 1.0;

    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(fontFamily: 'Poppins'),
        home: const Scaffold(
          backgroundColor: Colors.white,
          body: Align(
            alignment: Alignment.bottomCenter,
            child: SizedBox(
              width: width,
              child: ShopBottomNavBar(currentIndex: 0),
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    await expectLater(
      find.byType(ShopBottomNavBar),
      matchesGoldenFile('goldens/captured_shop_nav.png'),
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(fontFamily: 'Poppins'),
        home: const Scaffold(
          backgroundColor: Color(0xFFFDF2DC),
          body: Align(
            alignment: Alignment.bottomCenter,
            child: SizedBox(
              width: width,
              child: ServicesBottomNavBar(currentIndex: 0),
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    await expectLater(
      find.byType(ServicesBottomNavBar),
      matchesGoldenFile('goldens/captured_services_nav.png'),
    );
  });

  testWidgets('All selected states of Shop and Services navigation bars',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(400, 850);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    for (final bool shop in <bool>[true, false]) {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(fontFamily: 'Poppins'),
          home: Scaffold(
            backgroundColor: Colors.white,
            body: Column(
              children: <Widget>[
                for (int i = 0; i < 5; i++)
                  SizedBox(
                    width: 400,
                    height: 165,
                    child: shop
                        ? ShopBottomNavBar(currentIndex: i)
                        : ServicesBottomNavBar(currentIndex: i),
                  ),
              ],
            ),
          ),
        ),
      );
      await tester.pump();

      await expectLater(
        find.byType(Scaffold),
        matchesGoldenFile(shop
            ? 'goldens/captured_shop_nav_states.png'
            : 'goldens/captured_services_nav_states.png'),
      );
    }
  });
}
