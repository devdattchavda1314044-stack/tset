import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Offer/sdui/offer_sections.dart';
import 'package:main_user_app/Shop/sdui/render/blocks/product_feed_block.dart';
import 'package:main_user_app/Shop/sdui/render/blocks/product_list_block.dart';
import 'package:main_user_app/Shop/sdui/render/section_model.dart';
import 'package:main_user_app/Shop/sdui/render/shop_home_sections.dart';
import 'package:main_user_app/Shop/sdui/render/style_tokens.dart';

/// `product_feed` (large cards) and `product_list` (rows): the two vertical
/// product blocks (14-app-builder.md §11). Both take the product rail's item
/// fields, so every product source can fill them.

Map<String, Object?> _item(String label, {Object? action}) => <String, Object?>{
  'image': <String, Object?>{'url': 'https://cdn.example.com/$label.png'},
  'label': label,
  'unit': '500 g',
  'price': '₹180',
  'mrp': '₹210',
  'discount': '14% OFF',
  'action': ?action,
};

SectionModel _section(
  String type, {
  List<Map<String, Object?>>? items,
  Map<String, Object?> style = const <String, Object?>{},
}) {
  return SectionModel(
    uid: 'sec_$type',
    type: type,
    style: SectionStyle.fromJson(style),
    config: const <String, Object?>{'heading': 'Featured this week'},
    items: items ?? <Map<String, Object?>>[_item('Laddu'), _item('Ghee')],
  );
}

Future<void> _pump(WidgetTester tester, Widget child) async {
  tester.view.physicalSize = const Size(360, 2000);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(body: SingleChildScrollView(child: child)),
    ),
  );
}

Color? _colourOf(WidgetTester tester, String text) =>
    tester.widget<Text>(find.text(text)).style?.color;

void main() {
  for (final String type in <String>['product_feed', 'product_list']) {
    Widget build(
      SectionModel section, {
      void Function(Map<String, Object?>)? onAction,
    }) {
      return type == 'product_feed'
          ? ProductFeedBlock(section: section, onAction: onAction)
          : ProductListBlock(section: section, onAction: onAction);
    }

    group(type, () {
      testWidgets('draws the heading and every product', (
        WidgetTester tester,
      ) async {
        await _pump(tester, build(_section(type)));

        expect(find.text('Featured this week'), findsOneWidget);
        expect(find.text('Laddu'), findsOneWidget);
        expect(find.text('Ghee'), findsOneWidget);
        expect(find.text('₹180'), findsNWidgets(2));
        expect(find.text('14% OFF'), findsNWidgets(2));
        expect(tester.takeException(), isNull);
      });

      testWidgets('skips a row with no name, and draws nothing for none', (
        WidgetTester tester,
      ) async {
        await _pump(
          tester,
          build(
            _section(
              type,
              items: <Map<String, Object?>>[
                <String, Object?>{'price': '₹1'},
              ],
            ),
          ),
        );

        expect(find.text('Featured this week'), findsNothing);
        expect(find.text('₹1'), findsNothing);
      });

      testWidgets('a tap reports the product action', (
        WidgetTester tester,
      ) async {
        final List<Map<String, Object?>> taps = <Map<String, Object?>>[];
        const Map<String, Object?> action = <String, Object?>{
          'kind': 'category',
          'uid': 'c1',
        };

        await _pump(
          tester,
          build(
            _section(
              type,
              items: <Map<String, Object?>>[_item('Laddu', action: action)],
            ),
            onAction: taps.add,
          ),
        );
        await tester.tap(find.text('Laddu'));

        expect(taps, <Map<String, Object?>>[action]);
      });

      testWidgets('ink follows the ground', (WidgetTester tester) async {
        await _pump(tester, build(_section(type)));
        expect(
          _colourOf(tester, 'Featured this week'),
          const Color(0xFF152033),
        );

        // On a dark ground the product name must not stay dark on dark. The
        // row block puts its rows on white cards there, so its names stay dark.
        await _pump(
          tester,
          build(
            _section(type, style: <String, Object?>{'background': 'dark_band'}),
          ),
        );
        expect(
          _colourOf(tester, 'Featured this week'),
          const Color(0xFFFFFFFF),
        );
        expect(
          _colourOf(tester, 'Laddu'),
          type == 'product_feed'
              ? const Color(0xFFFFFFFF)
              : const Color(0xFF152033),
        );
      });

      test('both screens can draw it', () {
        expect(ShopHomeSections.genericBlocks, contains(type));
        expect(OfferSections.genericBlocks, contains(type));
      });
    });
  }

  testWidgets('a large card takes its picture shape from the placement', (
    WidgetTester tester,
  ) async {
    Future<double> pictureHeight(String aspect) async {
      await _pump(
        tester,
        ProductFeedBlock(
          section: _section(
            'product_feed',
            style: <String, Object?>{'aspect': aspect},
          ),
        ),
      );
      return tester.getSize(find.byType(AspectRatio).first).height;
    }

    expect(await pictureHeight('16:9'), closeTo(360 * 9 / 16, 0.5));
    expect(await pictureHeight('4:5'), closeTo(360 * 5 / 4, 0.5));
  });

  testWidgets(
    'rows are divided on a plain ground and carded on a coloured one',
    (WidgetTester tester) async {
      await _pump(tester, ProductListBlock(section: _section('product_list')));
      expect(find.byType(Divider), findsOneWidget);
      expect(find.byType(ProductRowCard), findsNothing);

      await _pump(
        tester,
        ProductListBlock(
          section: _section(
            'product_list',
            style: <String, Object?>{'background': 'primary_soft'},
          ),
        ),
      );
      expect(find.byType(Divider), findsNothing);
      expect(find.byType(ProductRowCard), findsNWidgets(2));
    },
  );
}
