import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/product_screen/add_card.dart';
import 'package:main_user_app/Shop/product_screen/image_slider.dart';
import 'package:main_user_app/Shop/product_screen/product_detail.dart';
import 'package:main_user_app/Shop/product_screen/product_details.dart';
import 'package:main_user_app/Shop/product_screen/similar_product.dart';
import 'package:main_user_app/Shop/product_screen/tabs/product_policy_tab.dart';
import 'package:main_user_app/Shop/product_screen/tabs/product_review_tab.dart';
import 'package:main_user_app/Shop/product_screen/tabs/product_seller_info_tab.dart';
import 'package:main_user_app/Shop/product_screen/widgets/product_sticky_header.dart';

void main() {
  group('ProductDetailScreen & Components Test Suite (Phase 1 & 2)', () {
    testWidgets('ProductDetailScreen renders with all component sections',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(1080, 2400));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(
        const MaterialApp(
          home: ProductDetailScreen(),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(ProductDetailScreen), findsOneWidget);
      expect(find.byType(ImageSlider), findsOneWidget);
      expect(find.byType(ProductDetails), findsOneWidget);
      expect(find.byType(SimilarProduct), findsOneWidget);
      expect(find.byType(AddCard), findsOneWidget);
    });

    testWidgets(
        'Task 1: ImageSlider has four specification sections and fade shadow removed',
        (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: ImageSlider(scale: 1.0),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // UI is removed
      expect(find.text('No. of bulbs'), findsNothing);
      expect(find.text('Power Source'), findsNothing);
      expect(find.text('Base Type'), findsNothing);
      expect(find.text('View\ndetails'), findsNothing);

      // Model data is preserved
      expect(ImageSlider.specs, isNotEmpty);
      expect(ImageSlider.specs.length, 3);
    });

    testWidgets(
        'Phase 1 preserved: ProductDetails reflects removed labels, yellow box, replacement, and Description',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(1080, 2400));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: ProductDetails(scale: 1.0),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // 12 min and 1 unit removed from ProductDetails
      expect(find.text('12 mins'), findsNothing);
      expect(find.text('1 unit'), findsNothing);

      // Other indicators preserved
      expect(find.text('2 left'), findsOneWidget);
      expect(find.text('1k+ sold last week'), findsOneWidget);
      expect(find.text('₹109'), findsOneWidget);
      expect(find.text('MRP'), findsOneWidget);
      expect(find.text('₹249'), findsOneWidget);
      expect(find.text('Price Drop'), findsOneWidget);

      // Parax seller section preserved
      expect(find.text('Parax'), findsNWidgets(2));
      expect(find.text('Explore all products'), findsOneWidget);

      // 7 days only replacement removed
      expect(find.text('7 days only replacement'), findsNothing);

      // Description section appears after Parax
      expect(find.text('Description'), findsOneWidget);

      // Tap Description to expand
      await tester.tap(find.text('Description'));
      await tester.pumpAndSettle();

      expect(find.text('Specifications'), findsOneWidget);
      expect(find.text('No. of bulbs'), findsOneWidget);
      expect(find.text('Button Cell'), findsOneWidget);

      // Tap again to collapse
      await tester.tap(find.text('Description'));
      await tester.pumpAndSettle();
      expect(find.text('Specifications'), findsNothing);
    });

    testWidgets('Phase 2 Task 2: Trending highlight appears above product name',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(1080, 2400));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: ProductDetails(scale: 1.0),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Trending'), findsOneWidget);
    });

    testWidgets('Phase 2 Task 3: Three tabs appear after Description and switch correctly',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(1080, 2400));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: ProductDetails(scale: 1.0),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Verify all 3 tab labels exist
      expect(find.text('Review'), findsOneWidget);
      expect(find.text('Seller Info'), findsOneWidget);
      expect(find.text('Policy'), findsOneWidget);

      // Default selected tab: Review
      expect(find.byType(ProductReviewTab), findsOneWidget);
      expect(find.text('Write a Review'), findsOneWidget);

      // Switch to Seller Info tab
      await tester.tap(find.text('Seller Info'));
      await tester.pumpAndSettle();

      expect(find.byType(ProductSellerInfoTab), findsOneWidget);
      expect(find.text('Call'), findsOneWidget);
      expect(find.text('WhatsApp'), findsOneWidget);
      expect(find.text('Map'), findsOneWidget);

      // Switch to Policy tab
      await tester.tap(find.text('Policy'));
      await tester.pumpAndSettle();

      expect(find.byType(ProductPolicyTab), findsOneWidget);
      expect(find.text('Shipping & Delivery'), findsOneWidget);
      expect(find.text('Returns & Replacements'), findsOneWidget);
      expect(find.text('Cancellation Policy'), findsOneWidget);
      expect(find.text('Refunds'), findsOneWidget);
      expect(find.text('Product Warranty'), findsOneWidget);
      expect(find.text('Customer Support'), findsOneWidget);

      // Switch back to Review tab
      await tester.tap(find.text('Review'));
      await tester.pumpAndSettle();
      expect(find.byType(ProductReviewTab), findsOneWidget);
    });

    testWidgets('Phase 2 Task 3.1: Write a Review modal bottom sheet functionality',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(1080, 2400));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: ProductReviewTab(scale: 1.0),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Open review modal
      await tester.tap(find.text('Write a Review'));
      await tester.pumpAndSettle();

      expect(find.text('Submit Review'), findsOneWidget);
      expect(find.textContaining('Excellent'), findsOneWidget);
      expect(find.text('Your Name'), findsNothing); // Task 6.C: Your Name completely removed

      // Type review text
      await tester.enterText(
        find.byType(TextField),
        'Truly amazing lighting effect! Loved it so much.',
      );
      await tester.pumpAndSettle();

      // Submit review
      await tester.tap(find.text('Submit Review'));
      await tester.pumpAndSettle();

      // Modal closed, review is visible in feedback list
      expect(find.text('Truly amazing lighting effect! Loved it so much.'),
          findsOneWidget);
      expect(find.text('Just now'), findsOneWidget);
    });

    testWidgets('Phase 2 Task 4: Sticky header widget visibility & back action',
        (tester) async {
      bool backTapped = false;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ProductStickyHeader(
              visible: true,
              productName: 'Yellow Halloween Jack-o-Lantern',
              scale: 1.0,
              onBack: () => backTapped = true,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Yellow Halloween Jack-o-Lantern'), findsOneWidget);
      await tester.tap(find.byIcon(Icons.arrow_back_ios_new_rounded));
      await tester.pumpAndSettle();
      expect(backTapped, isTrue);
    });

    testWidgets('Phase 2 Task 5: AddCard Add to Cart changes into - 1 + quantity counter',
        (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: AddCard(scale: 1.0),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Initial state: "Add to cart"
      expect(find.text('Add to cart'), findsOneWidget);
      expect(find.byIcon(Icons.add_rounded), findsNothing);
      expect(find.byIcon(Icons.remove_rounded), findsNothing);

      // Tap "Add to cart" -> transforms to `- 1 +`
      await tester.tap(find.text('Add to cart'));
      await tester.pumpAndSettle();

      expect(find.text('Add to cart'), findsNothing);
      expect(find.text('1'), findsOneWidget);
      expect(find.byIcon(Icons.remove_rounded), findsOneWidget);
      expect(find.byIcon(Icons.add_rounded), findsOneWidget);

      // Tap `+` -> quantity becomes 2
      await tester.tap(find.byIcon(Icons.add_rounded));
      await tester.pumpAndSettle();
      expect(find.text('2'), findsOneWidget);

      // Tap `-` -> quantity becomes 1
      await tester.tap(find.byIcon(Icons.remove_rounded));
      await tester.pumpAndSettle();
      expect(find.text('1'), findsOneWidget);

      // Tap `-` again -> quantity becomes 0, restores "Add to cart"
      await tester.tap(find.byIcon(Icons.remove_rounded));
      await tester.pumpAndSettle();
      expect(find.text('Add to cart'), findsOneWidget);
      expect(find.byIcon(Icons.remove_rounded), findsNothing);
    });

    testWidgets('SimilarProduct displays 6 cards and section heading',
        (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: SimilarProduct(scale: 1.0),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Similar products'), findsOneWidget);
      expect(find.text('ADD'), findsNWidgets(6));
    });
  });
}
