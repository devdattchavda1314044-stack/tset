import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

import 'skeleton_shimmer.dart';
import 'skeleton_tokens.dart';

/// Shows a screen-specific skeleton while [isLoading] is true.
///
/// Enforces [SkeletonTokens.minVisibleDuration] so refresh/load flashes are
/// still visible when data resolves immediately. The min-duration clock starts
/// after the first non-zero layout frame. The shimmer controller exists only
/// while the skeleton is visible.
class SkeletonGate extends StatefulWidget {
  const SkeletonGate({
    super.key,
    required this.isLoading,
    required this.skeleton,
    required this.child,
    this.minVisibleDuration,
  });

  final bool isLoading;
  final Widget skeleton;
  final Widget child;
  final Duration? minVisibleDuration;

  @override
  State<SkeletonGate> createState() => _SkeletonGateState();
}

class _SkeletonGateState extends State<SkeletonGate> {
  bool _showing = false;
  DateTime? _shownAt;
  Timer? _minTimer;
  int _generation = 0;

  Duration get _minDuration =>
      widget.minVisibleDuration ?? SkeletonTokens.minVisibleDuration;

  @override
  void initState() {
    super.initState();
    if (widget.isLoading) {
      _arm(notify: false);
    }
  }

  @override
  void didUpdateWidget(covariant SkeletonGate oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!oldWidget.isLoading && widget.isLoading) {
      _arm(notify: true);
    } else if (oldWidget.isLoading && !widget.isLoading) {
      _scheduleRelease();
    }
  }

  @override
  void dispose() {
    _minTimer?.cancel();
    _minTimer = null;
    _generation++;
    super.dispose();
  }

  void _arm({required bool notify}) {
    _minTimer?.cancel();
    _minTimer = null;
    _generation++;
    final int generation = _generation;
    _shownAt = null;

    if (!_showing) {
      if (notify && mounted) {
        setState(() {
          _showing = true;
        });
      } else {
        _showing = true;
      }
    }

    _waitForVisibleFrame(generation);
  }

  void _waitForVisibleFrame(int generation) {
    void tryStartClock() {
      if (!mounted || generation != _generation) return;

      final Size size = MediaQuery.sizeOf(context);
      if (size.width <= 0 || size.height <= 0) {
        SchedulerBinding.instance.addPostFrameCallback((_) => tryStartClock());
        return;
      }

      if (_shownAt != null) return;
      _shownAt = DateTime.now();
      _minTimer = Timer(_minDuration, () {
        if (!mounted || generation != _generation) return;
        _scheduleRelease();
      });
    }

    SchedulerBinding.instance.addPostFrameCallback((_) => tryStartClock());
  }

  void _scheduleRelease() {
    if (!mounted) return;
    if (widget.isLoading) return;

    final DateTime? shownAt = _shownAt;
    if (shownAt == null) {
      return;
    }

    final Duration remaining =
        _minDuration - DateTime.now().difference(shownAt);
    if (remaining > Duration.zero) {
      _minTimer?.cancel();
      final int generation = _generation;
      _minTimer = Timer(remaining, () {
        if (!mounted || generation != _generation) return;
        _scheduleRelease();
      });
      return;
    }

    _minTimer?.cancel();
    _minTimer = null;
    if (_showing) {
      setState(() {
        _showing = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool loading = _showing || widget.isLoading;
    if (!loading) return widget.child;
    return SkeletonShimmerScope(
      child: SkeletonSwitcher(
        isLoading: true,
        skeleton: widget.skeleton,
        child: widget.child,
      ),
    );
  }
}

/// Swaps between a screen-specific skeleton and the real content.
class SkeletonSwitcher extends StatelessWidget {
  const SkeletonSwitcher({
    super.key,
    required this.isLoading,
    required this.skeleton,
    required this.child,
    this.error,
    this.onRetry,
    this.isEmpty = false,
    this.empty,
  });

  final bool isLoading;
  final Widget skeleton;
  final Widget child;
  final Widget? error;
  final VoidCallback? onRetry;
  final bool isEmpty;
  final Widget? empty;

  @override
  Widget build(BuildContext context) {
    if (isLoading) return skeleton;
    if (error != null) return error!;
    if (isEmpty) return empty ?? const SizedBox.shrink();
    return child;
  }
}
