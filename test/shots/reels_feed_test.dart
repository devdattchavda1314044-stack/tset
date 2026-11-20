import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/shots/data/reels_data.dart';
import 'package:main_user_app/Shop/shots/models/reel_model.dart';
import 'package:main_user_app/Shop/shots/reels/reel_action_buttons.dart';
import 'package:main_user_app/Shop/shots/reels/reel_audio_button.dart';
import 'package:main_user_app/Shop/shots/reels/reel_creator_info.dart';
import 'package:main_user_app/Shop/shots/reels/reel_overlay.dart';
import 'package:main_user_app/Shop/shots/reels/reels_feed.dart';
import 'package:main_user_app/Shop/shots/services/reels_playback_controller.dart';
import 'package:main_user_app/Shop/shots/shots_screen.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Reels Data & Models Tests', () {
    test('contains 18 default reels with valid asset paths', () {
      expect(ReelsData.defaultReels.length, 18);

      for (int i = 0; i < 18; i++) {
        final ReelModel reel = ReelsData.defaultReels[i];
        final String expectedIndex = (i + 1).toString().padLeft(2, '0');
        expect(reel.id, 'reel_$expectedIndex');
        expect(
          reel.videoSource,
          'assets/shop/shots/videos/reel_$expectedIndex.mp4',
        );
        expect(reel.sourceType, VideoSourceType.asset);
        expect(reel.creatorName.isNotEmpty, isTrue);
        expect(reel.creatorAvatar.isNotEmpty, isTrue);
        expect(reel.caption.isNotEmpty, isTrue);
      }
    });

    test('first 5 reels match exact Figma metadata', () {
      final List<ReelModel> reels = ReelsData.defaultReels;

      // Reel 1: Alpine escape (4:131)
      expect(reels[0].creatorName, 'ella.roams');
      expect(
        reels[0].caption,
        'The kind of view that makes you\nforget to check your phone.',
      );
      expect(reels[0].location, 'Glossary, Electonics');
      expect(reels[0].ctaLabel, 'View Business');
      expect(reels[0].likesCount, '18.6K');
      expect(reels[0].commentsCount, '248');
      expect(reels[0].sharesCount, '1,204');
      expect(reels[0].showTabs, isFalse);

      // Reel 2: Slow mornings (4:217)
      expect(reels[1].creatorName, 'leo.brews');
      expect(
        reels[1].caption,
        'A slower start, a better morning.\nThe little rituals are everything.',
      );
      expect(reels[1].location, 'A MOMENT TO SLOW DOWN');
      expect(reels[1].audioLabel, 'Morning ritual · leo.brews');
      expect(reels[1].ctaLabel, 'Follow');
      expect(reels[1].likesCount, '8,421');
      expect(reels[1].commentsCount, '126');
      expect(reels[1].sharesCount, '642');
      expect(reels[1].showTabs, isTrue);

      // Reel 3: After hours (4:303)
      expect(reels[2].creatorName, 'yuki.frames');
      expect(
        reels[2].caption,
        'Taking the long way home, always.\nTokyo looks better in the rain.',
      );
      expect(reels[2].location, 'TOKYO AFTER DARK');
      expect(reels[2].audioLabel, 'Midnight walks · Original audio');
      expect(reels[2].ctaLabel, 'Follow');
      expect(reels[2].likesCount, '24.2K');
      expect(reels[2].commentsCount, '389');
      expect(reels[2].sharesCount, '2,106');
      expect(reels[2].showTabs, isTrue);

      // Reel 4: Find your rhythm (4:389)
      expect(reels[3].creatorName, 'nia.waves');
      expect(
        reels[3].caption,
        'One more wave before we go.\nMeet me where the light ends.',
      );
      expect(reels[3].location, 'ERICEIRA, PORTUGAL');
      expect(reels[3].audioLabel, 'Golden · Coastal sessions');
      expect(reels[3].ctaLabel, 'Follow');
      expect(reels[3].likesCount, '12.8K');
      expect(reels[3].commentsCount, '192');
      expect(reels[3].sharesCount, '883');
      expect(reels[3].showTabs, isTrue);

      // Reel 5: Made by hand (4:475)
      expect(reels[4].creatorName, 'noah.clay');
      expect(
        reels[4].caption,
        'Nothing rushed. Nothing identical.\nA little patience, made by hand.',
      );
      expect(reels[4].location, 'SOMETHING FROM NOTHING');
      expect(reels[4].audioLabel, 'Studio sounds · Original audio');
      expect(reels[4].ctaLabel, 'Follow');
      expect(reels[4].likesCount, '6,307');
      expect(reels[4].commentsCount, '84');
      expect(reels[4].sharesCount, '421');
      expect(reels[4].showTabs, isTrue);
    });
  });

  group('Reels UI Components Tests', () {
    testWidgets('ReelActionButtons renders engagement counts and toggles like',
        (WidgetTester tester) async {
      bool liked = false;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ReelActionButtons(
              likesCount: '18.6K',
              commentsCount: '248',
              sharesCount: '1,204',
              isLiked: liked,
              onLikeTap: () {
                liked = !liked;
              },
            ),
          ),
        ),
      );

      expect(find.text('18.6K'), findsOneWidget);
      expect(find.text('248'), findsOneWidget);
      expect(find.text('1,204'), findsOneWidget);
      expect(find.byIcon(Icons.favorite_border_rounded), findsOneWidget);
      // Three-dot More button must be removed (Change 4)
      expect(find.byIcon(Icons.more_horiz_rounded), findsNothing);

      await tester.tap(find.byIcon(Icons.favorite_border_rounded));
      expect(liked, isTrue);
    });

    testWidgets('ReelAudioButton renders and handles tap',
        (WidgetTester tester) async {
      bool muted = false;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: StatefulBuilder(
              builder: (BuildContext context, StateSetter setState) {
                return ReelAudioButton(
                  isMuted: muted,
                  onTap: () {
                    setState(() {
                      muted = !muted;
                    });
                  },
                );
              },
            ),
          ),
        ),
      );

      expect(find.byIcon(Icons.volume_up_rounded), findsOneWidget);
      await tester.tap(find.byType(ReelAudioButton));
      await tester.pumpAndSettle();
      expect(muted, isTrue);
      expect(find.byIcon(Icons.volume_off_rounded), findsOneWidget);
    });

    testWidgets('ReelCreatorInfo renders creator details, caption and CTA',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: ReelCreatorInfo(
              creatorName: 'ella.roams',
              creatorAvatar: 'assets/shop/shots/stories/ella_roams.png',
              caption: 'The kind of view that makes you forget to check your phone.',
              location: 'Glossary, Electonics',
              ctaLabel: 'View Business',
            ),
          ),
        ),
      );

      expect(find.text('ella.roams'), findsOneWidget);
      expect(find.text('Glossary, Electonics'), findsOneWidget);
      expect(find.text('View Business'), findsOneWidget);
      expect(
        find.text('The kind of view that makes you forget to check your phone.'),
        findsOneWidget,
      );
    });

    testWidgets('ReelOverlay renders overlay elements',
        (WidgetTester tester) async {
      final ReelModel reel = ReelsData.defaultReels[1]; // Slow mornings
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ReelOverlay(
              reel: reel,
              isMuted: false,
              onLikeTap: () {},
              onMuteTap: () {},
            ),
          ),
        ),
      );

      // "For you" and "Following" tabs must be removed (Change 1)
      expect(find.text('For you'), findsNothing);
      expect(find.text('Following'), findsNothing);
      expect(find.text('leo.brews'), findsOneWidget);
      expect(find.text('8,421'), findsOneWidget);
      expect(find.text('126'), findsOneWidget);
      expect(find.text('642'), findsOneWidget);
      expect(find.text('Morning ritual · leo.brews'), findsOneWidget);
      expect(find.byType(ReelAudioButton), findsOneWidget);
    });

    testWidgets('ShotsScreen integrates ReelsFeed',
        (WidgetTester tester) async {
      await tester.binding.setSurfaceSize(const Size(390, 844));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(
        const MaterialApp(
          home: ShotsScreen(
            isInShell: true,
            isActive: false, // inactive initially for headless test
          ),
        ),
      );
      await tester.pump();

      expect(find.byType(ShotsScreen), findsOneWidget);
      expect(find.byType(ReelsFeed), findsOneWidget);
    });
  });

  group('ReelsPlaybackController Logic Tests', () {
    test('initial state and index tracking', () {
      final ReelsPlaybackController controller = ReelsPlaybackController(
        reels: ReelsData.defaultReels,
      );

      expect(controller.currentIndex, 0);
      expect(controller.reels.length, 18);
      expect(controller.isScreenActive, isFalse);
      expect(controller.isAppInForeground, isTrue);
      expect(controller.isMuted, isFalse);
      expect(controller.manuallyPaused, isFalse);

      controller.dispose();
    });

    test('toggling like updates state cleanly', () {
      final ReelsPlaybackController controller = ReelsPlaybackController(
        reels: ReelsData.defaultReels,
      );

      expect(controller.reels[0].isLiked, isFalse);
      controller.toggleLike(0);
      expect(controller.reels[0].isLiked, isTrue);
      controller.toggleLike(0);
      expect(controller.reels[0].isLiked, isFalse);

      controller.dispose();
    });

    test('toggling mute updates isMuted state', () async {
      final ReelsPlaybackController controller = ReelsPlaybackController(
        reels: ReelsData.defaultReels,
      );

      expect(controller.isMuted, isFalse);
      await controller.toggleMute();
      expect(controller.isMuted, isTrue);
      await controller.toggleMute();
      expect(controller.isMuted, isFalse);

      controller.dispose();
    });

    test('screen visibility and lifecycle state tracking', () async {
      final ReelsPlaybackController controller = ReelsPlaybackController(
        reels: ReelsData.defaultReels,
      );

      await controller.onScreenVisibilityChanged(true);
      expect(controller.isScreenActive, isTrue);

      await controller.onAppLifecycleChanged(false);
      expect(controller.isAppInForeground, isFalse);

      await controller.onAppLifecycleChanged(true);
      expect(controller.isAppInForeground, isTrue);

      await controller.onScreenVisibilityChanged(false);
      expect(controller.isScreenActive, isFalse);

      controller.dispose();
    });

    test('rapid page changes and index tracking', () async {
      final ReelsPlaybackController controller = ReelsPlaybackController(
        reels: ReelsData.defaultReels,
      );

      await controller.onScreenVisibilityChanged(true);
      expect(controller.currentIndex, 0);

      // Forward scroll
      await controller.onPageChanged(1);
      expect(controller.currentIndex, 1);

      await controller.onPageChanged(2);
      expect(controller.currentIndex, 2);

      // Backward scroll
      await controller.onPageChanged(1);
      expect(controller.currentIndex, 1);

      await controller.onPageChanged(0);
      expect(controller.currentIndex, 0);

      // Verify manuallyPaused is reset on reel switch
      expect(controller.manuallyPaused, isFalse);

      controller.dispose();
    });

    test('manual pause and resume behavior', () async {
      final ReelsPlaybackController controller = ReelsPlaybackController(
        reels: ReelsData.defaultReels,
      );

      await controller.onScreenVisibilityChanged(true);
      expect(controller.manuallyPaused, isFalse);

      // Switching pages resets manual pause
      await controller.onPageChanged(1);
      expect(controller.manuallyPaused, isFalse);

      // Backgrounding and returning preserves screen active state
      await controller.onAppLifecycleChanged(false);
      expect(controller.isAppInForeground, isFalse);
      await controller.onAppLifecycleChanged(true);
      expect(controller.isAppInForeground, isTrue);

      controller.dispose();
    });
  });
}
