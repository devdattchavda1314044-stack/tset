import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/header/header_bg.dart';
import 'package:main_user_app/Shop/header/header_section.dart';
import 'package:main_user_app/Shop/screen.dart';
import 'package:main_user_app/Shop/sdui/home_config.dart';
import 'package:main_user_app/Shop/sdui/home_config_defaults.dart';
import 'package:main_user_app/Shop/sdui/home_config_repository.dart';
import 'package:main_user_app/Shop/widgets/sticky_search_bar/sticky_search_category_bar.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// A header gradient has a direction, and a tab may give the header a colour
/// of its own (14-app-builder.md §12, slice d).

Map<String, Object?> _fill(String from, String to, [String? direction]) =>
    <String, Object?>{
      'kind': 'gradient',
      'stops': <Object?>[
        <String, Object?>{'color': from, 'at': 0},
        <String, Object?>{'color': to, 'at': 1},
      ],
      'direction': ?direction,
    };

HeaderConfig _header({Object? partyFill, Object? shared}) =>
    HeaderConfig.fromJson(
      <String, dynamic>{'background': ?shared},
      items: <Object?>[
        <String, Object?>{'key': 'all', 'label': 'All'},
        <String, Object?>{
          'key': 'party',
          'label': 'Party',
          'background': ?partyFill,
        },
      ],
      fallback: HomeConfigDefaults.header,
    );

LinearGradient _gradientOf(HeaderConfig header) =>
    header.background.gradient! as LinearGradient;

void main() {
  group('direction', () {
    test('runs top to bottom when none is given or it is unknown', () {
      for (final String? direction in <String?>[null, 'sideways']) {
        final LinearGradient gradient = _gradientOf(
          _header(shared: _fill('#112233', '#445566', direction)),
        );

        expect(gradient.begin, Alignment.topCenter, reason: '$direction');
        expect(gradient.end, Alignment.bottomCenter, reason: '$direction');
      }
    });

    test('follows each of the eight tokens', () {
      const Map<String, (Alignment, Alignment)> expected =
          <String, (Alignment, Alignment)>{
            'down': (Alignment.topCenter, Alignment.bottomCenter),
            'up': (Alignment.bottomCenter, Alignment.topCenter),
            'right': (Alignment.centerLeft, Alignment.centerRight),
            'left': (Alignment.centerRight, Alignment.centerLeft),
            'down_right': (Alignment.topLeft, Alignment.bottomRight),
            'down_left': (Alignment.topRight, Alignment.bottomLeft),
            'up_right': (Alignment.bottomLeft, Alignment.topRight),
            'up_left': (Alignment.bottomRight, Alignment.topLeft),
          };

      for (final MapEntry<String, (Alignment, Alignment)> entry
          in expected.entries) {
        final LinearGradient gradient = _gradientOf(
          _header(shared: _fill('#112233', '#445566', entry.key)),
        );

        expect((gradient.begin, gradient.end), entry.value, reason: entry.key);
      }
    });
  });

  group('a tab colour', () {
    test('replaces the header background on that tab only', () {
      final HeaderConfig header = _header(
        partyFill: _fill('#AA0000', '#550000', 'right'),
      );

      final LinearGradient party = _gradientOf(header.forTab('party'));
      expect(party.colors, const <Color>[Color(0xFFAA0000), Color(0xFF550000)]);
      expect(party.begin, Alignment.centerLeft);
      expect(header.forTab('all'), same(header));
      expect(header.forTab('gone'), same(header));
    });

    test('changes nothing else about the header', () {
      final HeaderConfig header = _header(
        partyFill: _fill('#AA0000', '#AA0000'),
      );
      final HeaderConfig party = header.forTab('party');

      expect(party.brand, header.brand);
      expect(party.address, header.address);
      expect(party.categories, same(header.categories));
    });

    test('is ignored when it is not a usable gradient', () {
      for (final Object bad in <Object>[
        'red',
        <String, Object?>{'kind': 'image', 'url': 'https://cdn.example.com/a'},
        <String, Object?>{'kind': 'gradient', 'stops': <Object?>[]},
        _fill('nope', '#112233'),
      ]) {
        final HeaderConfig header = _header(partyFill: bad);

        expect(header.forTab('party'), same(header), reason: '$bad');
      }
    });

    testWidgets('colours the header and the pinned bar alike, then leaves', (
      WidgetTester tester,
    ) async {
      SharedPreferences.setMockInitialValues(<String, Object>{
        HomeConfigRepository.payloadCacheKey: jsonEncode(<String, Object?>{
          'key': 'shops.home',
          'sections': <Object?>[
            <String, Object?>{
              'uid': 'sec_header',
              'type': 'home_header',
              'config': <String, Object?>{},
              'items': <Object?>[
                <String, Object?>{'key': 'all', 'label': 'All'},
                <String, Object?>{
                  'key': 'party',
                  'label': 'Party',
                  'background': _fill('#AA0000', '#550000'),
                },
              ],
            },
          ],
        }),
      });
      tester.view.devicePixelRatio = 1.0;
      tester.view.physicalSize = const Size(400, 800);
      addTearDown(tester.view.reset);
      await tester.pumpWidget(const MaterialApp(home: ShopScreen()));
      await tester.pumpAndSettle();

      final ScrollPosition position = tester
          .state<ScrollableState>(find.byType(Scrollable).first)
          .position;
      position.jumpTo(300);
      await tester.pump();

      // One background in the scrolling header, one in the pinned bar.
      List<bool> gradients() => tester
          .widgetList<HeaderBackground>(
            find.byType(HeaderBackground, skipOffstage: false),
          )
          .map((HeaderBackground w) => w.background!.isGradient)
          .toList();
      expect(gradients(), <bool>[false, false]);

      Finder pinned(String label) => find
          .descendant(
            of: find.byType(StickySearchCategoryBar),
            matching: find.text(label),
          )
          .first;

      await tester.tap(pinned('Party'));
      await tester.pumpAndSettle();
      expect(gradients(), <bool>[true, true]);
      expect(
        tester.widget<HeaderSection>(find.byType(HeaderSection)).config,
        same(
          tester
              .widget<StickySearchCategoryBar>(
                find.byType(StickySearchCategoryBar),
              )
              .config,
        ),
      );

      await tester.tap(pinned('All'));
      await tester.pumpAndSettle();
      expect(gradients(), <bool>[false, false]);
    });
  });
}
