import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/sdui/media_ref.dart';
import 'package:main_user_app/Shop/sdui/render/blocks/product_rail_block.dart';
import 'package:main_user_app/Shop/sdui/render/blocks/tile_grid_block.dart';
import 'package:main_user_app/Shop/sdui/render/section_model.dart';
import 'package:main_user_app/Shop/sdui/render/shop_home_sections.dart';
import 'package:main_user_app/Shop/sdui/render/style_tokens.dart';

/// A generic block as the tier-3 fallback (12-sdui-generic-catalogue.md §2,
/// H4 reframed; the Option A decision from the spec).
///
/// The compiled-in defaults are a payload in the same shape the server sends,
/// so a generic block must render from a **bundled asset** image, with no
/// network — the only thing that differs online and offline is where the JSON
/// came from. That is what these tests pin: the block parsers accept a bundled
/// asset, still reject the unsafe shapes §5 refuses, and a block actually
/// paints from one.

const String _bundled = 'assets/shop/festive/products/tea_light_candles/card_background.png';

Map<String, Object?> _row(Object? image, {String label = 'Tile'}) =>
    <String, Object?>{'image': image, 'label': label};

void main() {
  group('MediaRef recognises a bundled asset and refuses the rest', () {
    test('a bare asset path resolves to a bundled MediaRef', () {
      final MediaRef ref =
          MediaRef.fromJson(_bundled, fallback: const MediaRef());
      expect(ref.hasRemote, isFalse);
      expect(ref.asset, _bundled);
    });

    test('a map with an asset resolves to a bundled MediaRef', () {
      final MediaRef ref = MediaRef.fromJson(
        <String, Object?>{'asset': _bundled},
        fallback: const MediaRef(),
      );
      expect(ref.hasRemote, isFalse);
      expect(ref.asset, _bundled);
    });

    test('a remote URL keeps the fallback asset behind it', () {
      const String url = 'https://cdn.example.com/x.png';
      final MediaRef ref = MediaRef.fromJson(
        url,
        fallback: const MediaRef(asset: _bundled),
      );
      expect(ref.hasRemote, isTrue);
      expect(ref.url, url);
      expect(ref.asset, _bundled);
    });

    test('a relative path, a file: URI and a javascript: URI are all absent', () {
      for (final String bad in <String>[
        '../secret.png',
        '/etc/passwd',
        'file:///etc/passwd',
        'javascript:alert(1)',
        '',
      ]) {
        final MediaRef ref =
            MediaRef.fromJson(bad, fallback: const MediaRef());
        expect(ref.hasRemote, isFalse, reason: bad);
        expect(ref.asset, isNull, reason: bad);
      }
    });
  });

  group('tile_grid and product_rail accept a bundled-asset item', () {
    test('tile_grid keeps an item whose image is a bundled asset', () {
      final TileGridEntry? entry = TileGridEntry.parse(_row(_bundled));
      expect(entry, isNotNull);
      expect(entry!.image.hasRemote, isFalse);
      expect(entry.image.asset, _bundled);
    });

    test('product_rail keeps an item whose image is a bundled asset', () {
      final ProductRailEntry? entry = ProductRailEntry.parse(_row(_bundled));
      expect(entry, isNotNull);
      expect(entry!.image.hasRemote, isFalse);
      expect(entry.image.asset, _bundled);
    });

    test('a remote-URL item still keeps the block fallback (regression)', () {
      const String url = 'https://cdn.example.com/x.png';
      final TileGridEntry? tile =
          TileGridEntry.parse(_row(<String, Object?>{'url': url}));
      final ProductRailEntry? rail =
          ProductRailEntry.parse(_row(<String, Object?>{'url': url}));
      expect(tile!.image.url, url);
      expect(tile.image.asset, TileGridBlock.fallbackAsset);
      expect(rail!.image.url, url);
      expect(rail.image.asset, ProductRailBlock.fallbackAsset);
    });

    test('an item with an unusable image is dropped, not rendered as a gap', () {
      for (final String bad in <String>['../x.png', 'file:///etc', 'javascript:x']) {
        expect(TileGridEntry.parse(_row(bad)), isNull, reason: bad);
        expect(ProductRailEntry.parse(_row(bad)), isNull, reason: bad);
      }
    });
  });

  testWidgets('a tile_grid renders from a bundled-asset item, no network',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final SectionModel section = SectionModel(
      uid: 'sec_bundled',
      type: ShopHomeSections.tileGrid,
      style: const SectionStyle(columns: 2),
      config: const <String, Object?>{},
      items: <Map<String, Object?>>[
        _row(_bundled, label: 'Bundled one'),
        _row(_bundled, label: 'Bundled two'),
      ],
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: SizedBox(
              width: 400,
              child: TileGridBlock(section: section),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(TileGridBlock), findsOneWidget);
    expect(find.text('Bundled one'), findsOneWidget);
    expect(find.text('Bundled two'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
