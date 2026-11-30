import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

/// Coordinates the Services home scroll with the permanent draggable sheet.
///
/// The sheet is hosted in the space between the fixed header and the bottom
/// navigation bar. Its collapsed size is supplied by the screen as a fraction
/// of that space, derived from the measured bottom edge of the category grid,
/// so the sheet always starts just below the grid instead of at a hardcoded
/// screen position.
class ServicesDraggableController {
  ServicesDraggableController({
    double minSize = 0.35,
    double initialSize = 0.5,
    double maxSize = 1.0,
  }) {
    _maxSize = maxSize.clamp(0.0, 1.0);
    _minSize = minSize.clamp(0.0, _maxSize);
    _initialSize = initialSize.clamp(_minSize, _maxSize);
  }

  final DraggableScrollableController sheetController =
      DraggableScrollableController();

  double _minSize = 0;
  double _initialSize = 0;
  double _maxSize = 1;
  double _viewportHeight = 0;
  bool _syncScheduled = false;
  bool _disposed = false;

  /// Smallest allowed sheet extent. It is also the resting extent, because
  /// the sheet must never collapse past the bottom of the category grid.
  double get minSize => _minSize;

  /// Extent used when the sheet is first attached and whenever the grid
  /// changes height (for example after tapping "Show More").
  double get initialSize => _initialSize;

  /// Largest allowed extent. The sheet host starts directly below the header,
  /// so `1.0` places the top edge exactly under the header.
  double get maxSize => _maxSize;

  /// Height in logical pixels of the sheet host (header bottom to bottom nav).
  double get viewportHeight => _viewportHeight;

  double get size =>
      sheetController.isAttached ? sheetController.size : _initialSize;

  bool get isAttached => sheetController.isAttached;

  /// Updates the measured geometry. Called while the host screen builds.
  ///
  /// When the sheet is resting at its minimum and the measured geometry
  /// changes, the attached sheet is moved to the new initial extent on the
  /// next frame. This keeps the "just below the grid" gap correct while the
  /// category grid expands or collapses.
  void updateBounds({
    required double minSize,
    required double initialSize,
    required double maxSize,
    required double viewportHeight,
  }) {
    final double clampedMax = maxSize.clamp(0.0, 1.0);
    final double clampedMin = minSize.clamp(0.0, clampedMax);
    final double clampedInitial = initialSize.clamp(clampedMin, clampedMax);

    final bool geometryChanged =
        (clampedMin - _minSize).abs() > 0.0001 ||
        (clampedInitial - _initialSize).abs() > 0.0001 ||
        (clampedMax - _maxSize).abs() > 0.0001 ||
        (viewportHeight - _viewportHeight).abs() > 0.5;
    final bool wasRestingAtMin = isAttached && (size - _minSize).abs() <= 0.001;

    _minSize = clampedMin;
    _initialSize = clampedInitial;
    _maxSize = clampedMax;
    _viewportHeight = viewportHeight;

    if (geometryChanged && wasRestingAtMin) {
      _scheduleRestingPosition();
    }
  }

  void _scheduleRestingPosition() {
    if (_syncScheduled || _disposed) return;
    _syncScheduled = true;
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _syncScheduled = false;
      if (_disposed || !sheetController.isAttached) return;
      if ((sheetController.size - _initialSize).abs() <= 0.0005) return;
      sheetController.jumpTo(_initialSize.clamp(_minSize, _maxSize));
    });
  }

  /// Maps a fraction of the parent page's scroll range onto the sheet's
  /// expansion range. Upward scrolling grows the sheet; downward scrolling
  /// shrinks it.
  void nudgeByFraction(double fraction) {
    if (!sheetController.isAttached) return;
    _jumpTo(size + fraction * (_maxSize - _minSize));
  }

  /// Maps a pixel delta onto the sheet. One logical pixel of page overscroll
  /// moves the sheet edge by one logical pixel, so drags on the page edge feel
  /// identical to drags on the sheet handle.
  void nudgeByPixels(double pixels) {
    if (!sheetController.isAttached || _viewportHeight <= 0) return;
    _jumpTo(size + pixels / _viewportHeight);
  }

  void _jumpTo(double value) {
    final double next = value.clamp(_minSize, _maxSize);
    if ((next - size).abs() > 0.0005) {
      sheetController.jumpTo(next);
    }
  }

  void dispose() {
    _disposed = true;
    sheetController.dispose();
  }
}
