import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/sdui/render/blocks/tile_grid_block.dart';
import 'package:main_user_app/Shop/sdui/render/section_model.dart';
import 'package:main_user_app/Shop/sdui/render/style_tokens.dart';

/// Round tiles with centred names, and pictures with no name
/// (14-app-builder.md §11).

Map<String, Object?> _tile(String name, {bool labelled = true}) =>
    <String, Object?>{
      'image': <String, Object?>{'url': 'https://cdn.example.com/$name.png'},
      if (labelled) 'label': name,
    };

Future<void> _pump(
  WidgetTester tester, {
  required List<Map<String, Object?>> items,
  Map<String, Object?> style = const <String, Object?>{},
}) async {
  tester.view.physicalSize = const Size(360, 1200);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: SingleChildScrollView(
          child: TileGridBlock(
            section: SectionModel(
              uid: 'sec_tiles',
              type: 'tile_grid',
              style: SectionStyle.fromJson(<String, Object?>{
                'columns': 4,
                'aspect': '1:1',
                ...style,
              }),
              items: items,
            ),
          ),
        ),
      ),
    ),
  );
}

void main() {
  testWidgets('a round tile centres its name', (WidgetTester tester) async {
    await _pump(
      tester,
      items: <Map<String, Object?>>[_tile('Dairy')],
      style: <String, Object?>{'corner': 'full'},
    );

    expect(
      tester.getCenter(find.text('Dairy')).dx,
      closeTo(tester.getCenter(find.byType(AspectRatio)).dx, 0.5),
    );
  });

  testWidgets('any other corner keeps the name at the left edge', (
    WidgetTester tester,
  ) async {
    await _pump(tester, items: <Map<String, Object?>>[_tile('Dairy')]);

    expect(
      tester.getTopLeft(find.text('Dairy')).dx,
      closeTo(tester.getTopLeft(find.byType(AspectRatio)).dx, 0.5),
    );
  });

  testWidgets('a picture with no name is still a tile', (
    WidgetTester tester,
  ) async {
    await _pump(
      tester,
      items: <Map<String, Object?>>[
        _tile('one', labelled: false),
        _tile('two', labelled: false),
      ],
    );

    expect(find.byType(AspectRatio), findsNWidgets(2));
    expect(find.byType(Text), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
