import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/sdui/render/blocks/banner_carousel_block.dart';
import 'package:main_user_app/Shop/sdui/render/blocks/product_feed_block.dart';
import 'package:main_user_app/Shop/sdui/render/blocks/product_list_block.dart';
import 'package:main_user_app/Shop/sdui/render/blocks/tile_grid_block.dart';
import 'package:main_user_app/Shop/sdui/render/section_model.dart';
import 'package:main_user_app/Shop/sdui/render/style_tokens.dart';

/// The new blocks under the conditions a phone really brings: a finger on the
/// screen, narrow widths, large text, motion settings and dark grounds
/// (14-app-builder.md §11).

const String _img = 'https://cdn.example.com/';

Map<String, Object?> _long(String label) => <String, Object?>{
  'image': <String, Object?>{'url': '$_img$label.png'},
  'label': 'A fairly long product name that needs two lines $label',
  'unit': '500 g family pack',
  'price': '₹149 onwards',
  'mrp': '₹199 onwards',
  'discount': 'Buy 2 get 1 free today',
};

Map<String, Object?> _slide(String heading) => <String, Object?>{
  'image': <String, Object?>{'url': '$_img$heading.png'},
  'heading': heading,
  'subheading': 'A longer line under the heading that wraps onto two lines',
  'action_label': 'Shop now',
  'action': <String, Object?>{'kind': 'surface', 'target': 'shops.offers'},
};

SectionModel _model(
  String type,
  List<Map<String, Object?>> items, [
  Map<String, Object?> style = const <String, Object?>{},
]) {
  return SectionModel(
    uid: 'sec_$type',
    type: type,
    style: SectionStyle.fromJson(style),
    items: items,
  );
}

Future<void> _pump(
  WidgetTester tester,
  Widget child, {
  double width = 360,
  double textScale = 1,
  bool screenReader = false,
}) async {
  tester.view.physicalSize = Size(width, 700);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    MaterialApp(
      home: Builder(
        builder: (BuildContext context) => MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: TextScaler.linear(textScale),
            accessibleNavigation: screenReader,
          ),
          child: Scaffold(body: SingleChildScrollView(child: child)),
        ),
      ),
    ),
  );
}

BannerCarouselBlock _carousel([
  Map<String, Object?> style = const <String, Object?>{},
]) {
  return BannerCarouselBlock(
    section: _model('banner_carousel', <Map<String, Object?>>[
      _slide('One'),
      _slide('Two'),
    ], style),
    onAction: (_) {},
  );
}

double _page(WidgetTester tester) =>
    tester.widget<PageView>(find.byType(PageView)).controller!.page!;

void main() {
  group('the slider and the finger', () {
    testWidgets('does not move while it is being held', (
      WidgetTester tester,
    ) async {
      await _pump(tester, _carousel());

      final TestGesture finger = await tester.startGesture(
        tester.getCenter(find.byType(PageView)),
      );
      await finger.moveBy(const Offset(-60, 0));
      await tester.pump(BannerCarouselBlock.interval * 2);
      await tester.pump(const Duration(seconds: 1));

      expect(_page(tester), lessThan(0.5));

      await finger.up();
      await tester.pumpAndSettle();
    });

    testWidgets('moves again once let go', (WidgetTester tester) async {
      await _pump(tester, _carousel());

      final TestGesture finger = await tester.startGesture(
        tester.getCenter(find.byType(PageView)),
      );
      await finger.up();
      await tester.pump(BannerCarouselBlock.interval);
      await tester.pumpAndSettle();

      expect(find.text('Two'), findsOneWidget);
    });
  });

  group('when it should stay still', () {
    testWidgets('a screen reader is in use', (WidgetTester tester) async {
      await _pump(tester, _carousel(), screenReader: true);

      await tester.pump(BannerCarouselBlock.interval);
      await tester.pumpAndSettle();

      expect(find.text('One'), findsOneWidget);
    });

    testWidgets('it is scrolled off the screen', (WidgetTester tester) async {
      await _pump(
        tester,
        Column(children: <Widget>[_carousel(), const SizedBox(height: 2000)]),
      );
      await tester.drag(
        find.byType(SingleChildScrollView),
        const Offset(0, -900),
      );
      await tester.pumpAndSettle();

      await tester.pump(BannerCarouselBlock.interval);

      expect(tester.binding.hasScheduledFrame, isFalse);
    });

    testWidgets('the app is in the background', (WidgetTester tester) async {
      await _pump(tester, _carousel());
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      addTearDown(
        () => tester.binding.handleAppLifecycleStateChanged(
          AppLifecycleState.resumed,
        ),
      );

      await tester.pump(BannerCarouselBlock.interval);

      expect(_page(tester), 0);
    });
  });

  group('narrow screens and large text', () {
    for (final (double width, double scale) in <(double, double)>[
      (320, 1),
      (249, 1),
      (249, 2),
      (320, 2),
    ]) {
      testWidgets('product blocks fit at $width wide, text $scale', (
        WidgetTester tester,
      ) async {
        for (final Map<String, Object?> style in <Map<String, Object?>>[
          <String, Object?>{},
          <String, Object?>{'background': 'primary_soft'},
        ]) {
          await _pump(
            tester,
            ProductListBlock(
              section: _model('product_list', <Map<String, Object?>>[
                _long('a'),
              ], style),
            ),
            width: width,
            textScale: scale,
          );
          expect(tester.takeException(), isNull, reason: 'rows $style');
        }

        await _pump(
          tester,
          ProductFeedBlock(
            section: _model('product_feed', <Map<String, Object?>>[_long('b')]),
          ),
          width: width,
          textScale: scale,
        );
        expect(tester.takeException(), isNull, reason: 'large cards');
      });

      testWidgets('slide copy stays inside the picture at $width, $scale', (
        WidgetTester tester,
      ) async {
        await _pump(tester, _carousel(), width: width, textScale: scale);

        expect(
          tester.getRect(find.text('One')).top,
          greaterThanOrEqualTo(tester.getRect(find.byType(PageView)).top),
        );
        expect(tester.takeException(), isNull);
      });
    }
  });

  testWidgets('the chosen dot shows on a dark ground', (
    WidgetTester tester,
  ) async {
    await _pump(
      tester,
      _carousel(<String, Object?>{'background': 'gradient_primary'}),
    );

    final Iterable<BoxDecoration> dots = tester
        .widgetList<AnimatedContainer>(find.byType(AnimatedContainer))
        .map((AnimatedContainer c) => c.decoration! as BoxDecoration);
    expect(dots.first.color, const Color(0xFFFFFFFF));
    expect(dots.last.color, isNot(const Color(0xFFFFFFFF)));
  });

  testWidgets('a button is drawn only when it goes somewhere', (
    WidgetTester tester,
  ) async {
    await _pump(
      tester,
      BannerCarouselBlock(
        section: _model('banner_carousel', <Map<String, Object?>>[
          <String, Object?>{
            'image': <String, Object?>{'url': '${_img}a.png'},
            'action_label': 'Dead button',
          },
        ]),
      ),
    );

    expect(find.text('Dead button'), findsNothing);
  });

  testWidgets('an unnamed tile is read out by its description', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle semantics = tester.ensureSemantics();

    await _pump(
      tester,
      TileGridBlock(
        section: _model(
          'tile_grid',
          <Map<String, Object?>>[
            <String, Object?>{
              'image': <String, Object?>{'url': '${_img}a.png'},
              'alt': 'Festive hampers',
              'action': <String, Object?>{'kind': 'category', 'uid': 'c'},
            },
          ],
          <String, Object?>{'columns': 2},
        ),
        onAction: (_) {},
      ),
    );

    expect(find.bySemanticsLabel('Festive hampers'), findsOneWidget);
    semantics.dispose();
  });
}
