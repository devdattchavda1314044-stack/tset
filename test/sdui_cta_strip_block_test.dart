import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/sdui/render/blocks/cta_strip_block.dart';
import 'package:main_user_app/Shop/sdui/render/section_model.dart';
import 'package:main_user_app/Shop/sdui/render/section_renderer.dart';
import 'package:main_user_app/Shop/sdui/render/shop_home_sections.dart';
import 'package:main_user_app/Shop/sdui/render/style_tokens.dart';

/// The fourth generic catalogue block (12-sdui-generic-catalogue.md §5, §5.4).
///
/// The cheapest block in the catalogue, and the one that required correcting
/// the §5 table: both bands it replaces were filed as `product_rail` and
/// neither is a rail. One image, one label, one target.
///
/// What these tests are about: the bar is content-sized and its type is fixed,
/// where the two bands it replaces multiplied the box height, the radius, the
/// border *width* and every inset by `width / 400`.

const String _img = 'https://cdn.example.com/cta/assortment.png';

SectionModel _strip({
  Map<String, Object?>? config,
  Map<String, Object?> style = const <String, Object?>{},
  String uid = 'sec_cta',
}) {
  return SectionModel(
    uid: uid,
    type: ShopHomeSections.ctaStrip,
    style: SectionStyle.fromJson(style),
    config: config ??
        <String, Object?>{
          'label': 'Browse all party products',
          'action': <String, Object?>{'kind': 'surface', 'target': 'shops.home'},
          'media': <String, Object?>{'url': _img, 'kind': 'image'},
        },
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
          child: CtaStripBlock(section: section, onAction: onAction),
        ),
      ),
    ),
  );
}

BoxDecoration _barDecoration(WidgetTester tester) => tester
    .widget<Container>(find.descendant(
      of: find.byType(CtaStripBlock),
      matching: find.byType(Container),
    ))
    .decoration! as BoxDecoration;

void main() {
  group('reflow, not scale', () {
    testWidgets('the bar keeps its height as the width changes',
        (WidgetTester tester) async {
      // The bands this replaces computed `boxHeight * scale`, so on a tablet
      // the bar grew into a slab. Here only the label's room changes.
      final List<double> heights = <double>[];

      for (final double width in <double>[320, 400, 900]) {
        await _pump(tester, _strip(), width: width);
        heights.add(tester.getSize(find.byType(CtaStripBlock)).height);
      }

      expect(heights.first, heights[1]);
      expect(heights[1], heights.last);
      expect(heights.first, greaterThanOrEqualTo(CtaStripBlock.minHeight));
    });

    testWidgets('the label and the artwork keep their size',
        (WidgetTester tester) async {
      await _pump(tester, _strip(), width: 320);
      final double narrowText = tester
          .widget<Text>(find.text('Browse all party products'))
          .style!
          .fontSize!;
      final double narrowArt = tester.getSize(find.byType(Image).first).width;

      await _pump(tester, _strip(), width: 900);
      final double wideText = tester
          .widget<Text>(find.text('Browse all party products'))
          .style!
          .fontSize!;
      final double wideArt = tester.getSize(find.byType(Image).first).width;

      expect(wideText, narrowText);
      expect(wideArt, narrowArt);
      expect(narrowArt, CtaStripBlock.artworkSize);
    });

    testWidgets('a long label ellipsises rather than overflowing',
        (WidgetTester tester) async {
      await _pump(
        tester,
        _strip(config: <String, Object?>{
          'label': 'Browse every single party product we have ever stocked, '
              'including the ones nobody buys',
          'action': <String, Object?>{'kind': 'surface', 'target': 'shops.home'},
        }),
        width: 320,
      );

      final Text text = tester.widget<Text>(find.textContaining('Browse every'));
      expect(text.overflow, TextOverflow.ellipsis);
      expect(text.maxLines, 2);
      expect(tester.takeException(), isNull);
    });
  });

  group('it needs a label and a target', () {
    testWidgets('no label renders nothing', (WidgetTester tester) async {
      await _pump(
        tester,
        _strip(config: <String, Object?>{
          'action': <String, Object?>{'kind': 'surface', 'target': 'shops.home'},
        }),
      );

      expect(find.byType(InkWell), findsNothing);
      expect(find.byType(Image), findsNothing);
    });

    testWidgets('no usable target renders nothing',
        (WidgetTester tester) async {
      // An outlined bar that invites a tap and goes nowhere is worse than no
      // bar at all.
      for (final Object? action in <Object?>[
        null,
        <String, Object?>{'kind': 'none'},
        <String, Object?>{},
        'nonsense',
      ]) {
        await _pump(
          tester,
          _strip(config: <String, Object?>{
            'label': 'Browse all party products',
            'action': ?action,
          }),
        );

        expect(find.text('Browse all party products'), findsNothing,
            reason: '$action');
      }
    });
  });

  group('artwork', () {
    testWidgets('a remote url keeps the bundled asset as its fallback',
        (WidgetTester tester) async {
      await _pump(tester, _strip());

      final Iterable<String> assets = tester
          .widgetList<Image>(find.byType(Image))
          .map((Image image) => image.image)
          .whereType<AssetImage>()
          .map((AssetImage a) => a.assetName);

      expect(assets, contains(CtaStripBlock.fallbackAsset));
    });

    testWidgets('no media at all still renders the strip',
        (WidgetTester tester) async {
      // Unlike a banner or a tile, this block reads fine with no artwork —
      // it is a label and a chevron — so an absent image is not a reason to
      // skip it. It gets the bundled thumbnail.
      await _pump(
        tester,
        _strip(config: <String, Object?>{
          'label': 'Browse frequent purchases',
          'action': <String, Object?>{'kind': 'surface', 'target': 'shops.home'},
        }),
      );

      expect(find.text('Browse frequent purchases'), findsOneWidget);
      expect(find.byType(Image), findsOneWidget);
    });
  });

  group('tapping', () {
    testWidgets('reports the action it was given', (WidgetTester tester) async {
      Map<String, Object?>? fired;

      await _pump(
        tester,
        _strip(),
        onAction: (Map<String, Object?> a) => fired = a,
      );

      await tester.tap(find.byType(InkWell));
      expect(fired?['kind'], 'surface');
      expect(fired?['target'], 'shops.home');
    });

    testWidgets('is labelled as a button for a screen reader',
        (WidgetTester tester) async {
      await _pump(tester, _strip(), onAction: (_) {});

      expect(
        find.bySemanticsLabel('Browse all party products'),
        findsOneWidget,
      );
    });
  });

  group('styled per placement', () {
    testWidgets('corner none means a square bar; a token rounds it',
        (WidgetTester tester) async {
      await _pump(tester, _strip(style: <String, Object?>{'corner': 'none'}));
      expect(_barDecoration(tester).borderRadius, BorderRadius.zero);

      await _pump(tester, _strip(style: <String, Object?>{'corner': 'lg'}));
      expect(
        _barDecoration(tester).borderRadius,
        BorderRadius.circular(CornerToken.lg.value),
      );
    });
  });

  group('catalogue registration', () {
    test('cta_strip is renderable and is not a compiled-in default', () {
      expect(_renderer().knows(ShopHomeSections.ctaStrip), isTrue);
      expect(
        ShopHomeSections.defaults
            .any((SectionModel s) => s.type == ShopHomeSections.ctaStrip),
        isFalse,
      );
      expect(
        ShopHomeSections.genericBlocks,
        contains(ShopHomeSections.ctaStrip),
      );
    });

    test('both bands it covers are retired', () {
      final SectionRenderer renderer = _renderer();

      expect(
        renderer.knows(ShopHomeSections.retiredBrowsePartyProducts),
        isFalse,
      );
      expect(
        renderer.knows(ShopHomeSections.retiredBrowseFrequentPurchases),
        isFalse,
      );
      expect(
        ShopHomeSections.retired[ShopHomeSections.retiredBrowsePartyProducts],
        ShopHomeSections.ctaStrip,
      );
    });

    test('the tab/rail composite is built (§5.6 override)', () {
      // §5.6 decided the composite that owns tabs and rail together; the spec
      // override built it now as `tab_strip`. A presentational `tab_strip` was
      // rejected because it collapses into `icon_row`, so the composite owns
      // the selection. The bespoke party pair retires into it — the tombstones
      // are in `ShopHomeSections.retired` (see sdui_retired_type_test).
      final SectionRenderer renderer = _renderer();

      expect(renderer.knows(ShopHomeSections.tabStrip), isTrue);
      expect(ShopHomeSections.genericBlocks, contains('tab_strip'));
    });
  });
}
