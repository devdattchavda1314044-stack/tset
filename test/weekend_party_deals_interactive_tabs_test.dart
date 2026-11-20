import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/weekend_party_deals/party_collections_section.dart';
import 'package:main_user_app/Shop/weekend_party_deals/party_product_carousel.dart';
import 'package:main_user_app/Shop/weekend_party_deals/party_product_groups.dart';
import 'package:main_user_app/Shop/weekend_party_deals/party_product_card.dart';

void main() {
  group('Weekend Party Deals Interactive Tabs', () {
    testWidgets('Default selected tab is Starting ₹39 (index 0)', (tester) async {
      tester.view.physicalSize = const Size(400, 850);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: PartyCollectionsSection(initialIndex: 0),
          ),
        ),
      );

      expect(find.text('Starting at ₹39'), findsOneWidget);
      expect(find.text('Starting at ₹19'), findsOneWidget);
      expect(find.text('Starting at ₹49'), findsOneWidget);
    });

    testWidgets('All three tabs are tappable and change selection', (tester) async {
      tester.view.physicalSize = const Size(400, 850);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      int? selectedIndex;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PartyCollectionsSection(
              initialIndex: 0,
              onTabSelected: (index) {
                selectedIndex = index;
              },
            ),
          ),
        ),
      );

      // Tap Starting ₹19 tab
      await tester.tap(find.text('Starting at ₹19'));
      await tester.pumpAndSettle();
      expect(selectedIndex, 1);

      // Tap Starting ₹49 tab
      await tester.tap(find.text('Starting at ₹49'));
      await tester.pumpAndSettle();
      expect(selectedIndex, 2);

      // Tap Starting ₹39 tab
      await tester.tap(find.text('Starting at ₹39'));
      await tester.pumpAndSettle();
      expect(selectedIndex, 0);
    });

    testWidgets('Different products display for each tab', (tester) async {
      tester.view.physicalSize = const Size(400, 850);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      int tabIndex = 0;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: StatefulBuilder(
              builder: (context, setState) {
                return Column(
                  children: [
                    PartyCollectionsSection(
                      initialIndex: tabIndex,
                      onTabSelected: (index) {
                        setState(() {
                          tabIndex = index;
                        });
                      },
                    ),
                    PartyProductCarousel(
                      products: PartyProductGroups.forIndex(tabIndex),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      );

      // Default: Group A (Starting ₹39)
      expect(find.text('Fake Blood (Red) - Toyshine'), findsOneWidget);
      expect(find.text('₹49'), findsOneWidget);

      // Switch to Starting ₹19 (Group B)
      await tester.tap(find.text('Starting at ₹19'));
      await tester.pumpAndSettle();
      expect(find.text('Halloween Candy Pumpkin Mix'), findsOneWidget);
      expect(find.text('₹19'), findsOneWidget);

      // Switch to Starting ₹49 (Group C)
      await tester.tap(find.text('Starting at ₹49'));
      await tester.pumpAndSettle();
      expect(find.text('Picfest Fake Currency For Game Set'), findsOneWidget);

      // Switch back to Starting ₹39 (Group A)
      await tester.tap(find.text('Starting at ₹39'));
      await tester.pumpAndSettle();
      expect(find.text('Fake Blood (Red) - Toyshine'), findsOneWidget);
    });

    testWidgets('Carousel scrolls horizontally for each tab', (tester) async {
      tester.view.physicalSize = const Size(400, 850);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: PartyProductCarousel(
                products: PartyProductGroups.groupA,
              ),
            ),
          ),
        ),
      );

      // Verify multiple product cards exist
      expect(find.byType(PartyProductCard), findsNWidgets(3));

      // Find the horizontal scrollable
      final scrollable = find.descendant(
        of: find.byType(PartyProductCarousel),
        matching: find.byType(SingleChildScrollView),
      );
      expect(scrollable, findsOneWidget);

      // Verify initial scroll position
      final scrollableWidget = tester.widget<SingleChildScrollView>(scrollable);
      expect(scrollableWidget.scrollDirection, Axis.horizontal);
    });

    testWidgets('Carousel controller resets when tab changes', (tester) async {
      tester.view.physicalSize = const Size(400, 850);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      int tabIndex = 0;
      bool resetCalled = false;
      final scrollController = ScrollController();
      addTearDown(() => scrollController.dispose());

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: StatefulBuilder(
                builder: (context, setState) {
                  return Column(
                    children: [
                      PartyCollectionsSection(
                        initialIndex: tabIndex,
                        onTabSelected: (index) {
                          setState(() {
                            tabIndex = index;
                          });
                          if (scrollController.hasClients) {
                            scrollController.jumpTo(0);
                            resetCalled = true;
                          }
                        },
                      ),
                      PartyProductCarousel(
                        products: PartyProductGroups.forIndex(tabIndex),
                        scrollController: scrollController,
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Verify controller is attached
      expect(scrollController.hasClients, isTrue);

      // Switch tab
      await tester.tap(find.text('Starting at ₹19'));
      await tester.pumpAndSettle();

      // Verify reset was called
      expect(resetCalled, isTrue);
      
      // Verify scroll position is at start
      expect(scrollController.offset, 0);
    });

    testWidgets('Product groups contain different products', (tester) async {
      expect(PartyProductGroups.groupA.length, 3);
      expect(PartyProductGroups.groupB.length, 3);
      expect(PartyProductGroups.groupC.length, 3);

      expect(PartyProductGroups.groupA[0].id, '3:2483');
      expect(PartyProductGroups.groupB[0].id, 'candy-1');
      expect(PartyProductGroups.groupC[0].id, 'card-1');

      expect(PartyProductGroups.forIndex(0), PartyProductGroups.groupA);
      expect(PartyProductGroups.forIndex(1), PartyProductGroups.groupB);
      expect(PartyProductGroups.forIndex(2), PartyProductGroups.groupC);
    });
  });
}
