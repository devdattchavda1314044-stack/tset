import 'package:flutter/material.dart';

class StoryNavigationOverlay extends StatefulWidget {
  const StoryNavigationOverlay({
    super.key,
    required this.onTapLeft,
    required this.onTapRight,
    required this.onLongPressStart,
    required this.onLongPressEnd,
    this.onSwipeDown,
  });

  final VoidCallback onTapLeft;
  final VoidCallback onTapRight;
  final VoidCallback onLongPressStart;
  final VoidCallback onLongPressEnd;
  final VoidCallback? onSwipeDown;

  @override
  State<StoryNavigationOverlay> createState() => _StoryNavigationOverlayState();
}

class _StoryNavigationOverlayState extends State<StoryNavigationOverlay> {
  double _verticalDrag = 0.0;
  double _horizontalDrag = 0.0;
  bool _dismissed = false;

  void _onVerticalDragStart(DragStartDetails details) {
    _verticalDrag = 0.0;
    _horizontalDrag = 0.0;
    _dismissed = false;
  }

  void _onVerticalDragUpdate(DragUpdateDetails details) {
    _verticalDrag += details.delta.dy;
    _horizontalDrag += details.delta.dx.abs();
  }

  void _onVerticalDragEnd(DragEndDetails details) {
    if (_dismissed) return;
    final double velocity = details.primaryVelocity ?? 0.0;
    final bool isDownward = _verticalDrag > 0;
    final bool isPrimarilyVertical = _verticalDrag > _horizontalDrag;
    final bool exceedsDistance = _verticalDrag >= 80.0;
    final bool exceedsVelocity = velocity >= 400.0 && _verticalDrag >= 20.0;

    if (isDownward && isPrimarilyVertical && (exceedsDistance || exceedsVelocity)) {
      _dismissed = true;
      widget.onSwipeDown?.call();
    }
    _verticalDrag = 0.0;
    _horizontalDrag = 0.0;
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double halfWidth = constraints.maxWidth / 2;
        return GestureDetector(
          behavior: HitTestBehavior.translucent,
          onVerticalDragStart: widget.onSwipeDown != null ? _onVerticalDragStart : null,
          onVerticalDragUpdate: widget.onSwipeDown != null ? _onVerticalDragUpdate : null,
          onVerticalDragEnd: widget.onSwipeDown != null ? _onVerticalDragEnd : null,
          onTapUp: (TapUpDetails details) {
            if (details.localPosition.dx < halfWidth) {
              widget.onTapLeft();
            } else {
              widget.onTapRight();
            }
          },
          onLongPressStart: (_) => widget.onLongPressStart(),
          onLongPressEnd: (_) => widget.onLongPressEnd(),
          child: Container(
            color: Colors.transparent,
          ),
        );
      },
    );
  }
}
