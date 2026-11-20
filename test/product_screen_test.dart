import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/product_screen/add_card.dart';
import 'package:main_user_app/Shop/product_screen/image_slider.dart';
import 'package:main_user_app/Shop/product_screen/product_detail.dart';
import 'package:main_user_app/Shop/product_screen/product_details.dart';
import 'package:main_user_app/Shop/product_screen/similar_product.dart';

void main() {
  group('ProductDetailScreen & Components Test Suite', () {
    testWidgets('ProductDetailScreen renders with all 4 component sections',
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

    testWidgets('ImageSlider has specification items and View details',
        (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: ImageSlider(scale: 1.0),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('No. of bulbs'), findsOneWidget);
      expect(find.text('1'), findsOneWidget);
      expect(find.text('Power Source'), findsOneWidget);
      expect(find.text('Button Cell'), findsOneWidget);
      expect(find.text('Base Type'), findsOneWidget);
      expect(find.text('PVC'), findsOneWidget);
      expect(find.text('View\ndetails'), findsOneWidget);
    });

    testWidgets('ProductDetails displays exact product info and seller info',
        (tester) async {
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

      expect(find.text('12 mins'), findsOneWidget);
      expect(find.text('1 unit'), findsOneWidget);
      expect(find.text('2 left'), findsOneWidget);
      expect(find.text('1k+ sold last week'), findsOneWidget);
      expect(find.text('₹109'), findsOneWidget);
      expect(find.text('₹249'), findsOneWidget);
      expect(find.text('Price Drop'), findsOneWidget);
      expect(find.text('Parax'), findsNWidgets(2));
      expect(find.text('Explore all products'), findsOneWidget);
      expect(find.text('7 days only replacement'), findsOneWidget);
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

    testWidgets('AddCard displays bottom sticky bar elements',
        (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: AddCard(scale: 1.0),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('1 unit'), findsOneWidget);
      expect(find.text('₹109'), findsOneWidget);
      expect(find.text('MRP'), findsOneWidget);
      expect(find.text('₹249'), findsOneWidget);
      expect(find.text('Inclusive of all taxes'), findsOneWidget);
      expect(find.text('Add to cart'), findsOneWidget);
    });
  });
}
