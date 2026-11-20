import 'package:flutter/services.dart';

typedef AudioFocusCallback = void Function(String event);

class ReelsAudioFocusService {
  static const MethodChannel _channel =
      MethodChannel('com.udur.shots/audio_focus');

  static ReelsAudioFocusService? _instance;
  static ReelsAudioFocusService get instance =>
      _instance ??= ReelsAudioFocusService._();

  ReelsAudioFocusService._() {
    _channel.setMethodCallHandler(_handleNativeCall);
  }

  bool _hasFocus = false;
  bool get hasFocus => _hasFocus;

  final Set<AudioFocusCallback> _listeners = <AudioFocusCallback>{};

  void addListener(AudioFocusCallback callback) {
    _listeners.add(callback);
  }

  void removeListener(AudioFocusCallback callback) {
    _listeners.remove(callback);
  }

  Future<void> _handleNativeCall(MethodCall call) async {
    if (call.method == 'onAudioFocusChange') {
      final String event = call.arguments as String? ?? 'loss';
      if (event == 'gain') {
        _hasFocus = true;
      } else if (event == 'loss' || event == 'lossTransient') {
        _hasFocus = false;
      }
      for (final AudioFocusCallback callback in _listeners) {
        callback(event);
      }
    }
  }

  Future<bool> requestAudioFocus() async {
    try {
      final bool? result =
          await _channel.invokeMethod<bool>('requestAudioFocus');
      _hasFocus = result ?? false;
      return _hasFocus;
    } catch (_) {
      // In tests or non-Android environments, fallback gracefully
      _hasFocus = true;
      return true;
    }
  }

  Future<bool> abandonAudioFocus() async {
    try {
      final bool? result =
          await _channel.invokeMethod<bool>('abandonAudioFocus');
      _hasFocus = false;
      return result ?? true;
    } catch (_) {
      _hasFocus = false;
      return true;
    }
  }
}
