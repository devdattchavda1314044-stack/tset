import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/festive/products/appliances_gadgets_card.dart';
import 'package:main_user_app/Shop/festive/products/festive_products_section.dart';

import 'package:main_user_app/Shop/festive/products/artisanal_gift_boxes_card.dart';
import 'package:main_user_app/Shop/festive/products/bedsheets_decor_dining_card.dart';
import 'package:main_user_app/Shop/festive/products/halloween_party_card.dart';
import 'package:main_user_app/Shop/festive/products/tea_light_candles_card.dart';

void main() {
  group('reference geometry vs Figma frame 2:2', () {
    test('TeaLightCandlesCard matches Figma node 2:12', () {
      expect(TeaLightCandlesCard.referenceWidth, closeTo(116.8, 1e-9));
      expect(TeaLightCandlesCard.referenceHeight, closeTo(263.0, 1e-9));
      expect(TeaLightCandlesCard.referenceRadius, 13.0);
    });

    test('BedsheetsDecorDiningCard matches Figma node 2:14', () {
      expect(BedsheetsDecorDiningCard.referenceWidth, closeTo(117.0, 1e-9));
      expect(BedsheetsDecorDiningCard.referenceHeight, closeTo(125.5, 1e-9));
      expect(BedsheetsDecorDiningCard.referenceRadius, 13.0);
    });

    test('ArtisanalGiftBoxesCard matches Figma node 2:16', () {
      expect(ArtisanalGiftBoxesCard.referenceWidth, closeTo(116.8, 1e-9));
      expect(ArtisanalGiftBoxesCard.referenceHeight, closeTo(125.5, 1e-9));
      expect(ArtisanalGiftBoxesCard.referenceRadius, 13.0);
    });

    test('AppliancesGadgetsCard matches Figma node 2:18', () {
      expect(AppliancesGadgetsCard.referenceWidth, closeTo(117.0, 1e-9));
      expect(AppliancesGadgetsCard.referenceHeight, closeTo(125.0, 1e-9));
      expect(AppliancesGadgetsCard.referenceRadius, 13.0);
    });

    test('HalloweenPartyCard matches Figma node 2:20', () {
      expect(HalloweenPartyCard.referenceWidth, closeTo(116.8, 1e-9));
      expect(HalloweenPartyCard.referenceHeight, closeTo(125.0, 1e-9));
      expect(HalloweenPartyCard.referenceRadius, 13.0);
    });
  });

  group('asset paths', () {
    test('each card points at a real asset path', () {
      expect(TeaLightCandlesCard.kBackgroundAsset, endsWith('.png'));
      expect(TeaLightCandlesCard.kProductAsset, endsWith('.png'));
      expect(BedsheetsDecorDiningCard.kDinnerPlatesAsset, endsWith('.png'));
      expect(BedsheetsDecorDiningCard.kVotiveCandleAsset, endsWith('.png'));
      expect(BedsheetsDecorDiningCard.kBeddingAsset, endsWith('.png'));
      expect(ArtisanalGiftBoxesCard.kPerfumeAsset, endsWith('.png'));
      expect(ArtisanalGiftBoxesCard.kHappyBoxAsset, endsWith('.png'));
      expect(ArtisanalGiftBoxesCard.kIncenseAsset, endsWith('.png'));
      expect(AppliancesGadgetsCard.kAirFryerAsset, endsWith('.png'));
      expect(AppliancesGadgetsCard.kSpeakerAsset, endsWith('.png'));
      expect(HalloweenPartyCard.kCandyAsset, endsWith('.png'));
      expect(HalloweenPartyCard.kSkeletonAsset, endsWith('.png'));
    });
  });

  group('rendering', () {
    testWidgets('renders the five cards at their Figma sizes', (tester) async {
      tester.view.physicalSize = const Size(400, 700);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Stack(
              children: const [
                Positioned(left: 12.5, top: 75, child: TeaLightCandlesCard()),
                Positioned(
                  left: 141.8,
                  top: 75,
                  child: BedsheetsDecorDiningCard(),
                ),
                Positioned(
                  left: 270.7,
                  top: 75,
                  child: ArtisanalGiftBoxesCard(),
                ),
                Positioned(
                  left: 141.8,
                  top: 213,
                  child: AppliancesGadgetsCard(),
                ),
                Positioned(left: 270.7, top: 213, child: HalloweenPartyCard()),
              ],
            ),
          ),
        ),
      );
      await tester.pump();

      expect(find.byType(TeaLightCandlesCard), findsOneWidget);
      expect(find.byType(BedsheetsDecorDiningCard), findsOneWidget);
      expect(find.byType(ArtisanalGiftBoxesCard), findsOneWidget);
      expect(find.byType(AppliancesGadgetsCard), findsOneWidget);
      expect(find.byType(HalloweenPartyCard), findsOneWidget);

      final tea = tester.getSize(find.byType(TeaLightCandlesCard));
      expect(tea.width, closeTo(116.8, 1e-6));
      expect(tea.height, closeTo(263.0, 1e-6));

      final bed = tester.getSize(find.byType(BedsheetsDecorDiningCard));
      expect(bed.width, closeTo(117.0, 1e-6));
      expect(bed.height, closeTo(125.5, 1e-6));

      final art = tester.getSize(find.byType(ArtisanalGiftBoxesCard));
      expect(art.width, closeTo(116.8, 1e-6));
      expect(art.height, closeTo(125.5, 1e-6));

      final app = tester.getSize(find.byType(AppliancesGadgetsCard));
      expect(app.width, closeTo(117.0, 1e-6));
      expect(app.height, closeTo(125.0, 1e-6));

      final hal = tester.getSize(find.byType(HalloweenPartyCard));
      expect(hal.width, closeTo(116.8, 1e-6));
      expect(hal.height, closeTo(125.0, 1e-6));

      // Tall left column spans both rows, ending at the bottom of row 2.
      final teaTop = tester.getTopLeft(find.byType(TeaLightCandlesCard)).dy;
      final teaBottom = tester
          .getBottomLeft(find.byType(TeaLightCandlesCard))
          .dy;
      final appTop = tester.getTopLeft(find.byType(AppliancesGadgetsCard)).dy;
      final appBottom = tester
          .getBottomLeft(find.byType(AppliancesGadgetsCard))
          .dy;
      expect(teaTop, closeTo(75, 1e-6));
      expect(teaBottom, closeTo(appBottom, 1e-6));
      expect(appTop, closeTo(213, 1e-6));

      // Row 1 cards and row 2 cards share the same Y starts.
      final bedTop = tester
          .getTopLeft(find.byType(BedsheetsDecorDiningCard))
          .dy;
      final artTop = tester.getTopLeft(find.byType(ArtisanalGiftBoxesCard)).dy;
      final halTop = tester.getTopLeft(find.byType(HalloweenPartyCard)).dy;
      expect(bedTop, closeTo(75, 1e-6));
      expect(artTop, closeTo(75, 1e-6));
      expect(halTop, closeTo(213, 1e-6));
    });
  });
  group('FestiveProductsSection', () {
    testWidgets(
      'renders inside FestiveProductsSection with merged 2-row layout',
      (tester) async {
        tester.view.physicalSize = const Size(400, 800);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        await tester.pumpWidget(
          const MaterialApp(
            home: Scaffold(
              body: SingleChildScrollView(child: FestiveProductsSection()),
            ),
          ),
        );
        await tester.pump();

        expect(find.byType(FestiveProductsSection), findsOneWidget);
        expect(find.byType(TeaLightCandlesCard), findsOneWidget);
        expect(find.byType(BedsheetsDecorDiningCard), findsOneWidget);
        expect(find.byType(ArtisanalGiftBoxesCard), findsOneWidget);
        expect(find.byType(AppliancesGadgetsCard), findsOneWidget);
        expect(find.byType(HalloweenPartyCard), findsOneWidget);

        final sectionSize = tester.getSize(find.byType(FestiveProductsSection));
        expect(sectionSize.width, 400.0);
        expect(sectionSize.height, 282.0);

        final teaPos = tester.getTopLeft(find.byType(TeaLightCandlesCard));
        final bedPos = tester.getTopLeft(find.byType(BedsheetsDecorDiningCard));
        final artPos = tester.getTopLeft(find.byType(ArtisanalGiftBoxesCard));
        final appPos = tester.getTopLeft(find.byType(AppliancesGadgetsCard));
        final halPos = tester.getTopLeft(find.byType(HalloweenPartyCard));

        expect(teaPos.dx, closeTo(12.5, 1e-6));
        expect(teaPos.dy, closeTo(7.0, 1e-6));
        expect(bedPos.dx, closeTo(141.8, 1e-6));
        expect(bedPos.dy, closeTo(7.0, 1e-6));
        expect(artPos.dx, closeTo(270.7, 1e-6));
        expect(artPos.dy, closeTo(7.0, 1e-6));
        expect(appPos.dx, closeTo(141.8, 1e-6));
        expect(appPos.dy, closeTo(145.0, 1e-6));
        expect(halPos.dx, closeTo(270.7, 1e-6));
        expect(halPos.dy, closeTo(145.0, 1e-6));
      },
    );

    testWidgets('scales proportionally on wider screen', (tester) async {
      tester.view.physicalSize = const Size(800, 1200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(child: FestiveProductsSection()),
          ),
        ),
      );
      await tester.pump();

      final sectionSize = tester.getSize(find.byType(FestiveProductsSection));
      expect(sectionSize.width, 800.0);
      expect(sectionSize.height, closeTo(564.0, 1e-6));

      final teaSize = tester.getSize(find.byType(TeaLightCandlesCard));
      expect(teaSize.width, closeTo(116.8 * 2.0, 1e-6));
      expect(teaSize.height, closeTo(263.0 * 2.0, 1e-6));
    });
  });
}
