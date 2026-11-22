import 'package:flutter/material.dart';

import 'section_model.dart';
import 'style_tokens.dart';
import 'unknown_section.dart';

/// Builds the widget for one block. Registered per type in a [SectionRenderer].
typedef SectionWidgetBuilder = Widget Function(
  BuildContext context,
  SectionModel section,
);

/// Type -> widget. The catalogue's app-side half
/// (12-sdui-generic-catalogue.md §3).
///
/// The renderer is a plain map, not a switch, for one reason: a block is added
/// by registering it, and the three fail-soft rules below then apply to it for
/// free. Nothing about adding a block can weaken them.
///
/// **The three rules it holds** (10-sdui.md §6.3):
///
/// 1. *Unknown type -> skip, log once, render the rest.* [build] returns null
///    for a type with no builder and the caller omits it entirely — no empty
///    box, no gap in the rhythm.
/// 2. *Unknown style value -> that token's default.* Enforced upstream in
///    [SectionStyle.fromJson], which has no failure mode; by the time a model
///    reaches here its style is already in-vocabulary.
/// 3. *A block that throws takes only itself down.* [build] wraps the builder
///    call, so a block that throws while being **constructed** is dropped and
///    its neighbours render. A block that throws later, inside its own
///    `build`, is isolated by Flutter itself: the framework replaces that
///    element with an `ErrorWidget` and leaves its siblings alone. Both paths
///    are pinned by tests.
///
/// Note on what rule 3 is *not*: there is no wrapper widget around each block.
/// Five existing tests read `SingleChildScrollView.child as Column` and assert
/// the children are the bespoke section types themselves, and a wrapper would
/// break them for no gain — a widget-layer wrapper cannot catch a build-time
/// throw that Flutter already catches, and catches nothing at all during
/// layout or paint. Isolation is therefore at construction, where it works.
@immutable
class SectionRenderer {
  const SectionRenderer(this._builders);

  /// A renderer that knows nothing. Every type is unknown, so every section is
  /// skipped — useful in tests and as the honest base case.
  static const SectionRenderer empty =
      SectionRenderer(<String, SectionWidgetBuilder>{});

  final Map<String, SectionWidgetBuilder> _builders;

  /// The types this build can draw. Ordering is the map's; callers never rely
  /// on it, because order comes from the payload.
  Iterable<String> get knownTypes => _builders.keys;

  bool knows(String type) => _builders.containsKey(type);

  /// A renderer with [extra] added or replacing. Used to layer a screen's own
  /// stateful blocks over a shared catalogue without mutating either.
  SectionRenderer withBuilders(Map<String, SectionWidgetBuilder> extra) =>
      SectionRenderer(<String, SectionWidgetBuilder>{..._builders, ...extra});

  /// The widget for [section], or **null when there is nothing to draw**.
  ///
  /// Null means "omit this block": either the type is unknown (rule 1) or the
  /// builder threw (rule 3). A caller must skip a null rather than substitute
  /// a placeholder — a blank band is the failure this whole contract exists to
  /// prevent.
  Widget? build(BuildContext context, SectionModel section) {
    final SectionWidgetBuilder? builder = _builders[section.type];

    if (builder == null) {
      UnknownSection.note(section.type);
      return null;
    }

    Widget child;
    try {
      child = builder(context, section);
    } on Object catch (error, stackTrace) {
      // Deliberately blanket, against the house rule on bare catches: this is
      // rule 3's enforcement point. A block is built from server data, so a
      // TypeError or a RangeError from a malformed payload is an *expected*
      // outcome here, not a programming bug to let escape. Letting one
      // through would take the whole surface down, which is precisely the
      // failure the rule names. It is reported, not swallowed.
      _report(section, error, stackTrace);
      return null;
    }

    return SectionFrame.wrap(child, section.style);
  }

  void _report(SectionModel section, Object error, StackTrace stackTrace) {
    FlutterError.reportError(
      FlutterErrorDetails(
        exception: error,
        stack: stackTrace,
        library: 'udur sdui',
        context: ErrorDescription(
          'building section "${section.type}" (${section.uid}); '
          'it was skipped and the rest of the surface rendered',
        ),
      ),
    );
  }
}

/// Paints a block's style tokens around it.
///
/// **Only when there is something to paint.** [wrap] returns the child
/// untouched for a default style, which is every section until the panel
/// themes one. That keeps the unstyled tree byte-for-byte what it was before
/// the renderer existed — no extra element, no extra layer, and the existing
/// structural tests keep passing.
class SectionFrame extends StatelessWidget {
  const SectionFrame({
    super.key,
    required this.style,
    required this.child,
  });

  final SectionStyle style;
  final Widget child;

  /// [child] framed by [style], or [child] itself when the frame would paint
  /// nothing — see `SectionStyle.needsFrame`.
  static Widget wrap(Widget child, SectionStyle style) =>
      style.needsFrame ? SectionFrame(style: style, child: child) : child;

  @override
  Widget build(BuildContext context) {
    // Pad only when the payload asked for a gutter. Every token has a
    // default, so `gutter` resolves to `md` even when the payload never
    // mentioned it — padding on that would indent any band that merely got a
    // ground by 12px on each side, on top of its own internal padding, which
    // is not what setting a background means.
    Widget content = style.hasExplicitGutter
        ? Padding(padding: style.gutterInsets, child: child)
        : child;

    if (style.divider) {
      content = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          content,
          Divider(
            height: 1,
            thickness: 1,
            color: style.inkColor.withValues(alpha: 0.12),
          ),
        ],
      );
    }

    final Color? background = style.backgroundColor;
    final Gradient? gradient = style.backgroundGradient;

    if (background == null && gradient == null) return content;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: gradient == null ? background : null,
        gradient: gradient,
      ),
      child: content,
    );
  }
}
