import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

import 'services_search_placeholder_text.dart';

/// Placeholder sequence shown by the Services header search textbox.
const List<String> kServicesAnimatedSearchPlaceholders = <String>[
  'Search "Milk"',
  'Search "Chocolate"',
  'Search "Mobile"',
  'Search "Shoes"',
  'Search "Ice Cream"',
  'Search "Gifts"',
  'Search "Vegetables"',
  'Search "Beauty Products"',
];

/// Lightweight, reusable animated placeholder for the Services header search
/// textbox, mirroring the Shop Category header implementation.
///
/// Only the text is animated: the current entry slides up and fades out while
/// the next one slides in from below. A single [AnimationController] drives
/// both transitions and a single [Timer.periodic] advances the sequence every
/// two seconds. Both are paused/cancelled whenever the host screen is hidden
/// (offstage, inactive in an [IndexedStack], behind another route, or while
/// the app is paused) and are disposed with the widget.
class ServicesAnimatedSearchPlaceholder extends StatefulWidget {
  const ServicesAnimatedSearchPlaceholder({
    super.key,
    this.enabled = true,
  });

  /// Whether the rotation clock is allowed to run. The actual text styling
  /// and layout are unaffected.
  final bool enabled;

  @override
  State<ServicesAnimatedSearchPlaceholder> createState() =>
      _ServicesAnimatedSearchPlaceholderState();
}

class _ServicesAnimatedSearchPlaceholderState
    extends State<ServicesAnimatedSearchPlaceholder>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  static const Duration _switchInterval = Duration(seconds: 2);
  static const Duration _slideDuration = Duration(milliseconds: 300);

  late final AnimationController _controller;
  late final Animation<double> _progress;
  late final Animation<Offset> _outgoingSlide;
  late final Animation<double> _outgoingFade;
  late final Animation<Offset> _incomingSlide;
  late final Animation<double> _incomingFade;

  Timer? _timer;
  int _from = 0;
  int _to = 1;
  bool _running = false;
  bool _routeIsCurrent = true;
  bool _tickerModeEnabled = true;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: _slideDuration,
    );
    _progress = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
    _outgoingSlide = Tween<Offset>(
      begin: Offset.zero,
      end: const Offset(0, -1),
    ).animate(_progress);
    _outgoingFade = Tween<double>(begin: 1, end: 0).animate(_progress);
    _incomingSlide = Tween<Offset>(
      begin: const Offset(0, 1),
      end: Offset.zero,
    ).animate(_progress);
    _incomingFade = Tween<double>(begin: 0, end: 1).animate(_progress);
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Both inherited widgets notify dependents on change, so this runs when
    // the route stops being current or an ancestor TickerMode is disabled.
    _routeIsCurrent = ModalRoute.isCurrentOf(context) ?? true;
    _tickerModeEnabled = TickerMode.valuesOf(context).enabled;
    _syncRunning();
  }

  @override
  void didUpdateWidget(covariant ServicesAnimatedSearchPlaceholder oldWidget) {
    super.didUpdateWidget(oldWidget);
    _syncRunning();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _syncRunning();
  }

  /// True only while this exact placeholder is visible to the user.
  bool get _canRun =>
      widget.enabled &&
      _tickerModeEnabled &&
      _routeIsCurrent &&
      WidgetsBinding.instance.lifecycleState != AppLifecycleState.paused;

  void _syncRunning() {
    if (!mounted) return;
    final bool canRun = _canRun;
    if (canRun == _running) return;
    _running = canRun;
    if (canRun) {
      _startTimer();
    } else {
      _timer?.cancel();
      _timer = null;
      // didChangeDependencies/didUpdateWidget run during build; resetting the
      // controller notifies the AnimatedBuilder, so defer it to after build.
      SchedulerBinding.instance.addPostFrameCallback((_) {
        if (!mounted || _running) return;
        _pause();
      });
    }
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(_switchInterval, (_) => _advance());
  }

  void _pause() {
    _timer?.cancel();
    _timer = null;
    if (_controller.isAnimating) {
      _controller.stop();
    }
    // Keep the text that was already fully revealed as the resting text.
    if (_controller.value >= 1.0) {
      _from = _to;
    }
    _controller.reset();
  }

  void _advance() {
    if (!mounted || !_running) return;
    setState(() {
      _from = _to;
      _to = (_to + 1) % kServicesAnimatedSearchPlaceholders.length;
    });
    _controller.forward(from: 0.0);
  }

  @override
  void dispose() {
    _timer?.cancel();
    _timer = null;
    WidgetsBinding.instance.removeObserver(this);
    _controller.dispose();
    super.dispose();
  }

  Widget _text(double width, int index) {
    return SizedBox(
      width: width,
      child: ServicesSearchPlaceholderText(
        text: kServicesAnimatedSearchPlaceholders[index],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double width = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : 0.0;
        return ClipRect(
          child: AnimatedBuilder(
            animation: _controller,
            builder: (BuildContext context, Widget? child) {
              final double value = _controller.value;
              return Stack(
                alignment: Alignment.center,
                children: <Widget>[
                  if (value < 1.0)
                    FadeTransition(
                      opacity: _outgoingFade,
                      child: SlideTransition(
                        position: _outgoingSlide,
                        child: _text(width, _from),
                      ),
                    ),
                  if (value > 0.0)
                    FadeTransition(
                      opacity: _incomingFade,
                      child: SlideTransition(
                        position: _incomingSlide,
                        child: _text(width, _to),
                      ),
                    ),
                ],
              );
            },
          ),
        );
      },
    );
  }
}
