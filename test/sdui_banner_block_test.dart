import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/sdui/render/blocks/banner_block.dart';
import 'package:main_user_app/Shop/sdui/render/section_model.dart';
import 'package:main_user_app/Shop/sdui/render/section_renderer.dart';
import 'package:main_user_app/Shop/sdui/render/shop_home_sections.dart';
import 'package:main_user_app/Shop/sdui/render/style_tokens.dart';
import 'package:main_user_app/Shop/sdui/surface_view.dart';

/// The first generic catalogue block (12-sdui-generic-catalogue.md step E).
///
/// Two properties matter more than the rest, and are what these tests are
/// really about:
///
/// 1. **Responsive by reflow, not scale.** A wider screen gets a wider,
///    shorter banner — never a magnified one. Doc 12 §10.3 names the
///    `_DesignScale` approach as the specific trap to avoid.
/// 2. **No blank slots.** Remote artwork goes through `MediaRef`, so the
///    bundled asset is both the placeholder and the error widget.

const String _remote = 'https://cdn.example.com/banners/diwali.png';

SectionModel _banner({
  Map<String, Object?>? config,
  Map<String, Object?> style = const <String, Object?>{},
  String uid = 'sec_banner',
}) {
  return SectionModel(
    uid: uid,
    type: ShopHomeSections.banner,
    style: SectionStyle.fromJson(style),
    config: config ??
        <String, Object?>{
          'media': <String, Object?>{'url': _remote, 'kind': 'image'},
        },
  );
}

SectionRenderer _renderer() => ShopHomeSections.renderer(
      partyTabIndex: 0,
      onPartyTabSelected: (_) {},
      partyCarouselController: ScrollController(),
    );

Future<void> _pumpBanner(
  WidgetTester tester,
  SectionModel section, {
  double width = 400,
  void Function(Map<String, Object?>)? onAction,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: Center(
          child: SizedBox(
            width: width,
            child: BannerBlock(section: section, onAction: onAction),
          ),
        ),
      ),
    ),
  );
}

void main() {
  group('reflow, not scale', () {
    testWidgets('height follows width through the aspect token',
        (WidgetTester tester) async {
      // Doubling the width doubles the width and leaves the *ratio* alone. A
      // scaling approach would also grow the type and the padding; this one
      // only gives the artwork more room.
      for (final double width in <double>[320, 400, 800]) {
        await _pumpBanner(
          tester,
          _banner(style: <String, Object?>{'aspect': '16:9'}),
          width: width,
        );

        final Size size = tester.getSize(find.byType(AspectRatio));

        expect(size.width, width);
        expect(size.height, closeTo(width * 9 / 16, 0.5),
            reason: 'at width $width');
      }
    });

    testWidgets('the aspect token decides the shape, per placement',
        (WidgetTester tester) async {
      await _pumpBanner(
        tester,
        _banner(style: <String, Object?>{'aspect': '1:1'}),
        width: 400,
      );
      expect(tester.getSize(find.byType(AspectRatio)).height, closeTo(400, 0.5));

      await _pumpBanner(
        tester,
        _banner(style: <String, Object?>{'aspect': '4:5'}),
        width: 400,
      );
      expect(tester.getSize(find.byType(AspectRatio)).height, closeTo(500, 0.5));
    });

    testWidgets('with no aspect sent it uses the banner default, 16:9',
        (WidgetTester tester) async {
      // A definite answer matters: without one the height would come from the
      // image's intrinsic size, which differs between the bundled asset and
      // the remote one — so the band would jump when the fetch landed.
      await _pumpBanner(tester, _banner(), width: 400);

      expect(BannerBlock.defaultAspect, AspectToken.sixteenNine);
      expect(
        tester.getSize(find.byType(AspectRatio)).height,
        closeTo(400 * 9 / 16, 0.5),
      );
    });

    testWidgets('copy does not scale with the width',
        (WidgetTester tester) async {
      // The heading is the same size on a phone and a tablet. If this ever
      // starts tracking the width, the `_DesignScale` trap is back.
      final SectionModel section = _banner(
        config: <String, Object?>{
          'media': <String, Object?>{'url': _remote},
          'heading': 'Weekend party deals',
        },
      );

      await _pumpBanner(tester, section, width: 320);
      final double narrow = tester
          .widget<Text>(find.text('Weekend party deals'))
          .style!
          .fontSize!;

      await _pumpBanner(tester, section, width: 900);
      final double wide = tester
          .widget<Text>(find.text('Weekend party deals'))
          .style!
          .fontSize!;

      expect(wide, narrow);
    });
  });

  group('media never leaves a blank slot', () {
    testWidgets('a remote url keeps the bundled asset as its fallback',
        (WidgetTester tester) async {
      await _pumpBanner(tester, _banner());

      // In a widget test the network image never resolves, so what is on
      // screen is exactly what a phone shows on a slow or failed fetch: the
      // bundled art, not a gap.
      //
      // Searched rather than indexed: CachedNetworkImage builds an `Image` of
      // its own around the remote provider, so position in the tree says
      // nothing. What matters is that the bundled asset is in there.
      final Iterable<ImageProvider<Object>> providers = tester
          .widgetList<Image>(find.byType(Image))
          .map((Image image) => image.image);

      expect(
        providers.whereType<AssetImage>().map((AssetImage a) => a.assetName),
        contains(BannerBlock.fallbackAsset),
      );
    });

    testWidgets('a block with no media renders nothing at all',
        (WidgetTester tester) async {
      // Not a grey box and not the bundled art: an editor who has added a
      // banner and not chosen artwork must see no banner, and a block
      // published half-finished must cost nothing on screen.
      await _pumpBanner(
        tester,
        _banner(config: <String, Object?>{'heading': 'No artwork yet'}),
      );

      expect(find.byType(AspectRatio), findsNothing);
      expect(find.byType(Image), findsNothing);
      expect(find.text('No artwork yet'), findsNothing);
    });

    testWidgets('a relative or malformed url counts as no media',
        (WidgetTester tester) async {
      for (final Object? bad in <Object?>[
        '/storage/banner.png',
        'not a url',
        '',
        42,
        <String, Object?>{'url': 'ftp://example.com/x.png'},
      ]) {
        await _pumpBanner(
          tester,
          _banner(config: <String, Object?>{'media': bad}),
        );

        expect(find.byType(AspectRatio), findsNothing, reason: '$bad');
      }
    });
  });

  group('styled per placement', () {
    testWidgets('the same block twice renders differently from one payload',
        (WidgetTester tester) async {
      // The end-to-end property: one published payload, two placements of one
      // type, different grounds and different shapes, no app rebuild.
      final List<SectionModel> sections = <SectionModel>[
        _banner(
          uid: 'sec_a',
          style: <String, Object?>{'background': 'dark_band', 'aspect': '16:9'},
        ),
        _banner(
          uid: 'sec_b',
          style: <String, Object?>{'background': 'peach', 'aspect': '1:1'},
        ),
      ];

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SizedBox(
              width: 400,
              child: Builder(
                builder: (BuildContext context) => SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: SurfaceView.children(
                      context,
                      sections,
                      _renderer(),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      );

      final List<BannerBlock> banners =
          tester.widgetList<BannerBlock>(find.byType(BannerBlock)).toList();
      expect(banners.length, 2);

      // Different shapes, from one type.
      expect(
        tester
            .widgetList<AspectRatio>(find.byType(AspectRatio))
            .map((AspectRatio r) => r.aspectRatio)
            .toList(),
        <double>[16 / 9, 1],
      );

      // Different grounds, from one type.
      expect(
        banners
            .map((BannerBlock b) => b.section.style.backgroundColor)
            .toList(),
        <Color>[
          SectionBackground.darkBand.color,
          SectionBackground.peach.color,
        ],
      );
    });

    testWidgets('corner none means no clip; a corner token clips',
        (WidgetTester tester) async {
      await _pumpBanner(
        tester,
        _banner(style: <String, Object?>{'corner': 'none'}),
      );
      expect(find.byType(ClipRRect), findsNothing);

      await _pumpBanner(
        tester,
        _banner(style: <String, Object?>{'corner': 'lg', 'bleed_right': false}),
      );
      expect(
        tester.widget<ClipRRect>(find.byType(ClipRRect)).borderRadius,
        BorderRadius.circular(CornerToken.lg.value),
      );
    });

    testWidgets('bleed_right drops the right-hand rounding',
        (WidgetTester tester) async {
      // §4.2: artwork runs past the right edge, the app's rail convention.
      await _pumpBanner(
        tester,
        _banner(style: <String, Object?>{'corner': 'md', 'bleed_right': true}),
      );

      final BorderRadius radius = tester
          .widget<ClipRRect>(find.byType(ClipRRect))
          .borderRadius as BorderRadius;

      expect(radius.topLeft, Radius.circular(CornerToken.md.value));
      expect(radius.topRight, Radius.zero);
      expect(radius.bottomRight, Radius.zero);
    });
  });

  group('copy and taps', () {
    testWidgets('heading, subheading and label render when present',
        (WidgetTester tester) async {
      await _pumpBanner(
        tester,
        _banner(config: <String, Object?>{
          'media': <String, Object?>{'url': _remote},
          'heading': 'Diwali sale',
          'subheading': 'Up to 60% off',
          'action_label': 'Shop now',
        }),
      );

      expect(find.text('Diwali sale'), findsOneWidget);
      expect(find.text('Up to 60% off'), findsOneWidget);
      expect(find.text('Shop now'), findsOneWidget);
    });

    testWidgets('a tap reports the action it was given',
        (WidgetTester tester) async {
      Map<String, Object?>? fired;

      await _pumpBanner(
        tester,
        _banner(config: <String, Object?>{
          'media': <String, Object?>{'url': _remote},
          'action': <String, Object?>{
            'kind': 'surface',
            'target': 'shops.offers',
          },
        }),
        onAction: (Map<String, Object?> a) => fired = a,
      );

      await tester.tap(find.byType(InkWell));
      expect(fired?['kind'], 'surface');
      expect(fired?['target'], 'shops.offers');
    });

    testWidgets('an absent or none action is not tappable',
        (WidgetTester tester) async {
      for (final Object? action in <Object?>[
        null,
        <String, Object?>{'kind': 'none'},
        <String, Object?>{},
        'nonsense',
      ]) {
        await _pumpBanner(
          tester,
          _banner(config: <String, Object?>{
            'media': <String, Object?>{'url': _remote},
            // A null value drops the entry, which is the "no action key at
            // all" case this loop also has to cover.
            'action': ?action,
          }),
          onAction: (_) {},
        );

        expect(find.byType(InkWell), findsNothing, reason: '$action');
      }
    });

    testWidgets('alt text labels the banner for a screen reader',
        (WidgetTester tester) async {
      await _pumpBanner(
        tester,
        _banner(config: <String, Object?>{
          'media': <String, Object?>{'url': _remote},
          'heading': 'Diwali sale',
          'alt': 'Lamps and sweets on a red ground',
        }),
      );

      // The alt text wins over the heading, and the artwork is not announced
      // separately as an unlabelled graphic.
      expect(
        find.bySemanticsLabel('Lamps and sweets on a red ground'),
        findsOneWidget,
      );
    });
  });

  group('the catalogue registration', () {
    test('banner is renderable but not a compiled-in default', () {
      expect(_renderer().knows(ShopHomeSections.banner), isTrue);

      // A generic block has no compiled-in instance: its content comes from
      // the panel, so there is nothing to render with no payload.
      expect(
        ShopHomeSections.defaults
            .any((SectionModel s) => s.type == ShopHomeSections.banner),
        isFalse,
      );
      // Eleven: the body is ten generic-block instances plus the one bespoke
      // band that does not fit a block (`home_zomato_vouchers`). Eighteen of
      // the original nineteen bespoke bands are now retired.
      expect(ShopHomeSections.defaults.length, 11);
    });

    test('both bespoke banners are now retired', () {
      // They were still registered when this block was built (G4 keeps a band
      // working until its replacement is placed). Both have since been
      // retired, so `banner` is the only thing that draws a banner.
      final SectionRenderer renderer = _renderer();

      expect(renderer.knows(ShopHomeSections.retiredAdvertisement), isFalse);
      expect(renderer.knows(ShopHomeSections.retiredWeekendPartyBanner), isFalse);
      expect(renderer.knows(ShopHomeSections.banner), isTrue);
    });
  });
}
