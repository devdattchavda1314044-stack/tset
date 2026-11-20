import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/screen.dart';
import 'package:main_user_app/Shop/shots/shots_screen.dart';
import 'package:main_user_app/Shop/widgets/bottom_navigation_bar/bottom_navigation_bar.dart';
import 'package:main_user_app/app_shell.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('AppShell Shots Tab Navigation Tests', () {
    testWidgets('App launches on Home (ShopScreen) with Bottom Navigation visible',
        (WidgetTester tester) async {
      await tester.binding.setSurfaceSize(const Size(400, 888));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(const MaterialApp(home: AppShell()));
      await tester.pumpAndSettle();

      expect(find.byType(ShopBottomNavBar), findsOneWidget);
      expect(find.byType(ShopScreen), findsOneWidget);
      expect(find.text('Shots'), findsOneWidget);
    });

    testWidgets(
        'Tapping Shots tab switches to ShotsScreen and hides Bottom Navigation',
        (WidgetTester tester) async {
      await tester.binding.setSurfaceSize(const Size(400, 888));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(const MaterialApp(home: AppShell()));
      await tester.pumpAndSettle();

      // Tap Shots tab
      final Finder shotsTabFinder = find.text('Shots');
      expect(shotsTabFinder, findsOneWidget);
      await tester.tap(shotsTabFinder);
      await tester.pumpAndSettle();

      // Verify ShotsScreen is now visible in IndexedStack
      expect(find.byType(ShotsScreen), findsOneWidget);
      expect(find.text('Discover'), findsOneWidget);

      // Verify Bottom Navigation is completely hidden on Shots (Change 3)
      expect(find.byType(ShopBottomNavBar), findsNothing);
    });

    testWidgets(
        'Switching between Home -> Shots -> Android Back -> Home restores Bottom Navigation',
        (WidgetTester tester) async {
      await tester.binding.setSurfaceSize(const Size(400, 888));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(const MaterialApp(home: AppShell()));
      await tester.pumpAndSettle();

      // 1. Initially Home with Bottom Navigation visible
      expect(find.byType(ShopScreen), findsOneWidget);
      expect(find.byType(ShopBottomNavBar), findsOneWidget);

      // 2. Tap Shots: Bottom Navigation hides
      await tester.tap(find.text('Shots'));
      await tester.pumpAndSettle();
      expect(find.byType(ShotsScreen), findsOneWidget);
      expect(find.text('Discover'), findsOneWidget);
      expect(find.byType(ShopBottomNavBar), findsNothing);

      // 3. Android Back returns to Home and restores Bottom Navigation
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.byType(ShopScreen), findsOneWidget);
      expect(find.byType(ShopBottomNavBar), findsOneWidget);

      // 4. Tap Shots again: Bottom Navigation hides again
      await tester.tap(find.text('Shots'));
      await tester.pumpAndSettle();
      expect(find.byType(ShotsScreen), findsOneWidget);
      expect(find.text('Discover'), findsOneWidget);
      expect(find.byType(ShopBottomNavBar), findsNothing);
    });
  });
}
