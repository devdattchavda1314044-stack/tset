import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/sdui/render/section_model.dart';
import 'package:main_user_app/Shop/sdui/render/section_renderer.dart';
import 'package:main_user_app/Shop/sdui/render/style_tokens.dart';
import 'package:main_user_app/Shop/sdui/render/unknown_section.dart';
import 'package:main_user_app/Shop/sdui/surface_view.dart';

/// The renderer's contract: the three fail-soft rules of
/// UDUR Backend Docs/10-sdui.md §6.3, and the token vocabulary of
/// 03-design-system.md §4.2.
///
/// These are the rules that make every future block release safe, so each one
/// is pinned by a test that would fail if the behaviour quietly became "throw"
/// or "render a blank band".

/// A marker so a test can find exactly what it placed.
class _Band extends StatelessWidget {
  const _Band(this.label);

  final String label;

  @override
  Widget build(BuildContext context) =>
      SizedBox(height: 10, child: Text(label));
}

/// A block whose *construction* throws — a malformed payload reaching a
/// builder that indexes into it.
class _HostileBand extends StatelessWidget {
  factory _HostileBand() => throw StateError('bad payload row');

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

/// A block that constructs fine and throws when Flutter builds it.
class _LateThrowingBand extends StatelessWidget {
  const _LateThrowingBand();

  @override
  Widget build(BuildContext context) => throw StateError('threw in build');
}

SectionRenderer _renderer() => SectionRenderer(<String, SectionWidgetBuilder>{
      'band_a': (_, _) => const _Band('A'),
      'band_b': (_, _) => const _Band('B'),
      'band_c': (_, _) => const _Band('C'),
      'hostile': (_, _) => _HostileBand(),
      'late_thrower': (_, _) => const _LateThrowingBand(),
    });

List<SectionModel> _sections(List<String> types) => types
    .asMap()
    .entries
    .map((MapEntry<int, String> e) =>
        SectionModel(uid: 'sec_${e.key}', type: e.value))
    .toList();

/// Pumps a surface the way screen.dart does — a scrolling Column of the
/// renderer's children — and hands back those children so a test can assert
/// on the list as well as on the screen.
Future<List<Widget>> _pump(
  WidgetTester tester,
  List<SectionModel> sections,
  SectionRenderer renderer,
) async {
  List<Widget> children = const <Widget>[];

  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: Builder(
          builder: (BuildContext context) {
            children = SurfaceView.children(context, sections, renderer);
            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: children,
              ),
            );
          },
        ),
      ),
    ),
  );

  return children;
}

void main() {
  setUp(UnknownSection.resetLog);

  group('rule 1 - an unknown type is skipped, logged once, rest renders', () {
    testWidgets('the unknown block leaves no gap and its neighbours render',
        (WidgetTester tester) async {
      final List<Widget> children = await _pump(
        tester,
        _sections(<String>['band_a', 'some_future_rail', 'band_b']),
        _renderer(),
      );

      // Two children, not three with a hole: a skipped block is absent, not
      // an empty box, so the page's rhythm closes up behind it.
      expect(children.length, 2);
      expect(find.text('A'), findsOneWidget);
      expect(find.text('B'), findsOneWidget);
    });

    testWidgets('logs once per type, however many times it appears',
        (WidgetTester tester) async {
      // A list rebuilds on every scroll and every setState, so logging per
      // occurrence would bury the one line that matters.
      for (int i = 0; i < 12; i++) {
        await _pump(
          tester,
          _sections(<String>['band_a', 'some_future_rail']),
          _renderer(),
        );
      }

      expect(UnknownSection.loggedTypes, <String>{'some_future_rail'});
    });

    test('a block with no usable type never becomes a model at all', () {
      final List<SectionModel> parsed = SectionModel.listFrom(<Object?>[
        <String, Object?>{'uid': 'a', 'type': 'band_a'},
        <String, Object?>{'uid': 'b'}, // no type
        <String, Object?>{'uid': 'c', 'type': ''}, // blank type
        <String, Object?>{'uid': 'd', 'type': 42}, // wrong JSON type
        'not even a map',
        <String, Object?>{'uid': 'e', 'type': 'band_b'},
      ]);

      // The survivors keep their relative order; the bad rows vanish in place.
      expect(
        parsed.map((SectionModel s) => s.type).toList(),
        <String>['band_a', 'band_b'],
      );
    });
  });

  group('rule 2 - an unknown style value falls back to that token', () {
    test('a garbage value costs that token and nothing else', () {
      final SectionStyle style = SectionStyle.fromJson(<String, Object?>{
        'background': 'chartreuse_explosion', // not in the vocabulary
        'ink': 'light', // good, and must survive
        'gutter': 17, // wrong JSON type
        'corner': 'lg', // good
        'columns': 9, // outside the 2..4 range
        'divider': 'yes please', // not a bool
      });

      expect(style.background, SectionBackground.surface); // the default
      expect(style.ink, SectionInk.light); // kept
      expect(style.gutter, SpacingToken.md); // the default
      expect(style.corner, CornerToken.lg); // kept
      expect(style.columns, isNull); // the default
      expect(style.divider, isFalse); // the default
    });

    test('a style that is not an object at all yields every default', () {
      for (final Object? nonsense in <Object?>[null, 'dark', 7, <int>[1, 2]]) {
        expect(
          SectionStyle.fromJson(nonsense).isDefault,
          isTrue,
          reason: 'style: $nonsense',
        );
      }
    });

    testWidgets('a bad style renders the block, never a blank band',
        (WidgetTester tester) async {
      final List<Widget> children = await _pump(
        tester,
        <SectionModel>[
          SectionModel(
            uid: 'sec_0',
            type: 'band_a',
            style: SectionStyle.fromJson(<String, Object?>{
              'background': 'not_a_token',
              'gutter': <String>['nope'],
            }),
          ),
        ],
        _renderer(),
      );

      expect(children.length, 1);
      expect(find.text('A'), findsOneWidget);
    });

    test('unknown token KEYS are ignored, not fatal (rule 5)', () {
      final SectionStyle style = SectionStyle.fromJson(<String, Object?>{
        'background': 'dark_band',
        'a_token_from_a_newer_panel': 'whatever',
        'nested': <String, Object?>{'deep': true},
      });

      expect(style.background, SectionBackground.darkBand);
    });

    test('an unstyled block is default, so the frame can be skipped', () {
      // Why this matters: the frame is skipped when the style is default, so
      // an unstyled surface is the tree that shipped, element for element.
      expect(SectionStyle.defaults.isDefault, isTrue);
      expect(
        SectionStyle.fromJson(const <String, Object?>{}).isDefault,
        isTrue,
      );
    });

    testWidgets('a styled block gains a frame; an unstyled one does not',
        (WidgetTester tester) async {
      final List<Widget> plain = await _pump(
        tester,
        _sections(<String>['band_a']),
        _renderer(),
      );
      expect(plain.single, isA<_Band>());

      final List<Widget> styled = await _pump(
        tester,
        <SectionModel>[
          SectionModel(
            uid: 'sec_0',
            type: 'band_a',
            style: SectionStyle.fromJson(
              <String, Object?>{'background': 'dark_band'},
            ),
          ),
        ],
        _renderer(),
      );
      expect(styled.single, isA<SectionFrame>());
      expect(find.text('A'), findsOneWidget);
    });

    test('ink: auto inverts on a dark ground and stays dark on a light one',
        () {
      final SectionStyle dark = SectionStyle.fromJson(
        <String, Object?>{'background': 'dark_band'},
      );
      final SectionStyle light = SectionStyle.fromJson(
        <String, Object?>{'background': 'canvas'},
      );

      expect(dark.inkColor, const Color(0xFFFFFFFF));
      expect(light.inkColor, const Color(0xFF152033));
    });
  });

  group('the brand colours are the brand colours', () {
    // These three were invented: `#00A86B` and `#FF6B2C` appear in no
    // document and in no other app in this ecosystem. 03-design-system.md §1
    // fixes them, and `udur-customer/lib/core/theme/app_colors.dart` agrees.
    test('primary and accent come from 03-design-system.md §1', () {
      expect(brandPrimary, const Color(0xFF0C6B58));
      expect(brandPrimaryDark, const Color(0xFF085544));
      expect(brandAccent, const Color(0xFFE85D04));
    });

    test('the accent tokens resolve to them', () {
      expect(SectionAccent.primary.color, brandPrimary);
      expect(SectionAccent.accent.color, brandAccent);
      expect(SectionAccent.none.color, isNull);
    });

    test('gradient_primary is derived from the brand pair, not invented', () {
      const SectionBackground token = SectionBackground.gradientPrimary;

      expect(token.color, brandPrimary);
      expect(
        (token.gradient! as LinearGradient).colors,
        <Color>[brandPrimary, brandPrimaryDark],
      );
    });

    test('no other background token moved', () {
      // §4.2's seven grounds were already right and must stay byte-exact.
      expect(SectionBackground.surface.color, const Color(0xFFFFFFFF));
      expect(SectionBackground.canvas.color, const Color(0xFFF3F5F7));
      expect(SectionBackground.muted.color, const Color(0xFFEEF1F6));
      expect(SectionBackground.primarySoft.color, const Color(0xFFE6F5F1));
      expect(SectionBackground.accentSoft.color, const Color(0xFFFFF0E6));
      expect(SectionBackground.peach.color, const Color(0xFFF7D7C3));
      expect(SectionBackground.darkBand.color, const Color(0xFF152033));
    });
  });

  group('the frame pads only an explicit gutter', () {
    test('a ground-only style records no gutter', () {
      final SectionStyle style = SectionStyle.fromJson(
        <String, Object?>{'background': 'dark_band'},
      );

      // The resolved value is the default, and that is exactly why asking
      // the value cannot answer the question.
      expect(style.gutter, SpacingToken.md);
      expect(style.hasExplicitGutter, isFalse);
      expect(style.needsFrame, isTrue, reason: 'there is a ground to paint');
    });

    test('an explicitly sent gutter is recorded, default value or not', () {
      expect(
        SectionStyle.fromJson(<String, Object?>{'gutter': 'lg'})
            .hasExplicitGutter,
        isTrue,
      );
      // `md` is the default, but saying it is still saying it.
      expect(
        SectionStyle.fromJson(<String, Object?>{'gutter': 'md'})
            .hasExplicitGutter,
        isTrue,
      );
    });

    test('an unparseable gutter still counts as sent', () {
      // It was asked for; the value just fell back. Dropping the inset
      // because the token was misspelt would be a second surprise.
      final SectionStyle style = SectionStyle.fromJson(
        <String, Object?>{'gutter': 'enormous'},
      );

      expect(style.gutter, SpacingToken.md);
      expect(style.hasExplicitGutter, isTrue);
    });

    testWidgets('a ground-only style leaves horizontal padding untouched',
        (WidgetTester tester) async {
      // The defect: `{"background":"dark_band"}` indented the band 12px on
      // each side, on top of its own internal padding. Nothing asked for it.
      await _pump(
        tester,
        <SectionModel>[
          SectionModel(
            uid: 'sec_0',
            type: 'band_a',
            style: SectionStyle.fromJson(
              <String, Object?>{'background': 'dark_band'},
            ),
          ),
        ],
        _renderer(),
      );

      expect(
        find.descendant(
          of: find.byType(SectionFrame),
          matching: find.byType(Padding),
        ),
        findsNothing,
      );
    });

    testWidgets('an explicit gutter does pad, by its token',
        (WidgetTester tester) async {
      await _pump(
        tester,
        <SectionModel>[
          SectionModel(
            uid: 'sec_0',
            type: 'band_a',
            style: SectionStyle.fromJson(<String, Object?>{'gutter': 'lg'}),
          ),
        ],
        _renderer(),
      );

      final Padding padding = tester.widget<Padding>(
        find
            .descendant(
              of: find.byType(SectionFrame),
              matching: find.byType(Padding),
            )
            .first,
      );

      expect(padding.padding, const EdgeInsets.symmetric(horizontal: 16));
    });

    test('explicitness is part of identity', () {
      // Two styles that resolve the same but differ in what was asked for
      // render differently, so they must not compare equal.
      expect(
        SectionStyle.fromJson(<String, Object?>{'gutter': 'md'}),
        isNot(SectionStyle.defaults),
      );
      expect(
        SectionStyle.fromJson(<String, Object?>{'gutter': 'md'}).isDefault,
        isFalse,
      );
    });

    test('a token the frame does not own buys no frame', () {
      // `show_heading` is a block's own business. Wrapping a block in a
      // frame that paints nothing just because some token was set is waste.
      final SectionStyle style = SectionStyle.fromJson(
        <String, Object?>{'show_heading': false},
      );

      expect(style.isDefault, isFalse);
      expect(style.needsFrame, isFalse);
    });

    test('a divider alone is enough to need a frame', () {
      expect(
        SectionStyle.fromJson(<String, Object?>{'divider': true}).needsFrame,
        isTrue,
      );
    });
  });

  group('colour is locked', () {
    test('the semantic colours cannot be a background or an accent', () {
      for (final String locked in lockedColourNames) {
        expect(
          SectionBackground.parse(locked),
          SectionBackground.surface,
          reason: 'background: $locked must not resolve',
        );
        expect(
          SectionAccent.parse(locked),
          SectionAccent.none,
          reason: 'accent: $locked must not resolve',
        );
      }
    });

    test('success, warning and danger are the ones that matter', () {
      // Pinned by name rather than by count, so removing one from the lock
      // set fails here instead of passing quietly.
      expect(
        lockedColourNames,
        containsAll(<String>['success', 'warning', 'danger']),
      );
    });

    test('a custom ground with no usable hex stays on the default', () {
      final SectionStyle style = SectionStyle.fromJson(<String, Object?>{
        'background': 'custom',
        'background_hex': 'not-a-colour',
      });

      expect(style.background, SectionBackground.custom);
      expect(style.backgroundColor, isNull);
    });
  });

  group('rule 3 - a block that throws takes only itself down', () {
    testWidgets('a builder that throws is skipped; its neighbours render',
        (WidgetTester tester) async {
      final List<Widget> children = await _pump(
        tester,
        _sections(<String>['band_a', 'hostile', 'band_b']),
        _renderer(),
      );

      expect(children.length, 2);
      expect(find.text('A'), findsOneWidget);
      expect(find.text('B'), findsOneWidget);

      // Reported, not swallowed: a dropped block is a bug worth seeing.
      expect(tester.takeException(), isStateError);
    });

    testWidgets('a block that throws inside build is isolated by Flutter',
        (WidgetTester tester) async {
      await _pump(
        tester,
        _sections(<String>['band_a', 'late_thrower', 'band_c']),
        _renderer(),
      );

      // The framework replaces only that element and leaves the siblings
      // alone, which is why the renderer needs no wrapper widget to hold
      // rule 3 through the build phase.
      expect(find.text('A'), findsOneWidget);
      expect(find.text('C'), findsOneWidget);
      expect(tester.takeException(), isStateError);
    });

    testWidgets('every block can be hostile and the screen still stands',
        (WidgetTester tester) async {
      final List<Widget> children = await _pump(
        tester,
        _sections(<String>['hostile', 'hostile', 'hostile']),
        _renderer(),
      );

      expect(children, isEmpty);

      // One report per dropped block, not one for the surface: each failure
      // is a separate bug, and collapsing them would hide two of the three.
      // `takeException` returns a summary string once there is more than one,
      // so the count is what there is to assert on.
      expect(tester.takeException().toString(), contains('(3)'));
    });
  });

  group('order is the payload-s', () {
    testWidgets('children follow the array, not the registry',
        (WidgetTester tester) async {
      // 'band_c' is registered last and asked for first. If the renderer
      // sorted by anything of its own, this is the test that would catch it.
      final List<Widget> children = await _pump(
        tester,
        _sections(<String>['band_c', 'band_a', 'band_b']),
        _renderer(),
      );

      expect(
        children.map((Widget w) => (w as _Band).label).toList(),
        <String>['C', 'A', 'B'],
      );

      // And on screen, top to bottom.
      expect(
        tester.getTopLeft(find.text('C')).dy,
        lessThan(tester.getTopLeft(find.text('A')).dy),
      );
      expect(
        tester.getTopLeft(find.text('A')).dy,
        lessThan(tester.getTopLeft(find.text('B')).dy),
      );
    });

    testWidgets('reversing the payload reverses the screen',
        (WidgetTester tester) async {
      final List<Widget> forwards = await _pump(
        tester,
        _sections(<String>['band_a', 'band_b', 'band_c']),
        _renderer(),
      );
      expect(
        forwards.map((Widget w) => (w as _Band).label).toList(),
        <String>['A', 'B', 'C'],
      );

      final List<Widget> backwards = await _pump(
        tester,
        _sections(<String>['band_c', 'band_b', 'band_a']),
        _renderer(),
      );
      expect(
        backwards.map((Widget w) => (w as _Band).label).toList(),
        <String>['C', 'B', 'A'],
      );
    });

    testWidgets('the same type twice renders twice, in both places',
        (WidgetTester tester) async {
      // The home screen really does repeat bands, so a renderer that
      // deduplicated by type would be wrong.
      await _pump(
        tester,
        _sections(<String>['band_a', 'band_b', 'band_a']),
        _renderer(),
      );

      expect(find.text('A'), findsNWidgets(2));
    });

    test('a duplicated type still gets distinct keys from the payload', () {
      final List<SectionModel> parsed = SectionModel.listFrom(<Object?>[
        <String, Object?>{'type': 'band_a'},
        <String, Object?>{'type': 'band_a'},
      ]);

      // No uid in the payload, so they are synthesised — and must not
      // collide, or the two occurrences would share one element.
      expect(parsed[0].uid, isNot(parsed[1].uid));
    });
  });

  group('SurfaceSliverList', () {
    testWidgets('renders in order and draws only what it knows',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CustomScrollView(
              slivers: <Widget>[
                SurfaceSliverList(
                  sections: _sections(
                    <String>['band_b', 'unknown_thing', 'band_a'],
                  ),
                  renderer: _renderer(),
                ),
              ],
            ),
          ),
        ),
      );

      expect(find.text('B'), findsOneWidget);
      expect(find.text('A'), findsOneWidget);
      expect(find.text('C'), findsNothing);
      expect(
        tester.getTopLeft(find.text('B')).dy,
        lessThan(tester.getTopLeft(find.text('A')).dy),
      );
    });
  });

  group('SectionModel parsing', () {
    test('keeps config and items, and tolerates both being wrong', () {
      final SectionModel? good = SectionModel.fromJson(<String, Object?>{
        'uid': 'sec_x',
        'type': 'band_a',
        'config': <String, Object?>{'brand': 'UDUR'},
        'items': <Object?>[
          <String, Object?>{'key': 'all'},
          'nonsense',
          42,
        ],
      });

      expect(good, isNotNull);
      expect(good!.uid, 'sec_x');
      expect(good.config['brand'], 'UDUR');
      expect(good.items.length, 1); // the two unusable rows are dropped

      final SectionModel? sloppy = SectionModel.fromJson(<String, Object?>{
        'type': 'band_a',
        'config': 'should have been an object',
        'items': 'should have been a list',
      });

      expect(sloppy, isNotNull);
      expect(sloppy!.config, isEmpty);
      expect(sloppy.items, isEmpty);
    });

    test('a non-list sections value is an empty surface, not a crash', () {
      for (final Object? nonsense in <Object?>[
        null,
        'none',
        7,
        <String, Object?>{},
      ]) {
        expect(SectionModel.listFrom(nonsense), isEmpty, reason: '$nonsense');
      }
    });
  });
}
