import 'package:flutter/material.dart';

import 'render/section_model.dart';
import 'render/section_renderer.dart';

/// An ordered `List<SectionModel>` rendered as a surface
/// (12-sdui-generic-catalogue.md §3).
///
/// **Order is the payload's, exactly.** The list is walked front to back and
/// nothing is sorted, grouped or re-ranked here — `sections[0]` paints first.
/// That single property is what makes drag-to-reorder in the panel show up on
/// a phone with no code change (doc 12, Step D).
///
/// Blocks the renderer cannot draw are skipped, not spaced: a skipped block
/// leaves no gap, so an old build sees a shorter page rather than a page with
/// holes in it.
///
/// ## Two shapes, one resolution
///
/// [children] returns the rendered widgets as a plain list, for a surface
/// already inside a `SingleChildScrollView` + `Column`. [SurfaceSliverList]
/// is the lazy form doc 12 §3 names, for surfaces built on a
/// `CustomScrollView`.
///
/// The Shop home screen uses [children]. Its scroll is a
/// `SingleChildScrollView` whose `Column` children are asserted by five
/// existing tests, and its sticky-bar thresholds are measured against that
/// scroll — converting it to slivers would be a scroll-behaviour change
/// smuggled in under a rendering change. New surfaces should use
/// [SurfaceSliverList] and get lazy building for free.
class SurfaceView {
  const SurfaceView._();

  /// The rendered blocks, in payload order, with unrenderable ones omitted.
  static List<Widget> children(
    BuildContext context,
    List<SectionModel> sections,
    SectionRenderer renderer,
  ) {
    final List<Widget> widgets = <Widget>[];

    for (final SectionModel section in sections) {
      final Widget? widget = renderer.build(context, section);
      if (widget == null) continue;
      widgets.add(widget);
    }

    return widgets;
  }
}

/// The sliver form: an ordered surface inside a `CustomScrollView`.
///
/// Lazy — a block is built when it scrolls near the viewport, which is what a
/// long merchandising page wants. Which blocks are drawable is resolved up
/// front (a map lookup per block, not a build), so `childCount` is the number
/// that will actually paint and no index maps to nothing.
class SurfaceSliverList extends StatelessWidget {
  const SurfaceSliverList({
    super.key,
    required this.sections,
    required this.renderer,
  });

  final List<SectionModel> sections;
  final SectionRenderer renderer;

  @override
  Widget build(BuildContext context) {
    final List<SectionModel> drawable = sections
        .where((SectionModel section) => renderer.knows(section.type))
        .toList(growable: false);

    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (BuildContext context, int index) {
          final SectionModel section = drawable[index];
          return KeyedSubtree(
            // The uid keys the element, so reordering the payload moves a
            // block and its state rather than rebuilding whatever now sits
            // at that index.
            key: ValueKey<String>(section.uid),
            // A builder that throws is caught here too, so a block that only
            // fails once scrolled into view cannot take the list down.
            child: renderer.build(context, section) ?? const SizedBox.shrink(),
          );
        },
        childCount: drawable.length,
      ),
    );
  }
}
