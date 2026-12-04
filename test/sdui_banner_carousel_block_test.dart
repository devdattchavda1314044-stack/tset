import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Offer/sdui/offer_sections.dart';
import 'package:main_user_app/Shop/sdui/render/blocks/banner_carousel_block.dart';
import 'package:main_user_app/Shop/sdui/render/section_model.dart';
import 'package:main_user_app/Shop/sdui/render/shop_home_sections.dart';
import 'package:main_user_app/Shop/sdui/render/style_tokens.dart';

/// `banner_carousel`: several banners that move on by themselves
/// (14-app-builder.md §11).

Map<String, Object?> _slide(String heading, {Object? action}) =>
    <String, Object?>{
      'image': <String, Object?>{'url': 'https://cdn.example.com/$heading.png'},
      'heading': heading,
      'action': ?action,
    };

SectionModel _section({
  List<Map<String, Object?>>? items,
  Map<String, Object?> style = const <String, Object?>{},
}) {
  return SectionModel(
    uid: 'sec_carousel',
    type: 'banner_carousel',
    style: SectionStyle.fromJson(style),
    config: const <String, Object?>{},
    items:
        items ??
        <Map<String, Object?>>[_slide('One'), _slide('Two'), _slide('Three')],
  );
}

Future<void> _pump(
  WidgetTester tester,
  SectionModel section, {
  bool reduceMotion = false,
  void Function(Map<String, Object?>)? onAction,
}) async {
  tester.view.physicalSize = const Size(360, 1200);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    MaterialApp(
      home: Builder(
        builder: (BuildContext context) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(disableAnimations: reduceMotion),
          child: Scaffold(
            body: SingleChildScrollView(
              child: BannerCarouselBlock(section: section, onAction: onAction),
            ),
          ),
        ),
      ),
    ),
  );
}

Future<void> _wait(WidgetTester tester) async {
  await tester.pump(BannerCarouselBlock.interval);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('starts on the first slide and moves on by itself', (
    WidgetTester tester,
  ) async {
    await _pump(tester, _section());
    expect(find.text('One'), findsOneWidget);

    await _wait(tester);
    expect(find.text('Two'), findsOneWidget);
    expect(find.text('One'), findsNothing);

    await _wait(tester);
    await _wait(tester);
    expect(find.text('One'), findsOneWidget, reason: 'wraps to the start');
  });

  testWidgets('a swipe moves it, and the clock starts again', (
    WidgetTester tester,
  ) async {
    await _pump(tester, _section());
    await tester.pump(const Duration(seconds: 3));

    await tester.drag(find.byType(PageView), const Offset(-300, 0));
    await tester.pumpAndSettle();
    expect(find.text('Two'), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(find.text('Two'), findsOneWidget);
  });

  testWidgets('a dot goes straight to its slide', (WidgetTester tester) async {
    await _pump(tester, _section());

    await tester.tap(find.bySemanticsLabel('Show slide 3'));
    await tester.pumpAndSettle();

    expect(find.text('Three'), findsOneWidget);
  });

  testWidgets('stays still when the phone asks for less motion', (
    WidgetTester tester,
  ) async {
    await _pump(tester, _section(), reduceMotion: true);

    await _wait(tester);

    expect(find.text('One'), findsOneWidget);
  });

  testWidgets('one slide has no dots and never moves', (
    WidgetTester tester,
  ) async {
    await _pump(
      tester,
      _section(items: <Map<String, Object?>>[_slide('Only')]),
    );

    await _wait(tester);

    expect(find.text('Only'), findsOneWidget);
    expect(find.bySemanticsLabel('Show slide 1'), findsNothing);
  });

  testWidgets('a slide without a picture is skipped; none draws nothing', (
    WidgetTester tester,
  ) async {
    await _pump(
      tester,
      _section(
        items: <Map<String, Object?>>[
          <String, Object?>{'heading': 'No picture'},
        ],
      ),
    );

    expect(find.byType(PageView), findsNothing);
    expect(find.text('No picture'), findsNothing);
  });

  testWidgets('a payload that loses slides does not leave it past the end', (
    WidgetTester tester,
  ) async {
    await _pump(tester, _section());
    await _wait(tester);
    await _wait(tester);

    await _pump(
      tester,
      _section(items: <Map<String, Object?>>[_slide('Only')]),
    );
    await tester.pumpAndSettle();

    expect(find.text('Only'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a tap reports the slide action', (WidgetTester tester) async {
    final List<Map<String, Object?>> taps = <Map<String, Object?>>[];
    const Map<String, Object?> action = <String, Object?>{
      'kind': 'surface',
      'target': 'shops.offers',
    };

    await _pump(
      tester,
      _section(items: <Map<String, Object?>>[_slide('One', action: action)]),
      onAction: taps.add,
    );
    await tester.tap(find.text('One'));

    expect(taps, <Map<String, Object?>>[action]);
  });

  testWidgets('its shape comes from the placement', (
    WidgetTester tester,
  ) async {
    await _pump(tester, _section(style: <String, Object?>{'aspect': '16:9'}));
    expect(
      tester.getSize(find.byType(PageView)).height,
      closeTo(360 * 9 / 16, 0.5),
    );

    await _pump(tester, _section(style: <String, Object?>{'aspect': '4:5'}));
    expect(
      tester.getSize(find.byType(PageView)).height,
      closeTo(360 * 5 / 4, 0.5),
    );
  });

  test('both screens can draw it', () {
    expect(ShopHomeSections.genericBlocks, contains('banner_carousel'));
    expect(OfferSections.genericBlocks, contains('banner_carousel'));
  });
}
