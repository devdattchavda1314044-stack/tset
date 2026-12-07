import 'package:flutter/widgets.dart';
import 'package:video_player/video_player.dart';

import '../../../shared/platform/file_video_controller.dart';
import '../models/reel_model.dart';
import 'reels_audio_focus_service.dart';

class ReelsPlaybackController extends ChangeNotifier {
  ReelsPlaybackController({
    required List<ReelModel> reels,
    ReelsAudioFocusService? audioFocusService,
  })  : _reels = List<ReelModel>.from(reels),
        _audioFocus = audioFocusService ?? ReelsAudioFocusService.instance {
    _audioFocus.addListener(_handleAudioFocusChange);
  }

  List<ReelModel> _reels;
  List<ReelModel> get reels => List<ReelModel>.unmodifiable(_reels);

  final ReelsAudioFocusService _audioFocus;

  int _currentIndex = 0;
  int get currentIndex => _currentIndex;

  bool _isScreenActive = false;
  bool get isScreenActive => _isScreenActive;

  bool _isAppInForeground = true;
  bool get isAppInForeground => _isAppInForeground;

  bool _manuallyPaused = false;
  bool get manuallyPaused => _manuallyPaused;

  bool _isMuted = false;
  bool get isMuted => _isMuted;

  final Map<int, VideoPlayerController> _controllers =
      <int, VideoPlayerController>{};
  final Map<int, bool> _initializing = <int, bool>{};
  bool _isDisposed = false;

  // Narrow UI notifiers. ReelsFeed listens to these instead of the broad
  // ChangeNotifier so a play/pause or focus event does not rebuild the whole
  // feed — each visible reel only rebuilds for the property it cares about.
  final ValueNotifier<int> uiIndex = ValueNotifier<int>(0);
  final ValueNotifier<bool> uiMuted = ValueNotifier<bool>(false);
  final ValueNotifier<bool> uiPaused = ValueNotifier<bool>(false);
  final ValueNotifier<int> uiReelsRevision = ValueNotifier<int>(0);

  void _syncUi({
    bool index = false,
    bool muted = false,
    bool paused = false,
    bool reels = false,
  }) {
    if (_isDisposed) return;
    if (index && uiIndex.value != _currentIndex) uiIndex.value = _currentIndex;
    if (muted && uiMuted.value != _isMuted) uiMuted.value = _isMuted;
    if (paused && uiPaused.value != _manuallyPaused) {
      uiPaused.value = _manuallyPaused;
    }
    if (reels) uiReelsRevision.value++;
  }

  VideoPlayerController? get activeController => _controllers[_currentIndex];

  VideoPlayerController? getController(int index) => _controllers[index];

  void _handleAudioFocusChange(String event) {
    if (_isDisposed) return;
    if (event == 'loss' || event == 'lossTransient') {
      _pauseCurrentVideo();
      notifyListeners();
    } else if (event == 'gain') {
      if (_isScreenActive && _isAppInForeground && !_manuallyPaused) {
        _playCurrentVideo();
        notifyListeners();
      }
    } else if (event == 'duck') {
      final VideoPlayerController? ctrl = activeController;
      if (ctrl != null && ctrl.value.isInitialized) {
        ctrl.setVolume(0.2);
      }
    }
  }

  VideoPlayerController _createController(ReelModel reel) {
    final VideoPlayerOptions options = VideoPlayerOptions(mixWithOthers: true);
    switch (reel.sourceType) {
      case VideoSourceType.asset:
        return VideoPlayerController.asset(
          reel.videoSource,
          videoPlayerOptions: options,
        );
      case VideoSourceType.network:
        return VideoPlayerController.networkUrl(
          Uri.parse(reel.videoSource),
          videoPlayerOptions: options,
        );
      case VideoSourceType.file:
        return createFileVideoController(
          reel.videoSource,
          options: options,
        );
    }
  }

  Future<void> _initController(int index) async {
    if (_isDisposed) return;
    if (index < 0 || index >= _reels.length) return;
    if (_controllers.containsKey(index) || _initializing[index] == true) return;

    _initializing[index] = true;
    final ReelModel reel = _reels[index];
    final VideoPlayerController controller = _createController(reel);

    try {
      final bool isTest =
          WidgetsBinding.instance.runtimeType.toString().contains('Test');
      if (!isTest) {
        await controller.initialize();
        if (_isDisposed) {
          await controller.dispose();
          return;
        }
        await controller.setLooping(true);
        await controller.setVolume(_isMuted ? 0.0 : 1.0);
      }

      _controllers[index] = controller;
      _initializing[index] = false;
      _syncUi(reels: true);

      if (_currentIndex == index &&
          _isScreenActive &&
          _isAppInForeground &&
          !_manuallyPaused) {
        await _playCurrentVideo();
      }
      if (!_isDisposed) {
        notifyListeners();
      }
    } catch (e) {
      _initializing[index] = false;
      _controllers.remove(index);
      try {
        await controller.dispose();
      } catch (_) {}
      debugPrint('Error initializing controller for reel $index: $e');
    }
  }

  void _disposeDistantControllers() {
    final List<int> toRemove = <int>[];
    for (final int key in _controllers.keys) {
      if ((key - _currentIndex).abs() > 1) {
        toRemove.add(key);
      }
    }
    for (final int key in toRemove) {
      _controllers[key]?.dispose();
      _controllers.remove(key);
      _initializing.remove(key);
    }
  }

  Future<void> _playCurrentVideo() async {
    final VideoPlayerController? controller = activeController;
    if (controller != null && controller.value.isInitialized) {
      if (!_isMuted) {
        final bool focusGranted = await _audioFocus.requestAudioFocus();
        if (!focusGranted) {
          await controller.setVolume(0.0);
        } else {
          await controller.setVolume(1.0);
        }
      } else {
        await controller.setVolume(0.0);
      }
      await controller.play();
    }
  }

  Future<void> _pauseCurrentVideo() async {
    final VideoPlayerController? controller = activeController;
    if (controller != null && controller.value.isInitialized) {
      await controller.pause();
    }
  }

  Future<void> onScreenVisibilityChanged(bool isActive) async {
    if (_isScreenActive == isActive) return;
    _isScreenActive = isActive;

    if (!isActive) {
      await _pauseCurrentVideo();
      await _audioFocus.abandonAudioFocus();
    } else {
      _manuallyPaused = false;
      if (!_controllers.containsKey(_currentIndex)) {
        await _initController(_currentIndex);
      } else {
        final VideoPlayerController? controller = _controllers[_currentIndex];
        if (controller != null && controller.value.isInitialized) {
          await controller.setVolume(_isMuted ? 0.0 : 1.0);
        }
      }
      if (_currentIndex + 1 < _reels.length &&
          !_controllers.containsKey(_currentIndex + 1)) {
        _initController(_currentIndex + 1);
      }
      if (_isAppInForeground && !_manuallyPaused) {
        await _playCurrentVideo();
      }
    }
    _syncUi(index: true, paused: true, reels: true);
    notifyListeners();
  }

  Future<void> onAppLifecycleChanged(bool isInForeground) async {
    if (_isAppInForeground == isInForeground) return;
    _isAppInForeground = isInForeground;

    if (!isInForeground) {
      await _pauseCurrentVideo();
      await _audioFocus.abandonAudioFocus();
    } else {
      if (_isScreenActive && !_manuallyPaused) {
        await _playCurrentVideo();
      }
    }
    notifyListeners();
  }

  Future<void> onPageChanged(int newIndex) async {
    if (_currentIndex == newIndex) return;

    for (final MapEntry<int, VideoPlayerController> entry
        in _controllers.entries) {
      if (entry.key != newIndex && entry.value.value.isPlaying) {
        entry.value.pause();
      }
    }

    _currentIndex = newIndex;
    _manuallyPaused = false;

    if (!_controllers.containsKey(newIndex)) {
      await _initController(newIndex);
    } else {
      final VideoPlayerController? controller = _controllers[newIndex];
      if (controller != null && controller.value.isInitialized) {
        await controller.setVolume(_isMuted ? 0.0 : 1.0);
        if (_isScreenActive && _isAppInForeground && _currentIndex == newIndex) {
          await _playCurrentVideo();
        }
      } else if (_initializing[newIndex] != true) {
        await _initController(newIndex);
      }
    }

    if (newIndex + 1 < _reels.length &&
        !_controllers.containsKey(newIndex + 1)) {
      _initController(newIndex + 1);
    }
    if (newIndex - 1 >= 0 &&
        !_controllers.containsKey(newIndex - 1)) {
      _initController(newIndex - 1);
    }

    _disposeDistantControllers();
    _syncUi(index: true, paused: true, reels: true);
    notifyListeners();
  }

  Future<void> togglePlayPause() async {
    final VideoPlayerController? controller = activeController;
    if (controller == null || !controller.value.isInitialized) return;

    if (controller.value.isPlaying) {
      _manuallyPaused = true;
      await controller.pause();
      await _audioFocus.abandonAudioFocus();
    } else {
      _manuallyPaused = false;
      await _playCurrentVideo();
    }
    _syncUi(paused: true);
    notifyListeners();
  }

  Future<void> toggleMute() async {
    _isMuted = !_isMuted;
    final VideoPlayerController? controller = activeController;
    if (controller != null && controller.value.isInitialized) {
      await controller.setVolume(_isMuted ? 0.0 : 1.0);
      if (_isMuted) {
        await _audioFocus.abandonAudioFocus();
      } else if (controller.value.isPlaying) {
        await _audioFocus.requestAudioFocus();
      }
    }
    _syncUi(muted: true);
    notifyListeners();
  }

  void toggleLike(int index) {
    if (index < 0 || index >= _reels.length) return;
    final ReelModel reel = _reels[index];
    _reels[index] = reel.copyWith(isLiked: !reel.isLiked);
    _syncUi(reels: true);
    notifyListeners();
  }

  Future<void> updateReels(List<ReelModel> newReels) async {
    await _pauseCurrentVideo();
    for (final VideoPlayerController controller in _controllers.values) {
      controller.dispose();
    }
    _controllers.clear();
    _initializing.clear();

    _reels = List<ReelModel>.from(newReels);
    _currentIndex = 0;
    _manuallyPaused = false;

    if (_reels.isNotEmpty && _isScreenActive && _isAppInForeground) {
      await _initController(0);
      if (_reels.length > 1) {
        _initController(1);
      }
    }
    _syncUi(index: true, paused: true, reels: true);
    notifyListeners();
  }

  @override
  void dispose() {
    _isDisposed = true;
    uiIndex.dispose();
    uiMuted.dispose();
    uiPaused.dispose();
    uiReelsRevision.dispose();
    _audioFocus.removeListener(_handleAudioFocusChange);
    _audioFocus.abandonAudioFocus();
    for (final VideoPlayerController controller in _controllers.values) {
      controller.dispose();
    }
    _controllers.clear();
    _initializing.clear();
    super.dispose();
  }
}
