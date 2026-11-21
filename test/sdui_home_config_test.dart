import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/header/header_section.dart';
import 'package:main_user_app/Shop/sdui/home_config.dart';
import 'package:main_user_app/Shop/sdui/home_config_defaults.dart';

/// Step 3 of UDUR Backend Docs/11-home-sdui-build.md.
///
/// The contract pinned here is decision H4: **the server can only change what
/// it explicitly sets.** Everything else — a missing field, a malformed one,
/// an unknown section, no payload at all — must leave the app rendering
/// exactly what it shipped with.
void main() {
  group('HomeConfig defaults (H4)', () {
    test('match the constants the widgets shipped with', () {
      const HeaderConfig header = HomeConfigDefaults.header;

      expect(header.brand, 'Blinkit in');
      expect(header.deliveryTime, '8 minutes');
      expect(header.address, 'HOME - B/h nature park, 130 manas ⌄');
      expect(header.searchPlaceholder, 'Search "healthy snacks"');
      expect(header.background.media?.asset, 'assets/header/header_bg.png');
      expect(header.profileIcon.asset, 'assets/header/profile_icon.png');

      // The six Figma categories, in order.
      expect(
        header.categories.map((HeaderCategory c) => c.key).toList(),
        <String>['all', 'party', 'electronics', 'beauty', 'gifting', 'decor'],
      );
      expect(
        header.categories.first.icon.asset,
        'assets/header/category_all.png',
      );
    });
  });

  group('HomeConfig.fromPayload', () {
    test('applies a published payload', () {
      final HomeConfig config = HomeConfig.fromPayload(
        <String, dynamic>{
          'key': 'shops.home',
          'version': 7,
          'sections': <dynamic>[
            <String, dynamic>{
              'uid': 'sec_1',
              'type': 'home_header',
              'config': <String, dynamic>{
                'brand': 'UDUR in',
                'delivery_time': '12 minutes',
                'address': 'WORK - Nehru Nagar',
                'search_placeholder': 'Search "cold drinks"',
              },
              'items': <dynamic>[
                <String, dynamic>{'key': 'all', 'label': 'Everything'},
                <String, dynamic>{'key': 'sweets', 'label': 'Sweets'},
              ],
            },
          ],
        },
        fallback: HomeConfigDefaults.config,
      );

      expect(config.header.brand, 'UDUR in');
      expect(config.header.deliveryTime, '12 minutes');
      expect(config.header.address, 'WORK - Nehru Nagar');
      expect(config.header.searchPlaceholder, 'Search "cold drinks"');
      expect(config.header.categories.length, 2);
      expect(config.header.categories.first.label, 'Everything');

      // An existing key with no icon in the payload keeps its bundled art
      // rather than rendering an empty square.
      expect(
        config.header.categories.first.icon.asset,
        'assets/header/category_all.png',
      );
    });

    test('falls back field by field on a malformed payload', () {
      final HomeConfig config = HomeConfig.fromPayload(
        <String, dynamic>{
          'sections': <dynamic>[
            <String, dynamic>{
              'type': 'home_header',
              'config': <String, dynamic>{
                'brand': 'Trimmed', // good
                'delivery_time': 42, // wrong type
                'address': '   ', // blank
                'profile_icon': 'not-a-url', // not absolute
              },
              'items': <dynamic>[
                <String, dynamic>{'label': ''}, // unusable
                'nonsense', // not even a map
              ],
            },
          ],
        },
        fallback: HomeConfigDefaults.config,
      );

      expect(config.header.brand, 'Trimmed');
      expect(config.header.deliveryTime, '8 minutes');
      expect(config.header.address, 'HOME - B/h nature park, 130 manas ⌄');
      expect(config.header.profileIcon.url, isNull);
      expect(config.header.profileIcon.asset, 'assets/header/profile_icon.png');

      // No usable row survived, so the bundled set is kept rather than
      // shipping a header with no navigation at all.
      expect(config.header.categories.length, 6);
    });

    test('ignores a section type the app does not know (rule 1)', () {
      final HomeConfig config = HomeConfig.fromPayload(
        <String, dynamic>{
          'sections': <dynamic>[
            <String, dynamic>{
              'type': 'some_future_rail',
              'config': <String, dynamic>{},
            },
          ],
        },
        fallback: HomeConfigDefaults.config,
      );

      expect(config.header.brand, HomeConfigDefaults.header.brand);
    });

    test('survives a payload with no sections at all', () {
      final HomeConfig config = HomeConfig.fromPayload(
        <String, dynamic>{'key': 'shops.home'},
        fallback: HomeConfigDefaults.config,
      );

      expect(config.header.brand, HomeConfigDefaults.header.brand);
      expect(config.header.categories.length, 6);
    });

    test('reads a gradient background', () {
      final HomeConfig config = HomeConfig.fromPayload(
        <String, dynamic>{
          'sections': <dynamic>[
            <String, dynamic>{
              'type': 'home_header',
              'config': <String, dynamic>{
                'background': <String, dynamic>{
                  'kind': 'gradient',
                  'stops': <dynamic>[
                    <String, dynamic>{'color': '#FFFFFF', 'at': 0},
                    <String, dynamic>{'color': '#FEF4DB', 'at': 1},
                  ],
                },
              },
              'items': <dynamic>[],
            },
          ],
        },
        fallback: HomeConfigDefaults.config,
      );

      expect(config.header.background.isGradient, isTrue);
    });

    test('a one-stop gradient is not a gradient, and falls back', () {
      final HomeConfig config = HomeConfig.fromPayload(
        <String, dynamic>{
          'sections': <dynamic>[
            <String, dynamic>{
              'type': 'home_header',
              'config': <String, dynamic>{
                'background': <String, dynamic>{
                  'kind': 'gradient',
                  'stops': <dynamic>[
                    <String, dynamic>{'color': '#FFFFFF', 'at': 0},
                  ],
                },
              },
              'items': <dynamic>[],
            },
          ],
        },
        fallback: HomeConfigDefaults.config,
      );

      expect(config.header.background.isGradient, isFalse);
      expect(
        config.header.background.media?.asset,
        'assets/header/header_bg.png',
      );
    });
  });

  group('HeaderSection rendering', () {
    testWidgets('with no config, renders the shipped text', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: SizedBox(width: 400, child: HeaderSection())),
        ),
      );

      expect(find.text('Blinkit in'), findsOneWidget);
      expect(find.text('8 minutes'), findsOneWidget);
    });

    testWidgets('renders server-driven text', (tester) async {
      final HomeConfig config = HomeConfig.fromPayload(
        <String, dynamic>{
          'sections': <dynamic>[
            <String, dynamic>{
              'type': 'home_header',
              'config': <String, dynamic>{
                'brand': 'UDUR in',
                'delivery_time': '12 minutes',
              },
              'items': <dynamic>[],
            },
          ],
        },
        fallback: HomeConfigDefaults.config,
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SizedBox(
              width: 400,
              child: HeaderSection(config: config.header),
            ),
          ),
        ),
      );

      expect(find.text('UDUR in'), findsOneWidget);
      expect(find.text('12 minutes'), findsOneWidget);
      expect(find.text('Blinkit in'), findsNothing);
    });
  });
}
