import 'dart:async';

import 'package:flutter/material.dart';

import '../../media_ref.dart';
import '../section_model.dart';
import '../style_tokens.dart';
import 'block_text.dart';
import 'product_copy.dart';

/// Several banners that move on by themselves (14-app-builder.md §11), with
/// swipe and dots. One slide is just a banner: no dots, no movement.
///
/// It moves on its own only while someone could be watching: not under a
/// finger, not off screen or in the background, and not when the phone asks for
/// less motion or a screen reader is in use.
class BannerCarouselBlock extends StatefulWidget {
  const BannerCarouselBlock({super.key, required this.section, this.onAction});

  final SectionModel section;

  final void Function(Map<String, Object?> action)? onAction;

  /// How long a slide stays before the next.
  static const Duration interval = Duration(seconds: 4);

  /// Bundled in `pubspec.yaml`, shown while a picture loads and if it fails.
  static const String fallbackAsset =
      'assets/shop/weekend_party_deals/browse_party_products_assortment.png';

  @override
  State<BannerCarouselBlock> createState() => _BannerCarouselBlockState();
}

class _BannerCarouselBlockState extends State<BannerCarouselBlock>
    with WidgetsBindingObserver {
  final PageController _pages = PageController();
  Timer? _timer;
  int _current = 0;
  int _fingers = 0;
  Size _screen = Size.zero;
  bool _routeVisible = true;
  late List<_Slide> _slides = _Slide.parseAll(widget.section.items);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _screen = MediaQuery.sizeOf(context);
    // False while another route covers this screen.
    _routeVisible = TickerMode.valuesOf(context).enabled;
    _restartTimer();
  }

  @override
  void didChangeAccessibilityFeatures() => _restartTimer();

  @override
  void didUpdateWidget(BannerCarouselBlock oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (identical(oldWidget.section, widget.section)) return;

    _slides = _Slide.parseAll(widget.section.items);
    if (_current >= _slides.length) {
      _current = 0;
      if (_pages.hasClients) _pages.jumpToPage(0);
    }
    _restartTimer();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _timer?.cancel();
    _pages.dispose();
    super.dispose();
  }

  void _restartTimer() {
    _timer?.cancel();
    _timer = null;

    final bool still =
        (MediaQuery.maybeDisableAnimationsOf(context) ?? false) ||
        (MediaQuery.maybeAccessibleNavigationOf(context) ?? false) ||
        // iOS "Reduce Motion" is reported here and not above.
        WidgetsBinding
            .instance
            .platformDispatcher
            .accessibilityFeatures
            .reduceMotion;
    if (still || _fingers > 0 || _slides.length < 2) return;

    _timer = Timer.periodic(BannerCarouselBlock.interval, (_) {
      if (_watchable) _show((_current + 1) % _slides.length);
    });
  }

  /// Whether the slider is on a visible screen of a foreground app.
  bool get _watchable {
    final AppLifecycleState? app = WidgetsBinding.instance.lifecycleState;
    if (app != null && app != AppLifecycleState.resumed) return false;
    if (!_routeVisible) return false;

    final RenderObject? box = context.findRenderObject();
    if (box is! RenderBox || !box.attached || !box.hasSize) return false;

    return (box.localToGlobal(Offset.zero) & box.size).overlaps(
      Offset.zero & _screen,
    );
  }

  void _fingerDown() {
    _fingers++;
    _timer?.cancel();
    _timer = null;
  }

  void _fingerUp() {
    if (_fingers > 0) _fingers--;
    if (mounted) _restartTimer();
  }

  void _show(int index) {
    if (!_pages.hasClients) return;

    unawaited(
      _pages.animateToPage(
        index,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_slides.isEmpty) return const SizedBox.shrink();

    final SectionStyle style = widget.section.style;
    final String? heading = blockText(widget.section.config, 'heading');
    final BorderRadius radius = style.corner == CornerToken.none
        ? BorderRadius.zero
        : style.corner.radius;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        if (style.showHeading && heading != null) ...<Widget>[
          ProductBlockHeading(heading: heading, ink: style.inkColor),
          const SizedBox(height: 10),
        ],
        ClipRRect(
          borderRadius: radius,
          child: AspectRatio(
            aspectRatio: style.aspect.ratio,
            child: Listener(
              onPointerDown: (_) => _fingerDown(),
              onPointerUp: (_) => _fingerUp(),
              onPointerCancel: (_) => _fingerUp(),
              child: PageView.builder(
                controller: _pages,
                itemCount: _slides.length,
                onPageChanged: (int index) {
                  setState(() => _current = index);
                  // A swipe gets the full interval before the next move.
                  _restartTimer();
                },
                itemBuilder: (BuildContext context, int index) {
                  final _Slide slide = _slides[index];

                  return _SlideView(
                    slide: slide,
                    number: index + 1,
                    onTap: slide.action == null || widget.onAction == null
                        ? null
                        : () => widget.onAction!(slide.action!),
                  );
                },
              ),
            ),
          ),
        ),
        if (_slides.length > 1)
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              for (int i = 0; i < _slides.length; i++)
                _Dot(
                  label: 'Show slide ${i + 1}',
                  selected: i == _current,
                  // White on a dark ground, where the brand teal vanishes.
                  onDark: style.inkColor.computeLuminance() > 0.5,
                  onTap: () => _show(i),
                ),
            ],
          ),
      ],
    );
  }
}

@immutable
class _Slide {
  const _Slide({
    required this.image,
    this.heading,
    this.subheading,
    this.actionLabel,
    this.alt,
    this.action,
  });

  final MediaRef image;
  final String? heading;
  final String? subheading;
  final String? actionLabel;
  final String? alt;
  final Map<String, Object?>? action;

  /// Rows without a picture are dropped.
  static List<_Slide> parseAll(List<Map<String, Object?>> rows) {
    final List<_Slide> slides = <_Slide>[];

    for (final Map<String, Object?> row in rows) {
      final MediaRef? image = blockImage(
        row,
        'image',
        BannerCarouselBlock.fallbackAsset,
      );
      if (image == null) continue;

      slides.add(
        _Slide(
          image: image,
          heading: blockText(row, 'heading'),
          subheading: blockText(row, 'subheading'),
          actionLabel: blockText(row, 'action_label'),
          alt: blockText(row, 'alt'),
          action: blockAction(row['action']),
        ),
      );
    }

    return slides;
  }
}

class _SlideView extends StatelessWidget {
  const _SlideView({required this.slide, required this.number, this.onTap});

  final _Slide slide;
  final int number;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    // A button is drawn only when it goes somewhere.
    final String? button = onTap == null ? null : slide.actionLabel;
    final bool hasCopy =
        slide.heading != null || slide.subheading != null || button != null;

    final Widget body = Stack(
      fit: StackFit.expand,
      children: <Widget>[
        slide.image.build(fit: BoxFit.cover),
        if (hasCopy)
          Positioned.fill(
            child: LayoutBuilder(
              builder: (BuildContext context, BoxConstraints frame) => Align(
                alignment: Alignment.bottomLeft,
                // Shrinks as a whole rather than being cut off, on a narrow
                // screen or with large text.
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.bottomLeft,
                  child: SizedBox(
                    width: frame.maxWidth,
                    child: _SlideCopy(slide: slide, button: button),
                  ),
                ),
              ),
            ),
          ),
      ],
    );

    return Semantics(
      label: slide.alt ?? (hasCopy ? null : 'Banner $number'),
      button: onTap != null,
      child: onTap == null ? body : InkWell(onTap: onTap, child: body),
    );
  }
}

class _SlideCopy extends StatelessWidget {
  const _SlideCopy({required this.slide, this.button});

  final _Slide slide;
  final String? button;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
          // Still dark behind the heading, so white reads on pale artwork.
          colors: <Color>[
            Color(0xCC000000),
            Color(0x8C000000),
            Color(0x00000000),
          ],
          stops: <double>[0, 0.75, 1],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 32, 16, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            if (slide.heading != null)
              Text(
                slide.heading!,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  height: 1.2,
                ),
              ),
            if (slide.subheading != null)
              Text(
                slide.subheading!,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Color(0xE6FFFFFF),
                  fontSize: 13,
                  height: 1.3,
                ),
              ),
            if (button != null) ...<Widget>[
              const SizedBox(height: 8),
              DecoratedBox(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  child: Text(
                    button!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Color(0xFF152033),
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot({
    required this.label,
    required this.selected,
    required this.onDark,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final bool onDark;
  final VoidCallback onTap;

  Color get _colour {
    if (onDark) return selected ? Colors.white : const Color(0x73FFFFFF);

    return selected ? brandPrimary : const Color(0xFF8B95A8);
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: label,
      button: true,
      selected: selected,
      child: InkResponse(
        onTap: onTap,
        radius: 20,
        child: SizedBox(
          width: 32,
          height: 44,
          child: Center(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: selected ? 18 : 6,
              height: 6,
              decoration: BoxDecoration(
                color: _colour,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
