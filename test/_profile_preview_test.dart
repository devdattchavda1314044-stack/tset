import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/profile/profile_screen.dart';

/// Temporary visual preview of the profile screen at the 410 x 2000
/// reference size.
void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    final FontLoader nunito = FontLoader('Nunito Sans')
      ..addFont(rootBundle.load('assets/fonts/NunitoSans-Regular.ttf'))
      ..addFont(rootBundle.load('assets/fonts/NunitoSans-Bold.ttf'))
      ..addFont(rootBundle.load('assets/fonts/NunitoSans-ExtraBold.ttf'))
      ..addFont(rootBundle.load('assets/fonts/NunitoSans-Black.ttf'));
    await nunito.load();
  });

  testWidgets('renders profile preview', (WidgetTester tester) async {
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = const Size(410, 2000);
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: MediaQuery(
          data: MediaQueryData(
            size: Size(410, 2000),
            padding: EdgeInsets.only(top: 24),
            devicePixelRatio: 1.0,
          ),
          child: ProfileScreen(),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    await expectLater(
      find.byType(ProfileScreen),
      matchesGoldenFile('goldens/profile_preview.png'),
    );
  });
}
