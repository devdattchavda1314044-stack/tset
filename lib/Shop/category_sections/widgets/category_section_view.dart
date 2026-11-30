import 'package:flutter/material.dart';

import '../../../shared/widgets/skeleton_loading/skeleton_loading.dart';

import '../data/category_section.dart';
import '../data/category_section_repository.dart';
import '../data/shop_category.dart';
import 'category_card.dart';

/// Design-unit X positions of the 4 grid columns (Figma card frames at
/// x = 32 / 292 / 551 / 810 in a 1080px-wide section).
const List<double> _kColumnX = <double>[32, 292, 551, 810];

/// Data-driven renderer shared by the three Shop "category sections"
/// (Grocery & Kitchen `2:3`, Snacks & Drinks `2:4`, Beauty & Personal Care
/// `2:5` — Figma file `bottom_data`, page `Page 1`, root frame `2:2`,
/// 1080 × 2064).
///
/// Everything visible comes from [CategorySectionRepository]: the section
/// title, the category list (count, order, visibility), every image source
/// and the section's bottom padding. No category name, asset path or count
/// is hardcoded here, so the same widget keeps working when the local
/// repository is replaced by the future Laravel REST API repository.
///
/// Figma geometry at the 1080px reference width (design units, scaled by
/// `renderedWidth / 1080`):
/// - Section heading: Poppins Bold 40px / 52px line height, letter-spacing
///   −0.25px, #363636, at (32, 14).
/// - Card grid: 4 columns at x = 32 / 292 / 551 / 810 (238px cards), rows
///   from y = 101 with a 26px gap; 35px between the heading and row 1.
/// - Bottom padding comes from the section data (58px for the two two-row
///   sections, 7px for the viewport-cropped Beauty & Personal Care
///   section).
///
/// Async states for the future API integration are built in: a loading
/// skeleton, an empty state and an error state with retry. The state
/// placeholders use neutral UI (no Figma counterpart exists for them).
class CategorySectionView extends StatefulWidget {
  const CategorySectionView({
    super.key,
    required this.sectionId,
    required this.repository,
    this.referenceWidth = 1080.0,
    this.onCategoryTap,
  });

  /// Which section to load from the repository (e.g. `grocery-kitchen`).
  final String sectionId;

  /// Injectable data source — swap local ↔ API without touching the UI.
  final CategorySectionRepository repository;

  /// Figma reference width the geometry constants are expressed in.
  final double referenceWidth;

  final void Function(ShopCategory category)? onCategoryTap;

  @override
  State<CategorySectionView> createState() => _CategorySectionViewState();
}

class _CategorySectionViewState extends State<CategorySectionView> {
  late Future<CategorySection?> _future;

  @override
  void initState() {
    super.initState();
    _future = widget.repository.loadSection(widget.sectionId);
  }

  @override
  void didUpdateWidget(CategorySectionView oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Reload when the data source or the section id changes — this is what
    // makes switching local → API repository possible without rebuilding
    // the widget tree.
    if (oldWidget.repository != widget.repository ||
        oldWidget.sectionId != widget.sectionId) {
      _future = widget.repository.loadSection(widget.sectionId);
    }
  }

  void _retry() {
    setState(() {
      _future = widget.repository.loadSection(widget.sectionId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double width =
            constraints.maxWidth.isFinite && constraints.maxWidth > 0
            ? constraints.maxWidth
            : widget.referenceWidth;
        final double scale = width / widget.referenceWidth;

        return FutureBuilder<CategorySection?>(
          future: _future,
          builder: (BuildContext context, AsyncSnapshot<CategorySection?> snapshot) {
            // ── Loading (future API) ───────────────────────────────────
            if (snapshot.connectionState != ConnectionState.done) {
              return SkeletonShimmerScope(
                child: _LoadingSkeleton(scale: scale),
              );
            }
            // ── Error (future API) ─────────────────────────────────────
            if (snapshot.hasError) {
              return _ErrorState(onRetry: _retry);
            }
            // ── Unknown section id ─────────────────────────────────────
            final CategorySection? section = snapshot.data;
            if (section == null) {
              return const _EmptyState(message: 'Section not available');
            }
            // ── Empty (future API) ─────────────────────────────────────
            final List<ShopCategory> categories = section.visibleCategories;
            if (categories.isEmpty) {
              return const _EmptyState(message: 'No categories available');
            }
            // ── Ready: exact Figma layout ──────────────────────────────
            return _SectionContent(section: section, categories: categories, scale: scale, onCategoryTap: widget.onCategoryTap);
          },
        );
      },
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Ready state — pixel-exact Figma layout
// ─────────────────────────────────────────────────────────────────────────────

/// Splits the visible categories into rows of [_kColumnX.length] cards.
List<List<ShopCategory>> _rowsOf(List<ShopCategory> categories) {
  final List<List<ShopCategory>> rows = <List<ShopCategory>>[];
  final int columns = _kColumnX.length;
  for (int i = 0; i < categories.length; i += columns) {
    final int end = i + columns <= categories.length ? i + columns : categories.length;
    rows.add(categories.sublist(i, end));
  }
  return rows;
}

class _SectionContent extends StatelessWidget {
  const _SectionContent({
    required this.section,
    required this.categories,
    required this.scale,
    this.onCategoryTap,
  });

  final CategorySection section;
  final List<ShopCategory> categories;
  final double scale;
  final void Function(ShopCategory category)? onCategoryTap;

  // Heading constants (2:6 et al.)
  static const double _headingLeft = 32;
  static const double _headingTop = 14;
  static const double _headingFontSize = 40;
  static const double _headingLineHeight = 52;
  static const double _headingLetterSpacing = -0.25;
  static const Color _headingColor = Color(0xFF363636);

  // Grid constants (2:7 et al.)
  static const double _gridTop = 101; // = heading top 14 + 52 + 35
  static const double _rowGap = 26;

  @override
  Widget build(BuildContext context) {
    final List<List<ShopCategory>> rows = _rowsOf(categories);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        // ── Heading box top offset (14) ────────────────────────────────
        SizedBox(height: _headingTop * scale),
        // ── Section heading (2:6 et al.) ───────────────────────────────
        Padding(
          padding: EdgeInsets.only(left: _headingLeft * scale),
          child: Text(
            section.title,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: _headingFontSize * scale,
              fontWeight: FontWeight.w700, // Poppins Bold
              height: _headingLineHeight / _headingFontSize, // 52 / 40
              letterSpacing: _headingLetterSpacing * scale,
              color: _headingColor,
            ),
          ),
        ),
        // ── Heading → row 1 gap (101 − 14 − 52 = 35) ───────────────────
        SizedBox(height: (_gridTop - _headingTop - _headingLineHeight) * scale),
        // ── Card rows, 26px apart ──────────────────────────────────────
        for (int i = 0; i < rows.length; i++) ...<Widget>[
          if (i > 0) SizedBox(height: _rowGap * scale),
          _CategoryRow(categories: rows[i], scale: scale, onCategoryTap: onCategoryTap),
        ],
        // ── Section bottom padding (58 / 7, from the section data) ────
        SizedBox(height: section.bottomPadding * scale),
      ],
    );
  }
}

class _CategoryRow extends StatelessWidget {
  const _CategoryRow({required this.categories, required this.scale, this.onCategoryTap});

  final List<ShopCategory> categories;
  final double scale;
  final void Function(ShopCategory category)? onCategoryTap;

  @override
  Widget build(BuildContext context) {
    // Row height = tallest card in the row (matches the Figma row heights:
    // 324 for the two-line sections, 290 for the single-line section).
    double rowHeight = 0;
    for (final ShopCategory category in categories) {
      final double cardHeight =
          CategoryCard.heightForLines(CategoryCard.labelLineCount(category.name));
      if (cardHeight > rowHeight) {
        rowHeight = cardHeight;
      }
    }

    return SizedBox(
      height: rowHeight * scale,
      child: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          for (int i = 0; i < categories.length && i < _kColumnX.length; i++)
            Positioned(
              left: _kColumnX[i] * scale,
              top: 0,
              child: CategoryCard(
                category: categories[i],
                scale: scale,
                onTap: onCategoryTap != null
                    ? () => onCategoryTap!(categories[i])
                    : null,
              ),
            ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Loading / empty / error states (future API integration — no Figma
// counterpart; neutral styling built from the design palette)
// ─────────────────────────────────────────────────────────────────────────────

class _LoadingSkeleton extends StatelessWidget {
  const _LoadingSkeleton({required this.scale});

  final double scale;

  static const double _height = 833; // design height of a two-row section
  Widget _boneBox(double left, double top, double width, double height, double radius) {
    return Positioned(
      left: left * scale,
      top: top * scale,
      width: width * scale,
      height: height * scale,
      child: SkeletonBox(
        width: width * scale,
        height: height * scale,
        borderRadius: BorderRadius.circular(radius * scale),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: _height * scale,
      child: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          // Heading placeholder (32, 14, 368 × 52)
          _boneBox(32, 14, 368, 52, 8),
          // Two rows of artwork placeholders at the exact grid positions
          for (final double top in <double>[101, 451])
            for (final double left in _kColumnX) _boneBox(left, top, 238, 243, 34),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 160,
      child: Center(
        child: Text(
          message,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 14, color: Color(0xFF596477)),
        ),
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  const _ErrorState({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 220,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            const Icon(Icons.cloud_off, size: 40, color: Color(0xFF969CA9)),
            const SizedBox(height: 12),
            const Text(
              "Couldn't load categories",
              style: TextStyle(fontSize: 14, color: Color(0xFF596477)),
            ),
            const SizedBox(height: 4),
            TextButton(onPressed: onRetry, child: const Text('Retry')),
          ],
        ),
      ),
    );
  }
}
