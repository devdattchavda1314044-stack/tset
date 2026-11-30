import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../shared/widgets/skeleton_loading/skeleton_loading.dart';
import '../../skeletons/shop_skeletons.dart';

import 'controllers/story_viewer_controller.dart';
import 'data/story_viewer_data.dart';
import 'models/story_slide_model.dart';
import 'widgets/story_media_content.dart';
import 'widgets/story_navigation_overlay.dart';
import 'widgets/story_progress_bar.dart';
import 'widgets/story_viewer_footer.dart';
import 'widgets/story_viewer_header.dart';

class StoryViewerScreen extends StatefulWidget {
  const StoryViewerScreen({
    super.key,
    required this.initialStoryUsername,
    this.initialSlideIndex = 0,
  });

  final String initialStoryUsername;
  final int initialSlideIndex;

  @override
  State<StoryViewerScreen> createState() => _StoryViewerScreenState();
}

class _StoryViewerScreenState extends State<StoryViewerScreen>
    with TickerProviderStateMixin {
  StoryViewerController? _controller;
  late List<StorySlideModel> _slides;

  @override
  void initState() {
    super.initState();
    _slides = StoryViewerData.getSlidesForCreator(widget.initialStoryUsername);

    if (_slides.isEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          Navigator.of(context).pop();
        }
      });
      return;
    }

    _controller = StoryViewerController(
      slides: _slides,
      initialSlideIndex: widget.initialSlideIndex,
    );

    _controller!.initialize(this);
    _controller!.addListener(_onControllerUpdate);

    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  }

  Timer? _closeTimer;
  bool _isClosing = false;

  void _onControllerUpdate() {
    if (!mounted || _controller == null) return;
    final Animation<double>? anim = _controller!.progressAnimation;
    if (_controller!.isLastSlide &&
        (anim?.status == AnimationStatus.completed ||
            (anim?.value ?? 0.0) >= 0.99)) {
      _closeTimer?.cancel();
      _closeTimer = Timer(const Duration(milliseconds: 300), () {
        if (mounted) {
          _closeStoryViewer();
        }
      });
    }
  }

  void _closeStoryViewer() {
    if (_isClosing || !mounted) return;
    _isClosing = true;
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.manual,
      overlays: SystemUiOverlay.values,
    );
    Navigator.of(context).pop();
  }

  @override
  void dispose() {
    _closeTimer?.cancel();
    _controller?.removeListener(_onControllerUpdate);
    _controller?.dispose();
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.manual,
      overlays: SystemUiOverlay.values,
    );
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_slides.isEmpty) {
      return const StoryViewerSkeleton();
    }

    return ScreenSkeletonGate(
      skeleton: const StoryViewerSkeleton(),
      child: PopScope(
      canPop: true,
      onPopInvokedWithResult: (bool didPop, dynamic result) {
        if (didPop) {
          SystemChrome.setEnabledSystemUIMode(
            SystemUiMode.manual,
            overlays: SystemUiOverlay.values,
          );
        }
      },
      child: Scaffold(
        backgroundColor: Colors.black,
        body: ValueListenableBuilder<int>(
            valueListenable: _controller!.uiSlideIndex,
            builder: (BuildContext context, int slideIndex, Widget? child) {
              final StorySlideModel currentSlide = _controller!.currentSlide;

              return Stack(
                fit: StackFit.expand,
                children: <Widget>[
                  Positioned.fill(
                    child: StoryMediaContent(slide: currentSlide),
                  ),
                  Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      height: 220.0,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: <Color>[
                            Color(0x8C000000),
                            Color(0x00000000),
                          ],
                        ),
                      ),
                    ),
                  ),
                  StoryViewerFooter(
                    location: currentSlide.location,
                    caption: currentSlide.caption,
                    ctaLabel: currentSlide.ctaLabel,
                    creatorUsername:
                        currentSlide.footerCreatorUsername ?? 'ella.roams',
                    creatorAvatar: currentSlide.footerCreatorAvatar ??
                        'assets/shop/shots/story_viewer/images/ella_roams_creator.png',
                  ),
                  Positioned(
                    top: 49.0,
                    left: 0,
                    right: 0,
                    // Only the progress bar needs the animation ticker.
                    child: AnimatedBuilder(
                      animation: _controller!.progressAnimation!,
                      builder: (BuildContext context, Widget? child) {
                        return StoryProgressBar(
                          segmentCount: _controller!.totalSlides,
                          currentSegment: _controller!.currentSlideIndex,
                          progressAnimation: _controller!.progressAnimation,
                        );
                      },
                    ),
                  ),
                  Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    child: StoryViewerHeader(
                      username: currentSlide.creatorUsername,
                      avatarAsset: currentSlide.creatorAvatar,
                      timestamp: '2h',
                      onClose: _closeStoryViewer,
                    ),
                  ),
                  Positioned.fill(
                    top: 110.0,
                    bottom: 400.0,
                    child: StoryNavigationOverlay(
                      onTapLeft: () {
                        if (_controller!.isFirstSlide) {
                          return;
                        }
                        _controller!.goToPreviousSlide();
                      },
                      onTapRight: () {
                        if (_controller!.isLastSlide) {
                          _closeStoryViewer();
                        } else {
                          _controller!.goToNextSlide();
                        }
                      },
                      onLongPressStart: _controller!.pause,
                      onLongPressEnd: _controller!.resume,
                      onSwipeDown: _closeStoryViewer,
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
