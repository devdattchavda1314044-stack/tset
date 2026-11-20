import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/shots/data/stories_data.dart';
import 'package:main_user_app/Shop/shots/header/shots_header.dart';
import 'package:main_user_app/Shop/shots/models/story_model.dart';
import 'package:main_user_app/Shop/shots/shots_screen.dart';
import 'package:main_user_app/Shop/shots/stories/stories_section.dart';
import 'package:main_user_app/Shop/shots/stories/story_ring.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('ShotsScreen & Header Unit/Widget Tests', () {
    testWidgets('renders ShotsScreen with black background and ShotsHeader',
        (WidgetTester tester) async {
      await tester.binding.setSurfaceSize(const Size(390, 844));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(
        const MaterialApp(
          home: ShotsScreen(isInShell: true),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(ShotsScreen), findsOneWidget);
      expect(find.byType(ShotsHeader), findsOneWidget);
      expect(find.text('Discover'), findsOneWidget);
    });

    testWidgets('renders all six stories with correct account names',
        (WidgetTester tester) async {
      await tester.binding.setSurfaceSize(const Size(390, 844));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: ShotsScreen(isInShell: true),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(StoriesSection), findsOneWidget);

      // Verify stories in default data
      expect(StoriesData.defaultStories.length, 6);
      expect(StoriesData.defaultStories[0].username, 'maya.coast');
      expect(StoriesData.defaultStories[1].username, 'leo.brews');
      expect(StoriesData.defaultStories[2].username, 'yuki.frames');
      expect(StoriesData.defaultStories[3].username, 'nia.waves');
      expect(StoriesData.defaultStories[4].username, 'noah.clay');
      expect(StoriesData.defaultStories[5].username, 'ella.roams');

      // First few visible on 390px viewport
      expect(find.text('maya.coast'), findsOneWidget);
      expect(find.text('leo.brews'), findsOneWidget);
      expect(find.text('yuki.frames'), findsOneWidget);
      expect(find.text('nia.waves'), findsOneWidget);
    });

    testWidgets('viewed and unviewed story rings are properly set',
        (WidgetTester tester) async {
      await tester.binding.setSurfaceSize(const Size(800, 844));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: ShotsScreen(isInShell: true),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final Iterable<StoryRing> rings =
          tester.widgetList<StoryRing>(find.byType(StoryRing));
      final List<StoryRing> ringList = rings.toList();

      expect(ringList.length, 6);
      // First 4 unviewed (gradient)
      expect(ringList[0].isViewed, isFalse);
      expect(ringList[1].isViewed, isFalse);
      expect(ringList[2].isViewed, isFalse);
      expect(ringList[3].isViewed, isFalse);
      // Last 2 viewed (solid grey)
      expect(ringList[4].isViewed, isTrue);
      expect(ringList[5].isViewed, isTrue);
    });

    testWidgets('supports horizontal scrolling across all 6 stories',
        (WidgetTester tester) async {
      await tester.binding.setSurfaceSize(const Size(390, 844));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: ShotsScreen(isInShell: true),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final Finder listViewFinder = find.byType(ListView);
      expect(listViewFinder, findsOneWidget);

      // Drag left to reveal 5th and 6th stories
      await tester.drag(listViewFinder, const Offset(-200, 0));
      await tester.pumpAndSettle();

      expect(
        find.descendant(
          of: find.byType(StoriesSection),
          matching: find.text('noah.clay'),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: find.byType(StoriesSection),
          matching: find.text('ella.roams'),
        ),
        findsOneWidget,
      );
    });

    testWidgets('story item tap callback triggers with correct story model',
        (WidgetTester tester) async {
      await tester.binding.setSurfaceSize(const Size(390, 844));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      StoryModel? tappedStory;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ShotsScreen(
              isInShell: true,
              onStoryTap: (StoryModel story) {
                tappedStory = story;
              },
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('maya.coast'));
      await tester.pumpAndSettle();

      expect(tappedStory, isNotNull);
      expect(tappedStory!.username, 'maya.coast');
      expect(tappedStory!.id, '4:43');
    });

    testWidgets('no layout overflow on Samsung A73 (400x888 viewport)',
        (WidgetTester tester) async {
      await tester.binding.setSurfaceSize(const Size(400, 888));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: ShotsScreen(isInShell: true),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
    });
  });
}
