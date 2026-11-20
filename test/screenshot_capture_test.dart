import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/header/header_section.dart';

void main() {
  testWidgets('Capture portrait header golden', (tester) async {
    tester.view.physicalSize = const Size(400, 850);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          backgroundColor: Colors.white,
          body: Align(
            alignment: Alignment.topCenter,
            child: SizedBox(width: 400, child: HeaderSection()),
          ),
        ),
      ),
    );
    await tester.pump();

    await expectLater(
      find.byType(HeaderSection),
      matchesGoldenFile(
        '../test_screenshots/task_3_1_4/flutter_portrait_400x850.png',
      ),
    );
  });

  testWidgets('Capture landscape header golden', (tester) async {
    tester.view.physicalSize = const Size(850, 400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          backgroundColor: Colors.white,
          body: Align(
            alignment: Alignment.topCenter,
            child: SizedBox(width: 850, child: HeaderSection()),
          ),
        ),
      ),
    );
    await tester.pump();

    await expectLater(
      find.byType(HeaderSection),
      matchesGoldenFile(
        '../test_screenshots/task_3_1_4/flutter_landscape_850x400.png',
      ),
    );
  });

  testWidgets('Capture header reference golden', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Center(
            child: SizedBox(width: 400, height: 224, child: HeaderSection()),
          ),
        ),
      ),
    );
    await tester.pump();

    await expectLater(
      find.byType(HeaderSection),
      matchesGoldenFile(
        '../test_screenshots/task_3_1_4/flutter_header_400x224.png',
      ),
    );
  });
}
