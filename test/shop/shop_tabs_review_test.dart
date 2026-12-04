import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:main_user_app/Shop/header/category_selection_indicator.dart';
import 'package:main_user_app/Shop/screen.dart';
import 'package:main_user_app/Shop/sdui/home_config.dart';
import 'package:main_user_app/Shop/sdui/home_config_defaults.dart';
import 'package:main_user_app/Shop/sdui/home_config_repository.dart';
import 'package:main_user_app/Shop/sdui/render/blocks/cta_strip_block.dart';
import 'package:main_user_app/Shop/sdui/surface_client.dart';
import 'package:main_user_app/Shop/sdui/surface_repository.dart';
import 'package:main_user_app/Shop/top_buys/top_buys.dart';
import 'package:main_user_app/Shop/widgets/sticky_search_bar/sticky_search_category_bar.dart';
import 'package:main_user_app/app_shell.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Faults the Phase 4 review reproduced (14-app-builder.md §12.6).

const String _party = 'shops.tab.party';

Map<String, dynamic> _strip(String label) => <String, dynamic>{
  'uid': 'sec_$label',
  'type': 'cta_strip',
  'config': <String, dynamic>{
    'label': label,
    'action': <String, dynamic>{'kind': 'category', 'uid': 'c'},
  },
};

/// A home payload with these tab keys; [body] composes the page when given.
Map<String, dynamic> _home(
  List<String> keys, {
  List<Map<String, dynamic>>? body,
}) => <String, dynamic>{
  'key': 'shops.home',
  if (body != null) 'composed': true,
  'sections': <dynamic>[
    <String, dynamic>{
      'uid': 'sec_header',
      'type': 'home_header',
      'config': <String, dynamic>{},
      'items': <dynamic>[
        for (final String key in keys)
          <String, dynamic>{
            'key': key,
            'label': key == 'all' ? 'All' : 'T $key',
          },
      ],
    },
    ...?body,
  ],
};

void _cache(
  Map<String, dynamic> home, [
  Map<String, Map<String, dynamic>> pages =
      const <String, Map<String, dynamic>>{},
]) {
  SharedPreferences.setMockInitialValues(<String, Object>{
    HomeConfigRepository.payloadCacheKey: jsonEncode(home),
    for (final MapEntry<String, Map<String, dynamic>> page in pages.entries)
      SurfaceRepository.payloadKeyFor(page.key): jsonEncode(page.value),
  });
}

void _size(WidgetTester tester, double width, double height) {
  tester.view.devicePixelRatio = 1.0;
  tester.view.physicalSize = Size(width, height);
  addTearDown(tester.view.reset);
}

/// Answers every request with [status], recording what was asked for.
SurfaceClient _answering(int status, [List<Uri>? asked]) => SurfaceClient(
  baseUrl: 'http://panel.test',
  client: MockClient((http.Request request) async {
    asked?.add(request.url);
    return http.Response('', status);
  }),
);

Future<void> _open(WidgetTester tester, {SurfaceClient? client}) async {
  await tester.pumpWidget(MaterialApp(home: ShopScreen(surfaceClient: client)));
  await tester.pumpAndSettle();
}

ScrollPosition _page(WidgetTester tester) =>
    tester.state<ScrollableState>(find.byType(Scrollable).first).position;

Finder _pinned(String label) => find
    .descendant(
      of: find.byType(StickySearchCategoryBar),
      matching: find.text(label),
    )
    .first;

void main() {
  testWidgets('inside the app shell, Back on a tab returns to home', (
    WidgetTester tester,
  ) async {
    _size(tester, 400, 800);
    _cache(_home(<String>['all', 'party']));
    await tester.pumpWidget(const MaterialApp(home: AppShell()));
    await tester.pumpAndSettle();
    await tester.tap(find.text('T party').first);
    await tester.pumpAndSettle();
    expect(find.byType(TopBuysSection), findsOneWidget);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    expect(find.byType(TopBuysSection), findsNothing);
    expect(find.byType(CategorySelectionIndicator), findsOneWidget);
  });

  testWidgets('dragging the pinned tab row sideways keeps the bar', (
    WidgetTester tester,
  ) async {
    _size(tester, 400, 800);
    _cache(_home(<String>['all', for (int i = 1; i < 12; i++) 'k$i']));
    await _open(tester);
    _page(tester).jumpTo(600);
    await tester.pump();
    expect(find.byType(StickySearchCategoryBar), findsOneWidget);

    await tester.drag(_pinned('T k2'), const Offset(-40, 0));
    await tester.pumpAndSettle();

    expect(find.byType(StickySearchCategoryBar), findsOneWidget);
    expect(_page(tester).pixels, 600);
  });

  testWidgets('a home too short to scroll never keeps the pinned bar', (
    WidgetTester tester,
  ) async {
    _size(tester, 400, 800);
    _cache(
      _home(
        <String>['all', 'party'],
        body: <Map<String, dynamic>>[_strip('Only')],
      ),
    );
    await _open(tester);
    await tester.tap(find.text('T party').first);
    await tester.pumpAndSettle();
    _page(tester).jumpTo(110);
    await tester.pump();
    expect(find.byType(StickySearchCategoryBar), findsOneWidget);

    await tester.tap(_pinned('All'));
    await tester.pumpAndSettle();

    expect(find.byType(CtaStripBlock), findsOneWidget);
    expect(_page(tester).pixels, 0);
    expect(find.byType(StickySearchCategoryBar), findsNothing);
  });

  testWidgets('turning the phone re-decides whether the bar is pinned', (
    WidgetTester tester,
  ) async {
    _size(tester, 400, 800);
    _cache(_home(<String>['all', 'party']));
    await _open(tester);
    _page(tester).jumpTo(120);
    await tester.pump();
    expect(find.byType(StickySearchCategoryBar), findsOneWidget);

    // Twice as wide: the bar now takes over at 198, beyond where the page is.
    tester.view.physicalSize = const Size(800, 400);
    await tester.pumpAndSettle();

    expect(_page(tester).pixels, 120);
    expect(find.byType(StickySearchCategoryBar), findsNothing);
  });

  group('a saved tab page', () {
    Future<void> openParty(WidgetTester tester, int status) async {
      _size(tester, 400, 800);
      _cache(_home(<String>['all', 'party']), <String, Map<String, dynamic>>{
        _party: <String, dynamic>{
          'key': _party,
          'composed': true,
          'sections': <dynamic>[_strip('Saved party')],
        },
      });
      await _open(tester, client: _answering(status));
      await tester.tap(find.text('T party').first);
      await tester.pumpAndSettle();
    }

    testWidgets('is dropped when the panel says there is none', (
      WidgetTester tester,
    ) async {
      await openParty(tester, 404);

      expect(find.text('Saved party'), findsNothing);
      expect(find.byType(TopBuysSection), findsOneWidget);
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      expect(prefs.getString(SurfaceRepository.payloadKeyFor(_party)), isNull);
    });

    testWidgets('is kept when the panel only fails', (
      WidgetTester tester,
    ) async {
      await openParty(tester, 500);

      expect(find.text('Saved party'), findsOneWidget);
    });
  });

  testWidgets('the saved home page outlives a "none published" answer', (
    WidgetTester tester,
  ) async {
    _size(tester, 400, 800);
    _cache(
      _home(<String>['all'], body: <Map<String, dynamic>>[_strip('Kept')]),
    );

    await _open(tester, client: _answering(404));

    expect(find.text('Kept'), findsOneWidget);
  });

  testWidgets('a tab key that is not an address part is never requested', (
    WidgetTester tester,
  ) async {
    _size(tester, 400, 800);
    _cache(_home(<String>['all', '../../admin?x=1']));
    final List<Uri> asked = <Uri>[];
    await _open(tester, client: _answering(404, asked));

    await tester.tap(find.text('T ../../admin?x=1').first);
    await tester.pumpAndSettle();

    expect(find.byType(TopBuysSection), findsOneWidget);
    expect(asked.map((Uri uri) => uri.path), <String>[
      '/api/v1/surfaces/shops.home',
    ]);
  });

  test('colours without positions are spread evenly', () {
    final HeaderConfig header = HeaderConfig.fromJson(
      <String, dynamic>{
        'background': <String, Object?>{
          'kind': 'gradient',
          'stops': <Object?>[
            <String, Object?>{'color': '#110000'},
            <String, Object?>{'color': '#220000', 'at': 0.2},
            <String, Object?>{'color': '#330000'},
          ],
        },
      },
      items: const <Object?>[],
      fallback: HomeConfigDefaults.config.header,
    );

    expect((header.background.gradient! as LinearGradient).stops, isNull);
  });
}
