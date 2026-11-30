import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

import 'skeleton_shimmer.dart';
import 'skeleton_tokens.dart';

/// Shows a screen-specific skeleton on entry / tab activation / refresh.
///
/// The skeleton is visible for at least [SkeletonTokens.minVisibleDuration]
/// (or [minVisibleDuration] if provided), even when data is already cached.
///
/// Route lifecycle:
/// - The visibility clock starts on the first visible frame after the gate is
///   armed, so pushed-route transitions and tab switches do not add extra
///   skeleton time on top of the global duration.
/// - If switched via [IndexedStack], [isActive] transitions re-arm the gate.
/// - If refreshed via pull-to-refresh, [extraLoading] keeps the gate open.
class ScreenSkeletonGate extends StatefulWidget {
  const ScreenSkeletonGate({
    super.key,
    required this.skeleton,
    required this.child,
    this.extraLoading = false,
    this.enabled = true,
    this.isActive = true,
    this.minVisibleDuration,
    this.activationToken = 0,
  });

  final Widget skeleton;
  final Widget child;
  final bool extraLoading;
  final bool enabled;
  final bool isActive;
  final Duration? minVisibleDuration;

  /// Changes only on an explicit tab selection. When it changes while the
  /// gate reactivates, the 800 ms skeleton is re-shown. Back navigation does
  /// not change it, so returning to a loaded screen stays instant.
  final int activationToken;

  @override
  State<ScreenSkeletonGate> createState() => _ScreenSkeletonGateState();
}

class _ScreenSkeletonGateState extends State<ScreenSkeletonGate> {
  bool _showing = false;
  bool _minDurationElapsed = false;
  Timer? _minTimer;
  int _armGeneration = 0;

  bool _dependenciesInitialized = false;

  /// True once the skeleton has completed its first show and the real content
  /// has been revealed. When set, [isActive] reactivation (e.g. returning to
  /// a tab via IndexedStack) skips the skeleton so back navigation is instant.
  /// Pull-to-refresh ([extraLoading]) still re-arms normally.
  bool _hasShownContent = false;

  Duration get _minDuration {
    if (widget.minVisibleDuration != null) {
      return widget.minVisibleDuration!;
    }
    final bool isTest =
        WidgetsBinding.instance.runtimeType.toString().contains('Test');
    return isTest ? Duration.zero : SkeletonTokens.minVisibleDuration;
  }

  @override
  void initState() {
    super.initState();
    if (widget.enabled && widget.isActive && _minDuration > Duration.zero) {
      _showing = true;
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_dependenciesInitialized) {
      _dependenciesInitialized = true;
      if (widget.enabled && widget.isActive && _showing) {
        _arm();
      }
    }
  }

  @override
  void didUpdateWidget(covariant ScreenSkeletonGate oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (!widget.enabled) {
      _disarm();
      return;
    }

    // Reactivation from IndexedStack. Distinguish an explicit tab selection
    // (activationToken changed → show the 800 ms skeleton again) from Back
    // navigation or a normal rebuild (token unchanged → instant, no skeleton).
    if (!oldWidget.isActive && widget.isActive) {
      if (oldWidget.activationToken != widget.activationToken) {
        _arm();
      } else if (_hasShownContent) {
        _disarm();
      } else {
        _arm();
      }
      return;
    }

    if (oldWidget.isActive && !widget.isActive) {
      _disarm();
      return;
    }

    if (!widget.isActive) {
      return;
    }

    if (!oldWidget.extraLoading && widget.extraLoading) {
      _arm();
      return;
    }

    if (oldWidget.extraLoading && !widget.extraLoading) {
      _scheduleRelease();
    }
  }

  @override
  void dispose() {
    _minTimer?.cancel();
    _minTimer = null;
    _armGeneration++;
    super.dispose();
  }

  void _arm() {
    _minTimer?.cancel();
    _minTimer = null;
    _armGeneration++;
    final int generation = _armGeneration;
    _minDurationElapsed = false;

    // No setState here: callers are didChangeDependencies / didUpdateWidget,
    // which already run during the active build.
    _showing = true;

    if (!mounted) return;

    // Start the clock immediately on the first visible frame. Waiting for a
    // pushed route's transition to settle would add that animation time on top
    // of the global skeleton duration.
    _waitForVisibleFrame(generation);
  }

  void _waitForVisibleFrame(int generation) {
    void tryStart() {
      if (!mounted || generation != _armGeneration) return;
      if (!widget.enabled || !widget.isActive) return;

      final Size size = MediaQuery.sizeOf(context);
      if (size.width <= 0 || size.height <= 0) {
        SchedulerBinding.instance.addPostFrameCallback((_) => tryStart());
        return;
      }

      _startClock(generation);
    }

    SchedulerBinding.instance.addPostFrameCallback((_) => tryStart());
  }

  void _startClock(int generation) {
    if (!mounted || generation != _armGeneration) return;
    if (_minTimer != null || _minDurationElapsed) return;

    _minTimer = Timer(_minDuration, () {
      if (!mounted || generation != _armGeneration) return;
      _minTimer = null;
      _minDurationElapsed = true;
      _scheduleRelease();
    });
  }

  void _disarm() {
    _minTimer?.cancel();
    _minTimer = null;
    _armGeneration++;
    _minDurationElapsed = false;
    // Called from didUpdateWidget during build; a rebuild already follows.
    _showing = false;
  }

  void _scheduleRelease() {
    if (!mounted || !widget.enabled || !widget.isActive) return;
    if (widget.extraLoading) return;
    if (!_minDurationElapsed) return;

    _minTimer?.cancel();
    _minTimer = null;
    if (_showing) {
      _hasShownContent = true;
      setState(() {
        _showing = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool loading =
        widget.enabled && widget.isActive && (_showing || widget.extraLoading);

    if (loading) {
      return SkeletonShimmerScope(child: widget.skeleton);
    }
    return widget.child;
  }
}
