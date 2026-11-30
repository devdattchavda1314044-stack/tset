import 'dart:async';
import 'package:flutter/material.dart';
import '../models/story_slide_model.dart';

class StoryViewerController extends ChangeNotifier {
  StoryViewerController({
    required this.slides,
    this.initialSlideIndex = 0,
  })  : _currentSlideIndex = initialSlideIndex,
        _totalSlides = slides.length;

  final List<StorySlideModel> slides;
  final int initialSlideIndex;
  final int _totalSlides;

  int _currentSlideIndex = 0;
  bool _isPaused = false;
  bool _isDisposed = false;
  Timer? _progressTimer;
  AnimationController? _progressAnimationController;

  /// Fires only when the visible slide changes. StoryViewerScreen listens to
  /// this instead of the broad ChangeNotifier so pause/resume no longer
  /// rebuilds the whole story stack.
  final ValueNotifier<int> uiSlideIndex = ValueNotifier<int>(0);

  int get currentSlideIndex => _currentSlideIndex;
  bool get isPaused => _isPaused;
  bool get isFirstSlide => _currentSlideIndex == 0;
  bool get isLastSlide => _currentSlideIndex == _totalSlides - 1;
  int get totalSlides => _totalSlides;

  StorySlideModel get currentSlide => slides[_currentSlideIndex];

  void initialize(TickerProvider vsync) {
    if (_isDisposed) return;
    _createProgressController(vsync);
    _startSlide();
  }

  void _createProgressController(TickerProvider vsync) {
    _progressAnimationController?.dispose();
    _progressAnimationController = AnimationController(
      vsync: vsync,
      duration: currentSlide.duration,
    );

    _progressAnimationController!.addStatusListener((AnimationStatus status) {
      if (status == AnimationStatus.completed && !_isDisposed && !_isPaused) {
        _onSlideCompleted();
      }
    });
  }

  void _startSlide() {
    if (_isDisposed || _isPaused) return;
    _progressAnimationController?.forward(from: 0.0);
  }

  void _onSlideCompleted() {
    if (_isDisposed) return;
    if (isLastSlide) {
      notifyListeners();
      return;
    }
    goToNextSlide();
  }

  void goToNextSlide() {
    if (_isDisposed || isLastSlide) return;
    _isPaused = false;
    _currentSlideIndex++;
    if (!_isDisposed) uiSlideIndex.value = _currentSlideIndex;
    _resetProgress();
    notifyListeners();
  }

  void goToPreviousSlide() {
    if (_isDisposed || isFirstSlide) return;
    _isPaused = false;
    _currentSlideIndex--;
    if (!_isDisposed) uiSlideIndex.value = _currentSlideIndex;
    _resetProgress();
    notifyListeners();
  }

  void _resetProgress() {
    if (_isDisposed) return;
    _progressAnimationController?.stop();
    _progressAnimationController?.duration = currentSlide.duration;
    _startSlide();
  }

  void pause() {
    if (_isDisposed || _isPaused) return;
    _isPaused = true;
    _progressAnimationController?.stop();
    notifyListeners();
  }

  void resume() {
    if (_isDisposed || !_isPaused) return;
    _isPaused = false;
    _progressAnimationController?.forward();
    notifyListeners();
  }

  void togglePause() {
    if (_isPaused) {
      resume();
    } else {
      pause();
    }
  }

  Animation<double>? get progressAnimation => _progressAnimationController;

  @override
  void dispose() {
    _isDisposed = true;
    _progressTimer?.cancel();
    _progressAnimationController?.dispose();
    uiSlideIndex.dispose();
    super.dispose();
  }
}
