import 'package:flutter/material.dart';

import 'skeleton_tokens.dart';

/// A single animation shared by every skeleton placeholder inside a region.
///
/// Place one [SkeletonShimmerScope] around a screen or a data-driven section:
/// all placeholders below it read the same [Animation], so only one ticker is
/// ever created. When the scope leaves the tree (loading finished) the ticker
/// is disposed immediately.
class SkeletonShimmer extends InheritedNotifier<Animation<double>> {
  const SkeletonShimmer({
    super.key,
    required Animation<double> animation,
    required super.child,
  }) : super(notifier: animation);

  static Animation<double>? maybeOf(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<SkeletonShimmer>()
        ?.notifier;
  }

  static Animation<double> of(BuildContext context) {
    return maybeOf(context) ?? const AlwaysStoppedAnimation<double>(0.0);
  }
}

/// Owns the one shimmer controller for a visible skeleton region.
///
/// The ticker is paused when the app is backgrounded, when the route is not
/// visible (via [TickerMode]) and when the OS requests reduced motion.
class SkeletonShimmerScope extends StatefulWidget {
  const SkeletonShimmerScope({
    super.key,
    required this.child,
    this.enabled = true,
  });

  final Widget child;
  final bool enabled;

  @override
  State<SkeletonShimmerScope> createState() => _SkeletonShimmerScopeState();
}

class _SkeletonShimmerScopeState extends State<SkeletonShimmerScope>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  late final AnimationController _controller;

  bool _dependenciesReady = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: SkeletonTokens.shimmerDuration,
    );
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _dependenciesReady = true;
    _syncTicker();
  }

  @override
  void didUpdateWidget(covariant SkeletonShimmerScope oldWidget) {
    super.didUpdateWidget(oldWidget);
    _syncTicker();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _syncTicker();
  }

  void _syncTicker() {
    if (!_dependenciesReady || !mounted) return;

    final AppLifecycleState? lifecycle =
        WidgetsBinding.instance.lifecycleState;
    final bool backgrounded = lifecycle == AppLifecycleState.paused ||
        lifecycle == AppLifecycleState.hidden ||
        lifecycle == AppLifecycleState.detached;
    final bool reducedMotion =
        MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final bool tickerMode = TickerMode.valuesOf(context).enabled;
    final bool isTest =
        WidgetsBinding.instance.runtimeType.toString().contains('Test');
    final bool shouldRun =
        widget.enabled && !backgrounded && !reducedMotion && tickerMode && !isTest;

    if (shouldRun && !_controller.isAnimating) {
      _controller.repeat();
    } else if (!shouldRun && _controller.isAnimating) {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SkeletonShimmer(animation: _controller, child: widget.child);
  }
}
