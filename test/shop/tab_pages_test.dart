import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:main_user_app/Shop/curated_gift_boxes/curated_gift_boxes_section.dart';
import 'package:main_user_app/Shop/screen.dart';
import 'package:main_user_app/Shop/sdui/home_config_repository.dart';
import 'package:main_user_app/Shop/sdui/render/blocks/cta_strip_block.dart';
import 'package:main_user_app/Shop/sdui/surface_client.dart';
import 'package:main_user_app/Shop/sdui/surface_repository.dart';
import 'package:main_user_app/Shop/top_buys/top_buys.dart';
import 'package:main_user_app/Shop/upcoming_events/upcoming_events_section.dart';
import 'package:main_user_app/Shop/widgets/sticky_search_bar/sticky_search_category_bar.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// A header tab shows its own page from the panel once one is published, and
/// the app's built-in tab content otherwise (14-app-builder.md §12, slice c).

const String _party = 'shops.tab.party';
const String _decor = 'shops.tab.decor';

Map<String, dynamic> _home([String partyLabel = 'Party']) => <String, dynamic>{
  'key': 'shops.home',
  'sections': <dynamic>[
    <String, dynamic>{
      'uid': 'sec_header',
      'type': 'home_header',
      'config': <String, dynamic>{},
      'items': <dynamic>[
        <String, dynamic>{'key': 'all', 'label': 'All'},
        <String, dynamic>{'key': 'party', 'label': partyLabel},
        <String, dynamic>{'key': 'decor', 'label': 'Decor'},
      ],
    },
  ],
};

/// A tab page holding one strip that reads [label].
Map<String, dynamic> _page(String key, String label, {bool composed = true}) =>
    <String, dynamic>{
      'key': key,
      if (composed) 'composed': true,
      'sections': <dynamic>[
        <String, dynamic>{
          'uid': 'sec_$label',
          'type': 'cta_strip',
          'config': <String, dynamic>{
            'label': label,
            'action': <String, dynamic>{'kind': 'category', 'uid': 'c'},
          },
        },
      ],
    };

/// A panel that serves [pages] by surface key and 404s everything else. A key
/// in [held] answers only once its completer does. With [offline] set, nothing
/// answers at all.
class _Panel {
  _Panel([
    this.pages = const <String, Map<String, dynamic>>{},
    this.held = const <String, Completer<void>>{},
  ]);

  Map<String, Map<String, dynamic>> pages;
  bool offline = false;
  final Map<String, Completer<void>> held;
  final List<String> asked = <String>[];

  late final SurfaceClient client = SurfaceClient(
    baseUrl: 'http://panel.test',
    client: MockClient((http.Request request) async {
      final String key = request.url.pathSegments.last;
      asked.add(key);
      await held[key]?.future;
      if (offline) throw http.ClientException('offline', request.url);

      final Map<String, dynamic>? page = pages[key];
      if (page == null) return http.Response('', 404);

      return http.Response(jsonEncode(<String, dynamic>{'data': page}), 200);
    }),
  );
}

void _cache([
  Map<String, Map<String, dynamic>> pages =
      const <String, Map<String, dynamic>>{},
  String partyLabel = 'Party',
]) {
  SharedPreferences.setMockInitialValues(<String, Object>{
    HomeConfigRepository.payloadCacheKey: jsonEncode(_home(partyLabel)),
    for (final MapEntry<String, Map<String, dynamic>> page in pages.entries)
      SurfaceRepository.payloadKeyFor(page.key): jsonEncode(page.value),
  });
}

Future<void> _open(WidgetTester tester, _Panel panel) async {
  tester.view.devicePixelRatio = 1.0;
  tester.view.physicalSize = const Size(400, 800);
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    MaterialApp(home: ShopScreen(surfaceClient: panel.client)),
  );
  await tester.pumpAndSettle();
}

Future<void> _tap(WidgetTester tester, String label) async {
  await tester.tap(find.text(label).first);
  await tester.pumpAndSettle();
}

void _expectBuiltIn() {
  expect(find.byType(TopBuysSection), findsOneWidget);
  expect(find.byType(UpcomingEventsSection), findsOneWidget);
  expect(find.byType(CuratedGiftBoxesSection), findsOneWidget);
}

void _expectPage(String label) {
  expect(find.text(label), findsOneWidget);
  expect(find.byType(TopBuysSection), findsNothing);
  expect(find.byType(UpcomingEventsSection), findsNothing);
  expect(find.byType(CuratedGiftBoxesSection), findsNothing);
}

void main() {
  testWidgets('a tab with nothing published shows the built-in content', (
    WidgetTester tester,
  ) async {
    _cache();
    final _Panel panel = _Panel();
    await _open(tester, panel);

    await _tap(tester, 'Party');

    expect(panel.asked, contains(_party));
    _expectBuiltIn();
  });

  testWidgets('a page that does not compose keeps the built-in content', (
    WidgetTester tester,
  ) async {
    _cache();
    await _open(
      tester,
      _Panel(<String, Map<String, dynamic>>{
        _party: _page(_party, 'Not yet', composed: false),
      }),
    );

    await _tap(tester, 'Party');

    expect(find.text('Not yet'), findsNothing);
    _expectBuiltIn();
  });

  testWidgets('a published page replaces the built-in content', (
    WidgetTester tester,
  ) async {
    _cache();
    await _open(
      tester,
      _Panel(<String, Map<String, dynamic>>{
        _party: _page(_party, 'Browse party'),
      }),
    );

    await _tap(tester, 'Party');
    _expectPage('Browse party');

    await _tap(tester, 'All');
    expect(find.text('Browse party'), findsNothing);
  });

  testWidgets('a page is asked for only when its tab is opened', (
    WidgetTester tester,
  ) async {
    _cache();
    final _Panel panel = _Panel();
    await _open(tester, panel);

    expect(panel.asked, <String>['shops.home']);

    await _tap(tester, 'Decor');
    expect(panel.asked, <String>['shops.home', _decor]);
  });

  testWidgets('a late answer never appears on another tab', (
    WidgetTester tester,
  ) async {
    _cache();
    final Completer<void> slow = Completer<void>();
    await _open(
      tester,
      _Panel(
        <String, Map<String, dynamic>>{_party: _page(_party, 'Browse party')},
        <String, Completer<void>>{_party: slow},
      ),
    );

    await _tap(tester, 'Party');
    _expectBuiltIn();
    await _tap(tester, 'Decor');

    slow.complete();
    await tester.pumpAndSettle();

    expect(find.text('Browse party'), findsNothing);
    _expectBuiltIn();

    await _tap(tester, 'Party');
    _expectPage('Browse party');
  });

  testWidgets('a renamed tab keeps its page', (WidgetTester tester) async {
    _cache(const <String, Map<String, dynamic>>{}, 'Fiesta');
    await _open(
      tester,
      _Panel(<String, Map<String, dynamic>>{
        _party: _page(_party, 'Browse party'),
      }),
    );

    await _tap(tester, 'Fiesta');

    _expectPage('Browse party');
  });

  testWidgets('the saved page shows when the panel cannot be reached', (
    WidgetTester tester,
  ) async {
    _cache(<String, Map<String, dynamic>>{
      _party: _page(_party, 'Saved party'),
    });
    await _open(tester, _Panel()..offline = true);

    await _tap(tester, 'Party');

    _expectPage('Saved party');
  });

  testWidgets('a page emptied in the panel gives the tab back', (
    WidgetTester tester,
  ) async {
    _cache(<String, Map<String, dynamic>>{
      _party: _page(_party, 'Saved party'),
    });
    await _open(
      tester,
      _Panel(<String, Map<String, dynamic>>{
        _party: _page(_party, 'Saved party', composed: false),
      }),
    );

    await _tap(tester, 'Party');

    expect(find.text('Saved party'), findsNothing);
    _expectBuiltIn();
  });

  testWidgets('opening a tab again picks up a newer page', (
    WidgetTester tester,
  ) async {
    _cache();
    final _Panel panel = _Panel(<String, Map<String, dynamic>>{
      _party: _page(_party, 'First'),
    });
    await _open(tester, panel);
    await _tap(tester, 'Party');
    await _tap(tester, 'All');

    panel.pages = <String, Map<String, dynamic>>{
      _party: _page(_party, 'Second'),
    };
    await _tap(tester, 'Party');

    _expectPage('Second');
  });

  testWidgets('a short page still starts right below the pinned bar', (
    WidgetTester tester,
  ) async {
    _cache();
    await _open(
      tester,
      _Panel(<String, Map<String, dynamic>>{
        _party: _page(_party, 'Short page'),
      }),
    );
    // Open once so the page is held, then switch to it while scrolled.
    await _tap(tester, 'Party');
    await _tap(tester, 'All');
    final ScrollPosition position = tester
        .state<ScrollableState>(find.byType(Scrollable).first)
        .position;
    position.jumpTo(600);
    await tester.pump();

    await tester.tap(
      find
          .descendant(
            of: find.byType(StickySearchCategoryBar),
            matching: find.text('Party'),
          )
          .first,
    );
    await tester.pumpAndSettle();

    final double barBottom = tester
        .getBottomLeft(find.byType(StickySearchCategoryBar))
        .dy;
    expect(position.pixels, 102);
    expect(tester.getTopLeft(find.byType(CtaStripBlock)).dy, barBottom);
  });
}
