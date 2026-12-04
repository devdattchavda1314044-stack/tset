import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:main_user_app/Shop/header/category_item.dart';
import 'package:main_user_app/Shop/header/category_selection_indicator.dart';
import 'package:main_user_app/Shop/screen.dart';
import 'package:main_user_app/Shop/sdui/home_config_repository.dart';
import 'package:main_user_app/Shop/sdui/render/blocks/voucher_row_block.dart';
import 'package:main_user_app/Shop/sdui/surface_client.dart';
import 'package:main_user_app/Shop/top_buys/top_buys.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// A header tab is its `key`, never its label (14-app-builder.md §12,
/// slice a): renaming a tab in the panel must not change what it shows.

Map<String, dynamic> _home(Map<String, String> tabs) => <String, dynamic>{
  'key': 'shops.home',
  'sections': <dynamic>[
    <String, dynamic>{
      'uid': 'sec_header',
      'type': 'home_header',
      'config': <String, dynamic>{},
      'items': <dynamic>[
        for (final MapEntry<String, String> tab in tabs.entries)
          <String, dynamic>{'key': tab.key, 'label': tab.value},
      ],
    },
  ],
};

void _cache(Map<String, String> tabs) {
  SharedPreferences.setMockInitialValues(<String, Object>{
    HomeConfigRepository.payloadCacheKey: jsonEncode(_home(tabs)),
  });
}

Finder _indicator(String label) => find.descendant(
  of: find.ancestor(of: find.text(label), matching: find.byType(CategoryItem)),
  matching: find.byType(CategorySelectionIndicator),
);

/// The home body is the one with the voucher row; a tab is the one that opens
/// with Top buys.
void _expectHomeBody() {
  expect(find.byType(VoucherRowBlock), findsOneWidget);
  expect(find.byType(TopBuysSection), findsNothing);
}

void _expectTabBody() {
  expect(find.byType(TopBuysSection), findsOneWidget);
  expect(find.byType(VoucherRowBlock), findsNothing);
}

Future<void> _open(WidgetTester tester, {SurfaceClient? client}) async {
  await tester.pumpWidget(MaterialApp(home: ShopScreen(surfaceClient: client)));
  await tester.pumpAndSettle();
}

Future<void> _tap(WidgetTester tester, String label) async {
  await tester.tap(find.text(label).first);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('a renamed home tab still shows the home page', (
    WidgetTester tester,
  ) async {
    _cache(<String, String>{'all': 'Home', 'party': 'Party'});

    await _open(tester);

    _expectHomeBody();
    expect(_indicator('Home'), findsOneWidget);
  });

  testWidgets('renamed tabs switch the body and move the underline', (
    WidgetTester tester,
  ) async {
    _cache(<String, String>{'all': 'Home', 'party': 'Fiesta'});
    await _open(tester);

    await _tap(tester, 'Fiesta');
    _expectTabBody();
    expect(_indicator('Fiesta'), findsOneWidget);
    expect(find.byType(CategorySelectionIndicator), findsOneWidget);

    await _tap(tester, 'Home');
    _expectHomeBody();
    expect(_indicator('Home'), findsOneWidget);
  });

  testWidgets('with no "all" tab, the first tab is the home page', (
    WidgetTester tester,
  ) async {
    _cache(<String, String>{'party': 'Party', 'decor': 'Decor'});
    await _open(tester);

    _expectHomeBody();
    expect(_indicator('Party'), findsOneWidget);

    await _tap(tester, 'Decor');
    _expectTabBody();

    await _tap(tester, 'Party');
    _expectHomeBody();
  });

  testWidgets('Back from a tab returns to a renamed home tab', (
    WidgetTester tester,
  ) async {
    _cache(<String, String>{'all': 'Home', 'party': 'Party'});
    await _open(tester);
    await _tap(tester, 'Party');

    final dynamic app = tester.state(find.byType(WidgetsApp));
    await app.didPopRoute();
    await tester.pumpAndSettle();

    _expectHomeBody();
    expect(_indicator('Home'), findsOneWidget);
  });

  testWidgets('a tab removed while open gives way to the home page', (
    WidgetTester tester,
  ) async {
    _cache(<String, String>{'all': 'All', 'party': 'Party'});
    final Completer<void> answer = Completer<void>();

    await _open(
      tester,
      client: SurfaceClient(
        baseUrl: 'http://panel.test',
        client: MockClient((http.Request request) async {
          if (!request.url.path.endsWith('/shops.home')) {
            return http.Response('', 404);
          }
          await answer.future;
          return http.Response(
            jsonEncode(<String, dynamic>{
              'data': _home(<String, String>{'all': 'All', 'decor': 'Decor'}),
            }),
            200,
          );
        }),
      ),
    );
    await _tap(tester, 'Party');
    _expectTabBody();

    answer.complete();
    await tester.pumpAndSettle();

    expect(find.text('Party'), findsNothing);
    _expectHomeBody();
    expect(_indicator('All'), findsOneWidget);
  });
}
