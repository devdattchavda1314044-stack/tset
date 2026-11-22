import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/festive/advertisement/advertisement_media_widget.dart';
import 'package:main_user_app/Shop/festive/advertisement/advertisement_section.dart';

void main() {
  group('AdvertisementMediaWidget geometry', () {
    test('reference aspect ratio matches Figma frame 2:2 band', () {
      expect(AdvertisementMediaWidget.referenceWidth, 400.0);
      expect(AdvertisementMediaWidget.referenceHeight, 68.0);
      expect(
        AdvertisementMediaWidget.referenceAspectRatio,
        closeTo(400.0 / 68.0, 1e-12),
      );
      expect(
        AdvertisementMediaWidget.heightForWidth(400.0),
        closeTo(68.0, 1e-9),
      );
      expect(
        AdvertisementMediaWidget.heightForWidth(800.0),
        closeTo(136.0, 1e-9),
      );
    });
  });

  group('AdvertisementSection', () {
    testWidgets('renders one image at 400:68 and fills available width', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(400, 850);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            backgroundColor: Colors.white,
            body: Align(
              alignment: Alignment.topCenter,
              child: AdvertisementSection(),
            ),
          ),
        ),
      );
      await tester.pump();

      expect(find.byType(AdvertisementSection), findsOneWidget);
      expect(find.byType(AdvertisementMediaWidget), findsOneWidget);
      expect(find.byType(Image), findsOneWidget);

      final size = tester.getSize(find.byType(AdvertisementSection));
      expect(size.width, 400.0);
      expect(size.height, closeTo(68.0, 1e-6));
      expect(size.width / size.height, closeTo(400.0 / 68.0, 1e-6));
    });

    testWidgets('scales proportionally at a wider viewport', (tester) async {
      tester.view.physicalSize = const Size(800, 850);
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
              child: AdvertisementSection(),
            ),
          ),
        ),
      );
      await tester.pump();

      final size = tester.getSize(find.byType(AdvertisementSection));
      expect(size.width, 800.0);
      expect(size.height, closeTo(136.0, 1e-6));
    });

    testWidgets('video mode renders placeholder instead of the image', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(400, 850);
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
              child: AdvertisementMediaWidget(
                type: AdvertisementMediaType.video,
                videoUrl: 'https://example.test/ad.mp4',
              ),
            ),
          ),
        ),
      );
      await tester.pump();

      expect(find.byType(Image), findsNothing);
      final size = tester.getSize(find.byType(AdvertisementMediaWidget));
      expect(size.height, closeTo(68.0, 1e-6));
    });
  });

  // The "ShopScreen layout" group that used to live here has been removed:
  // `home_advertisement` was retired into a generic `banner` (doc 12 G4, §8
  // step G), so the band is no longer part of the compiled-in body and
  // "advertisement sits directly under the header" could only ever fail.
  //
  // What it was protecting is still covered. That the first body band meets
  // the header is asserted by test/sticky_search_category_bar_test.dart (now
  // against FestiveProductsSection); that a banner renders what the panel
  // sends is asserted by test/sdui_banner_block_test.dart; and the widget
  // itself is covered by the groups above.
}
