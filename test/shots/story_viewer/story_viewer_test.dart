import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/shots/story_viewer/story_viewer_screen.dart';
import 'package:main_user_app/Shop/shots/story_viewer/widgets/story_navigation_overlay.dart';
import 'package:main_user_app/Shop/shots/story_viewer/widgets/story_progress_bar.dart';
import 'package:main_user_app/Shop/shots/story_viewer/widgets/story_viewer_header.dart';

void main() {
  group('Story Viewer Tests', () {
    testWidgets('StoryViewerScreen opens with correct creator', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: StoryViewerScreen(
            initialStoryUsername: 'maya.coast',
            initialSlideIndex: 0,
          ),
        ),
      );

      await tester.pump();

      expect(find.text('maya.coast'), findsOneWidget);
      expect(find.text('2h'), findsOneWidget);
    });

    testWidgets('Four progress indicators are rendered', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: StoryViewerScreen(
            initialStoryUsername: 'maya.coast',
            initialSlideIndex: 0,
          ),
        ),
      );

      await tester.pump();

      final progressBarFinder = find.byType(StoryProgressBar);
      expect(progressBarFinder, findsOneWidget);

      final StoryProgressBar progressBar = tester.widget(progressBarFinder);
      expect(progressBar.segmentCount, 4);
    });

    testWidgets('Close button is present and functional', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (BuildContext context) {
                return ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).push<void>(
                      MaterialPageRoute<void>(
                        builder: (_) => const StoryViewerScreen(
                          initialStoryUsername: 'maya.coast',
                        ),
                      ),
                    );
                  },
                  child: const Text('Open'),
                );
              },
            ),
          ),
        ),
      );

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.close), findsOneWidget);

      await tester.tap(find.byIcon(Icons.close));
      await tester.pumpAndSettle();

      expect(find.byType(StoryViewerScreen), findsNothing);
    });

    testWidgets('Story viewer shows correct content', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: StoryViewerScreen(
            initialStoryUsername: 'maya.coast',
            initialSlideIndex: 0,
          ),
        ),
      );

      await tester.pump();

      expect(find.text('The kind of view that makes you\nforget to check your phone.'), findsOneWidget);
      expect(find.text('Glossary, Electonics'), findsOneWidget);
      expect(find.text('ella.roams'), findsOneWidget);
      expect(find.text('View Business'), findsOneWidget);
      expect(find.text('more'), findsOneWidget);
    });

    testWidgets('Story header displays correct information', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: StoryViewerHeader(
              username: 'maya.coast',
              avatarAsset: 'assets/shop/shots/stories/maya_coast.png',
              timestamp: '2h',
              onClose: () {},
            ),
          ),
        ),
      );

      expect(find.text('maya.coast'), findsOneWidget);
      expect(find.text('2h'), findsOneWidget);
      expect(find.byIcon(Icons.close), findsOneWidget);
    });

    testWidgets('Progress bar segments render correctly', (WidgetTester tester) async {
      final AnimationController controller = AnimationController(
        vsync: const TestVSync(),
        duration: const Duration(seconds: 5),
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: StoryProgressBar(
              segmentCount: 4,
              currentSegment: 0,
              progressAnimation: controller,
            ),
          ),
        ),
      );

      expect(find.byType(StoryProgressBar), findsOneWidget);

      controller.dispose();
    });

    testWidgets('Empty story list closes viewer immediately', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: StoryViewerScreen(
            initialStoryUsername: 'leo.brews',
            initialSlideIndex: 0,
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.byType(StoryViewerScreen), findsNothing);
    });

    testWidgets('Right tap navigates through stories 1 -> 2 -> 3 -> 4', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: StoryViewerScreen(
            initialStoryUsername: 'maya.coast',
            initialSlideIndex: 0,
          ),
        ),
      );

      await tester.pump();

      StoryProgressBar progressBar = tester.widget(find.byType(StoryProgressBar));
      expect(progressBar.currentSegment, 0);

      final Rect overlayRect = tester.getRect(find.byType(StoryNavigationOverlay));
      final Offset rightPoint = Offset(overlayRect.right - 50, overlayRect.center.dy);
      final Offset leftPoint = Offset(overlayRect.left + 50, overlayRect.center.dy);

      // Right tap -> Story 2
      await tester.tapAt(rightPoint);
      await tester.pump();
      progressBar = tester.widget(find.byType(StoryProgressBar));
      expect(progressBar.currentSegment, 1);

      // Right tap -> Story 3
      await tester.tapAt(rightPoint);
      await tester.pump();
      progressBar = tester.widget(find.byType(StoryProgressBar));
      expect(progressBar.currentSegment, 2);

      // Right tap -> Story 4
      await tester.tapAt(rightPoint);
      await tester.pump();
      progressBar = tester.widget(find.byType(StoryProgressBar));
      expect(progressBar.currentSegment, 3);

      // Left tap -> Story 3
      await tester.tapAt(leftPoint);
      await tester.pump();
      progressBar = tester.widget(find.byType(StoryProgressBar));
      expect(progressBar.currentSegment, 2);

      // Left tap -> Story 2
      await tester.tapAt(leftPoint);
      await tester.pump();
      progressBar = tester.widget(find.byType(StoryProgressBar));
      expect(progressBar.currentSegment, 1);

      // Left tap -> Story 1
      await tester.tapAt(leftPoint);
      await tester.pump();
      progressBar = tester.widget(find.byType(StoryProgressBar));
      expect(progressBar.currentSegment, 0);
    });

    testWidgets('Left tap on Story 1 does nothing and does not reset progress', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: StoryViewerScreen(
            initialStoryUsername: 'maya.coast',
            initialSlideIndex: 0,
          ),
        ),
      );

      await tester.pump();
      // Advance 2 seconds into a 5-second slide
      await tester.pump(const Duration(seconds: 2));

      StoryProgressBar progressBar = tester.widget(find.byType(StoryProgressBar));
      expect(progressBar.currentSegment, 0);
      final double progressBeforeTap = progressBar.progressAnimation!.value;
      expect(progressBeforeTap, greaterThan(0.3));

      final Rect overlayRect = tester.getRect(find.byType(StoryNavigationOverlay));
      final Offset leftPoint = Offset(overlayRect.left + 50, overlayRect.center.dy);

      // Left tap on story 1
      await tester.tapAt(leftPoint);
      await tester.pump();

      // Still on story 1
      progressBar = tester.widget(find.byType(StoryProgressBar));
      expect(progressBar.currentSegment, 0);
      expect(find.byType(StoryViewerScreen), findsOneWidget);

      // Progress animation was NOT reset to 0.0
      final double progressAfterTap = progressBar.progressAnimation!.value;
      expect(progressAfterTap, closeTo(progressBeforeTap, 0.05));
    });

    testWidgets('Downward swipe dismisses Story Viewer', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (BuildContext context) {
                return ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).push<void>(
                      MaterialPageRoute<void>(
                        builder: (_) => const StoryViewerScreen(
                          initialStoryUsername: 'maya.coast',
                        ),
                      ),
                    );
                  },
                  child: const Text('Open'),
                );
              },
            ),
          ),
        ),
      );

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      expect(find.byType(StoryViewerScreen), findsOneWidget);

      final Offset center = tester.getCenter(find.byType(StoryNavigationOverlay));
      // Downward swipe of 120 pixels
      await tester.dragFrom(center, const Offset(0.0, 120.0));
      await tester.pumpAndSettle();

      expect(find.byType(StoryViewerScreen), findsNothing);
    });

    testWidgets('Upward swipe and horizontal movement do not dismiss Story Viewer', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (BuildContext context) {
                return ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).push<void>(
                      MaterialPageRoute<void>(
                        builder: (_) => const StoryViewerScreen(
                          initialStoryUsername: 'maya.coast',
                        ),
                      ),
                    );
                  },
                  child: const Text('Open'),
                );
              },
            ),
          ),
        ),
      );

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      expect(find.byType(StoryViewerScreen), findsOneWidget);

      final Offset center = tester.getCenter(find.byType(StoryNavigationOverlay));

      // Upward swipe
      await tester.dragFrom(center, const Offset(0.0, -120.0));
      await tester.pump();
      expect(find.byType(StoryViewerScreen), findsOneWidget);

      // Horizontal swipe
      await tester.dragFrom(center, const Offset(120.0, 0.0));
      await tester.pump();
      expect(find.byType(StoryViewerScreen), findsOneWidget);

      // Small downward movement below threshold
      await tester.dragFrom(center, const Offset(0.0, 15.0));
      await tester.pump();
      expect(find.byType(StoryViewerScreen), findsOneWidget);

      // Clean up at end of test by swiping down
      await tester.dragFrom(center, const Offset(0.0, 150.0));
      await tester.pumpAndSettle();
    });

    testWidgets('Slides 1 to 4 all display complete story content', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: StoryViewerScreen(
            initialStoryUsername: 'maya.coast',
            initialSlideIndex: 0,
          ),
        ),
      );

      await tester.pump();

      final Rect overlayRect = tester.getRect(find.byType(StoryNavigationOverlay));
      final Offset rightPoint = Offset(overlayRect.right - 50, overlayRect.center.dy);

      for (int i = 0; i < 4; i++) {
        expect(find.text('The kind of view that makes you\nforget to check your phone.'), findsOneWidget);
        expect(find.text('Glossary, Electonics'), findsOneWidget);
        expect(find.text('ella.roams'), findsOneWidget);
        expect(find.text('View Business'), findsOneWidget);
        expect(find.text('more'), findsOneWidget);
        expect(find.text('maya.coast'), findsOneWidget);
        expect(find.text('2h'), findsOneWidget);

        if (i < 3) {
          await tester.tapAt(rightPoint);
          await tester.pump();
        }
      }
    });

    testWidgets('Android Back button dismisses Story Viewer', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (BuildContext context) {
                return ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).push<void>(
                      MaterialPageRoute<void>(
                        builder: (_) => const StoryViewerScreen(
                          initialStoryUsername: 'maya.coast',
                        ),
                      ),
                    );
                  },
                  child: const Text('Open'),
                );
              },
            ),
          ),
        ),
      );

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      expect(find.byType(StoryViewerScreen), findsOneWidget);

      final dynamic widgetsAppState = tester.state(find.byType(WidgetsApp));
      await widgetsAppState.didPopRoute();
      await tester.pumpAndSettle();

      expect(find.byType(StoryViewerScreen), findsNothing);
    });

    testWidgets('Automatic progression advances slides and closes on final slide', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (BuildContext context) {
                return ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).push<void>(
                      MaterialPageRoute<void>(
                        builder: (_) => const StoryViewerScreen(
                          initialStoryUsername: 'maya.coast',
                        ),
                      ),
                    );
                  },
                  child: const Text('Open'),
                );
              },
            ),
          ),
        ),
      );

      await tester.tap(find.text('Open'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));

      StoryProgressBar progressBar = tester.widget(find.byType(StoryProgressBar));
      expect(progressBar.currentSegment, 0);

      // Slide 1 duration: 5s + buffer
      await tester.pump(const Duration(milliseconds: 5100));
      await tester.pump();
      progressBar = tester.widget(find.byType(StoryProgressBar));
      expect(progressBar.currentSegment, 1);

      // Slide 2 duration: 5s + buffer
      await tester.pump(const Duration(milliseconds: 5100));
      await tester.pump();
      progressBar = tester.widget(find.byType(StoryProgressBar));
      expect(progressBar.currentSegment, 2);

      // Slide 3 duration: 5s + buffer
      await tester.pump(const Duration(milliseconds: 5100));
      await tester.pump();
      progressBar = tester.widget(find.byType(StoryProgressBar));
      expect(progressBar.currentSegment, 3);

      // Slide 4 duration: 5s
      await tester.pump(const Duration(milliseconds: 5200));
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pumpAndSettle();

      expect(find.byType(StoryViewerScreen), findsNothing);
    });
  });
}
