import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/sdui/render/blocks/voucher_row_block.dart';
import 'package:main_user_app/Shop/sdui/render/section_model.dart';
import 'package:main_user_app/Shop/sdui/render/section_renderer.dart';
import 'package:main_user_app/Shop/sdui/render/shop_home_sections.dart';
import 'package:main_user_app/Shop/sdui/render/style_tokens.dart';

/// The seventh generic catalogue block (12-sdui-generic-catalogue.md §5.9).
///
/// The one that finishes the Shop home screen: `home_zomato_vouchers` was the
/// last band whose content lived in Dart, and §5.9 had recorded it as a miss —
/// a voucher's anatomy is horizontal, which neither `tile_grid` (image above
/// label) nor `cta_strip` (one bar, no items) can express without a flag.
///
/// Two things these tests are really about.
///
/// **`logo` is optional, and that is deliberate.** Every other block drops an
/// item with no artwork. A voucher must not, because the band it replaces
/// draws no artwork at all — its mark is a coloured square with a wordmark over
/// it — so the compiled-in default ships rows with `brand` and no `logo`. If
/// this block required artwork, the offline screen would lose the band.
///
/// **Reflow, not scale.** The band it replaces multiplies every position, size
/// and font by `width / 400`. Here `columns` decides how many bars sit across
/// and the type size is fixed, so a wider screen gives a bar more room instead
/// of magnifying it.

const String _logo = 'https://cdn.example.com/vouchers/brand.png';

Map<String, Object?> _voucher({
  String? label = '₹200 Zomato Voucher',
  String? brand = 'zomato',
  String? condition = 'On order above ₹999',
  Object? logo,
  Map<String, Object?>? action,
}) {
  return <String, Object?>{
    if (label != null) 'label': label,
    if (brand != null) 'brand': brand,
    if (condition != null) 'condition': condition,
    if (logo != null) 'logo': logo,
    if (action != null) 'action': action,
  };
}

SectionModel _block({
  List<Map<String, Object?>>? items,
  Map<String, Object?> config = const <String, Object?>{},
  Map<String, Object?> style = const <String, Object?>{},
  String uid = 'sec_vouchers',
}) {
  return SectionModel(
    uid: uid,
    type: ShopHomeSections.voucherRow,
    style: SectionStyle.fromJson(style),
    config: config,
    items: items ?? <Map<String, Object?>>[_voucher()],
  );
}

SectionRenderer _renderer() => ShopHomeSections.renderer(
      partyTabIndex: 0,
      onPartyTabSelected: (_) {},
      partyCarouselController: ScrollController(),
    );

Future<void> _pump(
  WidgetTester tester,
  SectionModel section, {
  double width = 400,
  void Function(Map<String, Object?>)? onAction,
}) async {
  tester.view.physicalSize = Size(width, 600);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: SizedBox(
          width: width,
          child: VoucherRowBlock(section: section, onAction: onAction),
        ),
      ),
    ),
  );
}

void main() {
  group('the block is registered', () {
    test('the renderer knows voucher_row, and it is a generic block', () {
      expect(_renderer().knows(ShopHomeSections.voucherRow), isTrue);
      expect(
        ShopHomeSections.genericBlocks,
        contains(ShopHomeSections.voucherRow),
      );
    });
  });

  group('content', () {
    testWidgets('renders a voucher from a payload row', (WidgetTester tester) async {
      await _pump(tester, _block());

      expect(find.text('₹200 Zomato Voucher'), findsOneWidget);
      expect(find.text('On order above ₹999'), findsOneWidget);
    });

    testWidgets('renders two vouchers side by side', (WidgetTester tester) async {
      await _pump(
        tester,
        _block(items: <Map<String, Object?>>[
          _voucher(),
          _voucher(label: '₹500 Zomato Voucher', condition: 'On order above ₹1,999'),
        ]),
      );

      expect(find.text('₹200 Zomato Voucher'), findsOneWidget);
      expect(find.text('₹500 Zomato Voucher'), findsOneWidget);

      // Side by side, not stacked: at 400dp the derived count is two, which is
      // what the band has always shown.
      final double first = tester.getTopLeft(find.text('₹200 Zomato Voucher')).dy;
      final double second = tester.getTopLeft(find.text('₹500 Zomato Voucher')).dy;
      expect(first, second);
    });

    testWidgets('a condition is optional', (WidgetTester tester) async {
      await _pump(tester, _block(items: <Map<String, Object?>>[
        _voucher(condition: null),
      ]));

      expect(find.text('₹200 Zomato Voucher'), findsOneWidget);
      expect(find.text('On order above ₹999'), findsNothing);
    });

    testWidgets('the heading shows only when there is one', (WidgetTester tester) async {
      await _pump(tester, _block());
      expect(find.text('Your vouchers'), findsNothing);

      await _pump(
        tester,
        _block(config: <String, Object?>{'heading': 'Your vouchers'}),
      );
      expect(find.text('Your vouchers'), findsOneWidget);
    });

    testWidgets('show_heading: false hides a heading that is set',
        (WidgetTester tester) async {
      // What the compiled-in default does: the band has never had a heading,
      // so the token is what keeps it off without dropping the field.
      await _pump(
        tester,
        _block(
          config: <String, Object?>{'heading': 'Your vouchers'},
          style: <String, Object?>{'show_heading': false},
        ),
      );

      expect(find.text('Your vouchers'), findsNothing);
      expect(find.text('₹200 Zomato Voucher'), findsOneWidget);
    });
  });

  group('the brand mark', () {
    testWidgets('with no logo, the wordmark stands in', (WidgetTester tester) async {
      await _pump(tester, _block());

      // The square carries `brand`. This is the case the compiled-in default
      // ships, so it is the one that must not render empty.
      expect(find.text('zomato'), findsOneWidget);
    });

    testWidgets('a row with a logo renders an image instead of the wordmark',
        (WidgetTester tester) async {
      await _pump(tester, _block(items: <Map<String, Object?>>[
        _voucher(logo: <String, Object?>{'url': _logo, 'kind': 'image'}),
      ]));

      expect(find.text('zomato'), findsNothing);
      expect(find.text('₹200 Zomato Voucher'), findsOneWidget);
    });

    testWidgets('no logo and no brand still renders the voucher',
        (WidgetTester tester) async {
      await _pump(tester, _block(items: <Map<String, Object?>>[
        _voucher(brand: null),
      ]));

      expect(find.text('₹200 Zomato Voucher'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });

  group('parsing is fail-soft', () {
    test('a row with no label is dropped', () {
      final List<VoucherEntry> parsed = VoucherEntry.parseAll(
        <Map<String, Object?>>[
          _voucher(label: null),
          _voucher(),
        ],
      );

      expect(parsed.length, 1);
      expect(parsed.single.label, '₹200 Zomato Voucher');
    });

    test('a row with a label and nothing else parses', () {
      // Unlike a tile, which needs artwork: a bar with only a value still
      // reads as a voucher.
      final List<VoucherEntry> parsed = VoucherEntry.parseAll(
        <Map<String, Object?>>[<String, Object?>{'label': '₹50 off'}],
      );

      expect(parsed.length, 1);
      expect(parsed.single.logo, isNull);
      expect(parsed.single.brand, isNull);
      expect(parsed.single.condition, isNull);
    });

    test('a logo that is not usable leaves the mark to the wordmark', () {
      final List<VoucherEntry> parsed = VoucherEntry.parseAll(
        <Map<String, Object?>>[_voucher(logo: 'not-a-url')],
      );

      expect(parsed.single.logo, isNull);
      expect(parsed.single.brand, 'zomato');
    });

    testWidgets('a block with no usable items renders nothing',
        (WidgetTester tester) async {
      await _pump(tester, _block(items: <Map<String, Object?>>[]));

      // Nothing, not an empty band: a heading over no vouchers is what §3.2
      // exists to make impossible.
      expect(find.byType(Wrap), findsNothing);
      expect(tester.takeException(), isNull);
    });
  });

  group('tapping', () {
    testWidgets('emits the row action', (WidgetTester tester) async {
      Map<String, Object?>? fired;

      await _pump(
        tester,
        _block(items: <Map<String, Object?>>[
          _voucher(action: <String, Object?>{
            'kind': 'surface',
            'target': 'shops.offers',
          }),
        ]),
        onAction: (Map<String, Object?> action) => fired = action,
      );

      await tester.tap(find.text('₹200 Zomato Voucher'));
      await tester.pump();

      expect(fired, isNotNull);
      expect(fired!['kind'], 'surface');
      expect(fired!['target'], 'shops.offers');
    });

    testWidgets('a row with no action is not tappable', (WidgetTester tester) async {
      await _pump(tester, _block());

      expect(find.byType(InkWell), findsNothing);
    });
  });

  group('reflow, not scale', () {
    test('two columns at the reference width', () {
      expect(VoucherRowBlock.deriveColumns(400, 8), 2);
    });

    test('a narrow screen never drops below the vocabulary floor', () {
      // One bar across would often read better, and is deliberately not
      // available: a block must never render a layout an editor could not have
      // chosen, and §4.2 permits only 2, 3 or 4.
      expect(VoucherRowBlock.deriveColumns(300, 8), VoucherRowBlock.minColumns);
      expect(VoucherRowBlock.deriveColumns(0, 8), VoucherRowBlock.minColumns);
      expect(VoucherRowBlock.deriveColumns(double.infinity, 8),
          VoucherRowBlock.minColumns);
    });

    test('a wide screen is capped at the vocabulary ceiling', () {
      expect(VoucherRowBlock.deriveColumns(4000, 8), VoucherRowBlock.maxColumns);
    });

    testWidgets('an explicit columns token wins over the derived count',
        (WidgetTester tester) async {
      await _pump(
        tester,
        _block(
          style: <String, Object?>{'columns': 2},
          items: <Map<String, Object?>>[
            _voucher(),
            _voucher(label: '₹500 Zomato Voucher'),
            _voucher(label: '₹1000 Zomato Voucher'),
          ],
        ),
        width: 1080,
      );

      // Two across at 1080dp, where the derived count would have been four —
      // so the third wraps onto a second run.
      final double first = tester.getTopLeft(find.text('₹200 Zomato Voucher')).dy;
      final double third = tester.getTopLeft(find.text('₹1000 Zomato Voucher')).dy;
      expect(third, greaterThan(first));
    });

    testWidgets('the type size does not grow with the viewport',
        (WidgetTester tester) async {
      await _pump(tester, _block(), width: 400);
      final double narrow = tester
          .widget<Text>(find.text('₹200 Zomato Voucher'))
          .style!
          .fontSize!;

      await _pump(tester, _block(), width: 1080);
      final double wide = tester
          .widget<Text>(find.text('₹200 Zomato Voucher'))
          .style!
          .fontSize!;

      // The specific thing the band this replaces got wrong.
      expect(wide, narrow);
    });
  });
}
