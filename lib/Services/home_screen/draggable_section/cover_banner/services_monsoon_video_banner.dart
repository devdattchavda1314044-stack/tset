import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:video_player/video_player.dart';

/// Compact, full-width promotional video banner for the Services home sheet.
///
/// The banner sits after the Trending Categories section and keeps the same
/// 4:1 footprint as the cover artwork it replaces. A 16:9 source is cropped
/// with [BoxFit.cover] (never stretched), so the strip stays compact while
/// filling the available width without letterboxing.
///
/// Playback is driven by visibility rather than build: the controller is
/// created once, loops natively and is paused while the banner is outside the
/// sheet viewport, the Services route is covered, or the app is in the
/// background. No playback controls are rendered.
class ServicesMonsoonVideoBanner extends StatefulWidget {
  const ServicesMonsoonVideoBanner({
    super.key,
    required this.scrollController,
    this.sheetController,
  });

  /// 4:1 compact banner, matching the removed cover artwork.
  static const double aspectRatio = 4.0;

  static const String asset =
      'assets/services/draggable_section/cover_banner/services_monsoon_video_banner.mp4';

  /// First frame of [asset], cropped to 4:1. It fills the banner until the
  /// local video is ready, preventing a blank or flickering strip.
  static const String posterAsset =
      'assets/services/draggable_section/cover_banner/services_monsoon_video_banner_poster.png';

  static const Color _placeholderColor = Color(0xFF8CC4E2);

  /// Scroll position of the sheet's list. Used to detect when the banner
  /// enters or leaves the visible viewport.
  final ScrollController scrollController;

  /// Size controller of the draggable sheet. Expanding or collapsing the sheet
  /// changes how much of the list is visible without scrolling, so it also
  /// triggers a visibility check. Optional so the banner can be embedded
  /// outside a draggable sheet (for example in widget tests).
  final DraggableScrollableController? sheetController;

  @override
  State<ServicesMonsoonVideoBanner> createState() =>
      _ServicesMonsoonVideoBannerState();
}

class _ServicesMonsoonVideoBannerState extends State<ServicesMonsoonVideoBanner>
    with
        WidgetsBindingObserver,
        AutomaticKeepAliveClientMixin<ServicesMonsoonVideoBanner> {
  VideoPlayerController? _controller;
  bool _isInitialized = false;
  bool _hasError = false;
  bool _isVisible = false;
  bool _isRouteCurrent = true;
  bool _isAppActive = true;
  bool _isDisposed = false;
  bool _evaluationScheduled = false;

  /// Keeps the controller alive while the banner is scrolled away, so playback
  /// pauses and resumes instead of re-initializing the video each visit.
  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    final AppLifecycleState? lifecycle = WidgetsBinding.instance.lifecycleState;
    // `inactive` still means the app is on screen (focus loss, a transient
    // system overlay), so only paused/hidden/detached stop playback.
    _isAppActive =
        lifecycle == null ||
        (lifecycle != AppLifecycleState.paused &&
            lifecycle != AppLifecycleState.hidden &&
            lifecycle != AppLifecycleState.detached);

    widget.scrollController.addListener(_scheduleEvaluation);
    widget.sheetController?.addListener(_scheduleEvaluation);
    _scheduleEvaluation();
    _initializeController();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Re-evaluated whenever this route stops being the top-most one (for
    // example when search or profile is pushed above Services).
    _isRouteCurrent = ModalRoute.of(context)?.isCurrent ?? true;
    _applyPlaybackState();
    _scheduleEvaluation();
  }

  @override
  void didUpdateWidget(covariant ServicesMonsoonVideoBanner oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.scrollController, widget.scrollController)) {
      oldWidget.scrollController.removeListener(_scheduleEvaluation);
      widget.scrollController.addListener(_scheduleEvaluation);
    }
    if (!identical(oldWidget.sheetController, widget.sheetController)) {
      oldWidget.sheetController?.removeListener(_scheduleEvaluation);
      widget.sheetController?.addListener(_scheduleEvaluation);
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final bool active =
        state != AppLifecycleState.paused &&
        state != AppLifecycleState.hidden &&
        state != AppLifecycleState.detached;
    if (_isAppActive == active) return;
    _isAppActive = active;
    _applyPlaybackState();
    if (active) {
      _scheduleEvaluation();
    }
  }

  Future<void> _initializeController() async {
    final VideoPlayerController controller = VideoPlayerController.asset(
      ServicesMonsoonVideoBanner.asset,
      // The banner is always muted, so it never needs to take audio focus
      // from music or the reels player.
      videoPlayerOptions: VideoPlayerOptions(mixWithOthers: true),
    );
    _controller = controller;

    try {
      await controller.initialize();
      if (!mounted || _isDisposed) {
        await controller.dispose();
        return;
      }
      await controller.setLooping(true);
      await controller.setVolume(0);
      if (!mounted || _isDisposed) return;

      setState(() => _isInitialized = true);

      // The controller usually finishes initializing after the banner has
      // already become visible. Re-measure and apply playback explicitly,
      // otherwise the unchanged visibility flag would skip the first play().
      _scheduleEvaluation();
    } catch (error) {
      debugPrint('ServicesMonsoonVideoBanner failed to initialize: $error');
      if (identical(_controller, controller)) {
        _controller = null;
      }
      await controller.dispose();
      if (!mounted || _isDisposed) return;
      setState(() => _hasError = true);
    }
  }

  /// Coalesces scroll and sheet-resize callbacks into one post-frame check.
  ///
  /// Measuring after the frame guarantees the viewport has already been laid
  /// out for the new scroll offset or sheet extent, and at most one check runs
  /// per frame no matter how many notifications arrive.
  void _scheduleEvaluation() {
    if (_evaluationScheduled || _isDisposed) return;
    _evaluationScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _evaluationScheduled = false;
      if (!mounted || _isDisposed) return;
      _evaluateVisibility();
      _applyPlaybackState();
    });
  }

  /// Checks whether any part of the banner intersects the sheet's viewport.
  ///
  /// The intersection is computed in the viewport's own coordinate space,
  /// which already accounts for every scroll offset and for the sheet clip.
  void _evaluateVisibility() {
    if (!mounted || _isDisposed) return;

    final RenderObject? renderObject = context.findRenderObject();
    if (renderObject is! RenderBox ||
        !renderObject.attached ||
        !renderObject.hasSize) {
      _setVisible(false);
      return;
    }

    final RenderObject? viewport = RenderAbstractViewport.maybeOf(renderObject);
    if (viewport is! RenderBox || !viewport.attached || !viewport.hasSize) {
      _setVisible(false);
      return;
    }

    // Kept-alive children outside the cache extent are detached from the
    // viewport's render tree; they are not on screen and cannot be measured
    // against it until they are attached again.
    if (!_isDescendantOf(renderObject, viewport)) {
      _setVisible(false);
      return;
    }

    final Rect bannerRect = MatrixUtils.transformRect(
      renderObject.getTransformTo(viewport),
      Offset.zero & renderObject.size,
    );
    final Rect viewportRect = Offset.zero & viewport.size;
    _setVisible(bannerRect.overlaps(viewportRect));
  }

  void _setVisible(bool visible) {
    if (visible == _isVisible) return;
    _isVisible = visible;
  }

  bool _isDescendantOf(RenderObject child, RenderObject ancestor) {
    RenderObject? current = child.parent;
    while (current != null) {
      if (identical(current, ancestor)) return true;
      current = current.parent;
    }
    return false;
  }

  /// Applies the combined visibility, route and lifecycle state.
  ///
  /// Play/pause calls do not trigger [setState], so scrolling and sheet drags
  /// never rebuild the banner or its siblings.
  Future<void> _applyPlaybackState() async {
    final VideoPlayerController? controller = _controller;
    if (controller == null || !_isInitialized || _isDisposed) return;

    final bool shouldPlay = _isVisible && _isRouteCurrent && _isAppActive;
    try {
      if (shouldPlay) {
        if (!controller.value.isPlaying) {
          await controller.play();
        }
      } else if (controller.value.isPlaying) {
        await controller.pause();
      }
    } catch (error) {
      debugPrint('ServicesMonsoonVideoBanner playback error: $error');
    }
  }

  @override
  void dispose() {
    _isDisposed = true;
    WidgetsBinding.instance.removeObserver(this);
    widget.scrollController.removeListener(_scheduleEvaluation);
    widget.sheetController?.removeListener(_scheduleEvaluation);
    _controller?.dispose();
    _controller = null;
    super.dispose();
  }

  Widget _buildPoster() {
    return ColoredBox(
      color: ServicesMonsoonVideoBanner._placeholderColor,
      child: Image.asset(
        ServicesMonsoonVideoBanner.posterAsset,
        width: double.infinity,
        height: double.infinity,
        fit: BoxFit.cover,
        alignment: Alignment.center,
        filterQuality: FilterQuality.medium,
        gaplessPlayback: true,
        excludeFromSemantics: true,
      ),
    );
  }

  Widget _buildVideo(VideoPlayerController controller) {
    final Size videoSize = controller.value.size;
    if (videoSize.isEmpty) return const SizedBox.shrink();

    // [BoxFit.cover] scales the 16:9 source up to the full width and crops the
    // excess height symmetrically. The video keeps its aspect ratio, so there
    // is no stretching, distortion or letterboxing.
    return FittedBox(
      fit: BoxFit.cover,
      alignment: Alignment.center,
      clipBehavior: Clip.hardEdge,
      child: SizedBox(
        width: videoSize.width,
        height: videoSize.height,
        child: VideoPlayer(controller),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final VideoPlayerController? controller = _controller;
    final bool showVideo = _isInitialized && !_hasError && controller != null;

    return RepaintBoundary(
      child: Semantics(
        image: true,
        label: 'Monsoon Special promotional video',
        child: AspectRatio(
          aspectRatio: ServicesMonsoonVideoBanner.aspectRatio,
          child: ClipRect(
            child: Stack(
              fit: StackFit.expand,
              children: <Widget>[
                if (!showVideo) _buildPoster(),
                if (showVideo) _buildVideo(controller),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
