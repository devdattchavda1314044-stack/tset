import 'package:flutter/material.dart';

import '../../../shared/widgets/skeleton_loading/skeleton_loading.dart';

import '../data/duplicate_product_recommendation.dart';
import '../data/duplicate_product_recommendation_repository.dart';
import '../data/duplicate_recommendation_product.dart';
import 'duplicate_product_card_image.dart';
import 'duplicate_recommendation_product_card.dart';
import '../../product_list/navigation_helper.dart';

/// Design-unit X positions of the 3 grid columns (Figma card frames at
/// x = 33 / 382 / 731 in the 1080px-wide section).
const List<double> _kColumnX = <double>[33, 382, 731];

/// Data-driven renderer for the duplicated Shop "Ice-cream product
/// recommendations" section — the independent second occurrence of the
/// Figma file `bottom_data`, page `Page 2`, root frame `5:2`
/// (1080 × 1910), rendered at the absolute end of the Shop screen.
///
/// This widget deliberately shares no code with the first occurrence's
/// `ProductRecommendationView` (see `lib/Shop/recommendations/`); it
/// re-derives the identical Figma geometry so both occurrences render the
/// same UI while remaining separately evolvable.
///
/// Everything visible comes from
/// [DuplicateProductRecommendationRepository]: the heading title/subtitle,
/// the product list (count, order, visibility, every field of every card),
/// the footer label, previews and bottom padding. Nothing is hardcoded
/// here, so the same widget keeps working when the local repository is
/// replaced by the future Laravel REST API repository.
///
/// Figma geometry at the 1080px reference width (design units, scaled by
/// `renderedWidth / 1080`):
/// - Title `5:11`: Poppins Bold 40px / 52px, letter-spacing −0.4px,
///   #363636, at (32, 19).
/// - Subtitle `5:12`: Poppins Regular 30px / 42px, #363636, at (32, 79).
/// - Card grid: 3 columns at x = 33 / 382 / 731 (326px cards), row 1 at
///   y = 150, rows 29px apart (row 1 bottom 930 → row 2 top 959).
/// - Footer `5:10`: 1014 × 117 at (33, 1773) — 39px below the last row —
///   #F8F9FD, stroke #E6E9EE 2px INSIDE, radius 22, with three overlapping
///   84px preview circles at (271 / 312 / 355, 17), the label
///   Poppins Medium 30px / 42px #404B83 at (463, 37) and a 14 × 25 arrow
///   at (726, 47).
/// - Section bottom padding comes from the section data (20px).
///
/// Async states for the future API integration are built in: a loading
/// skeleton, an empty state and an error state with retry. The state
/// placeholders use neutral UI (no Figma counterpart exists for them).
class DuplicateProductRecommendationView extends StatefulWidget {
  const DuplicateProductRecommendationView({
    super.key,
    required this.sectionId,
    required this.repository,
    this.referenceWidth = 1080.0,
  });

  /// Which recommendation to load from the repository.
  final String sectionId;

  /// Injectable data source — swap local ↔ API without touching the UI.
  final DuplicateProductRecommendationRepository repository;

  /// Figma reference width the geometry constants are expressed in.
  final double referenceWidth;

  @override
  State<DuplicateProductRecommendationView> createState() =>
      _DuplicateProductRecommendationViewState();
}

class _DuplicateProductRecommendationViewState
    extends State<DuplicateProductRecommendationView> {
  late Future<DuplicateProductRecommendation?> _future;

  @override
  void initState() {
    super.initState();
    _future = widget.repository.loadRecommendation(widget.sectionId);
  }

  @override
  void didUpdateWidget(DuplicateProductRecommendationView oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Reload when the data source or the section id changes — this is what
    // makes switching local → API repository possible without rebuilding
    // the widget tree.
    if (oldWidget.repository != widget.repository ||
        oldWidget.sectionId != widget.sectionId) {
      _future = widget.repository.loadRecommendation(widget.sectionId);
    }
  }

  void _retry() {
    setState(() {
      _future = widget.repository.loadRecommendation(widget.sectionId);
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

        return FutureBuilder<DuplicateProductRecommendation?>(
          future: _future,
          builder: (
            BuildContext context,
            AsyncSnapshot<DuplicateProductRecommendation?> snapshot,
          ) {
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
            final DuplicateProductRecommendation? recommendation =
                snapshot.data;
            if (recommendation == null) {
              return const _EmptyState(message: 'Section not available');
            }
            // ── Empty (future API) ─────────────────────────────────────
            final List<DuplicateRecommendationProduct> products =
                recommendation.visibleProducts;
            if (products.isEmpty) {
              return const _EmptyState(message: 'No recommendations available');
            }
            // ── Ready: exact Figma layout ──────────────────────────────
            return _SectionContent(
              recommendation: recommendation,
              products: products,
              scale: scale,
            );
          },
        );
      },
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Ready state — pixel-exact Figma layout
// ─────────────────────────────────────────────────────────────────────────────

/// Splits the visible products into rows of [_kColumnX.length] cards.
List<List<DuplicateRecommendationProduct>> _rowsOf(
  List<DuplicateRecommendationProduct> products,
) {
  final List<List<DuplicateRecommendationProduct>> rows =
      <List<DuplicateRecommendationProduct>>[];
  final int columns = _kColumnX.length;
  for (int i = 0; i < products.length; i += columns) {
    final int end =
        i + columns <= products.length ? i + columns : products.length;
    rows.add(products.sublist(i, end));
  }
  return rows;
}

class _SectionContent extends StatelessWidget {
  const _SectionContent({
    required this.recommendation,
    required this.products,
    required this.scale,
  });

  final DuplicateProductRecommendation recommendation;
  final List<DuplicateRecommendationProduct> products;
  final double scale;

  // Heading constants (5:11 / 5:12).
  static const double _headingLeft = 32;
  static const double _titleTop = 19;
  static const double _titleFontSize = 40;
  static const double _titleLineHeight = 52;
  static const double _titleLetterSpacing = -0.4;
  static const double _subtitleTop = 79;
  static const double _subtitleFontSize = 30;
  static const double _subtitleLineHeight = 42;
  static const Color _headingColor = Color(0xFF363636);

  // Grid constants (5:4–5:9).
  static const double _gridTop = 150; // = title top 19 + 52 + 8 + 42 + 29
  static const double _rowGap = 29;

  // Last row → footer gap (39).
  static const double _footerGap = 39; // last row bottom 1734 → footer 1773

  @override
  Widget build(BuildContext context) {
    final List<List<DuplicateRecommendationProduct>> rows = _rowsOf(products);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        // ── Title box top offset (19) ──────────────────────────────────
        SizedBox(height: _titleTop * scale),
        // ── Section title (5:11) ───────────────────────────────────────
        Padding(
          padding: EdgeInsets.only(left: _headingLeft * scale),
          child: Text(
            recommendation.title,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: _titleFontSize * scale,
              fontWeight: FontWeight.w700, // Poppins Bold
              height: _titleLineHeight / _titleFontSize, // 52 / 40
              letterSpacing: _titleLetterSpacing * scale,
              color: _headingColor,
            ),
          ),
        ),
        // ── Title → subtitle gap (79 − 19 − 52 = 8) ────────────────────
        SizedBox(height: (_subtitleTop - _titleTop - _titleLineHeight) * scale),
        // ── Section subtitle (5:12) ────────────────────────────────────
        Padding(
          padding: EdgeInsets.only(left: _headingLeft * scale),
          child: Text(
            recommendation.subtitle,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: _subtitleFontSize * scale,
              fontWeight: FontWeight.w400, // Poppins Regular
              height: _subtitleLineHeight / _subtitleFontSize, // 42 / 30
              color: _headingColor,
            ),
          ),
        ),
        // ── Subtitle → row 1 gap (150 − 79 − 42 = 29) ──────────────────
        SizedBox(height: (_gridTop - _subtitleTop - _subtitleLineHeight) * scale),
        // ── Card rows, 29px apart ──────────────────────────────────────
        for (int i = 0; i < rows.length; i++) ...<Widget>[
          if (i > 0) SizedBox(height: _rowGap * scale),
          _RecommendationRow(products: rows[i], scale: scale),
        ],
        // ── Last row → footer gap (39) ─────────────────────────────────
        SizedBox(height: _footerGap * scale),
        // ── Footer (5:10) ──────────────────────────────────────────────
        _FooterBar(recommendation: recommendation, scale: scale),
        // ── Section bottom padding (20, from the section data) ────────
        SizedBox(height: recommendation.bottomPadding * scale),
      ],
    );
  }
}

class _RecommendationRow extends StatelessWidget {
  const _RecommendationRow({required this.products, required this.scale});

  final List<DuplicateRecommendationProduct> products;
  final double scale;

  @override
  Widget build(BuildContext context) {
    // Row height = tallest card in the row (matches the Figma row heights:
    // 780 for row 1, 775 for row 2).
    double rowHeight = 0;
    for (final DuplicateRecommendationProduct product in products) {
      if (product.cardHeight > rowHeight) {
        rowHeight = product.cardHeight;
      }
    }

    return SizedBox(
      height: rowHeight * scale,
      child: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          for (int i = 0; i < products.length && i < _kColumnX.length; i++)
            Positioned(
              left: _kColumnX[i] * scale,
              top: 0,
              child: DuplicateRecommendationProductCard(
                product: products[i],
                scale: scale,
              ),
            ),
        ],
      ),
    );
  }
}

class _FooterBar extends StatelessWidget {
  const _FooterBar({required this.recommendation, required this.scale});

  final DuplicateProductRecommendation recommendation;
  final double scale;

  // Footer constants (5:10).
  static const double _footerLeft = 33;
  static const double _footerWidth = 1014;
  static const double _footerHeight = 117;
  static const double _footerRadius = 22;
  static const double _footerStrokeWidth = 2;
  static const Color _footerFill = Color(0xFFF8F9FD);
  static const Color _footerStroke = Color(0xFFE6E9EE);
  static const double _previewSize = 84;
  static const double _previewTop = 17;
  static const List<double> _previewLefts = <double>[271, 312, 355];
  static const double _footerLabelLeft = 463;
  static const double _footerLabelTop = 37;
  static const double _footerLabelFontSize = 30;
  static const double _footerLabelLineHeight = 42;
  static const Color _footerLabelColor = Color(0xFF404B83);
  static const double _footerArrowLeft = 726;
  static const double _footerArrowTop = 47;
  static const double _footerArrowWidth = 14;
  static const double _footerArrowHeight = 25;
  static const String _footerArrowAsset =
      'assets/shop/recommendations/rec_see_all_arrow.png';

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => openProductListScreen(context),
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        height: _footerHeight * scale,
        child: Stack(
          clipBehavior: Clip.none,
          children: <Widget>[
            Positioned(
              left: _footerLeft * scale,
              top: 0,
              width: _footerWidth * scale,
              height: _footerHeight * scale,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: _footerFill,
                  borderRadius: BorderRadius.circular(_footerRadius * scale),
                  border: Border.all(
                    color: _footerStroke,
                    width: _footerStrokeWidth * scale,
                  ),
                ),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: <Widget>[
                    // ── Overlapping product previews ────────────────────
                    for (int i = 0;
                        i < recommendation.footerPreviews.length &&
                            i < _previewLefts.length;
                        i++)
                      Positioned(
                        left: _previewLefts[i] * scale,
                        top: _previewTop * scale,
                        width: _previewSize * scale,
                        height: _previewSize * scale,
                        child: DuplicateProductCardImage(
                          source: recommendation.footerPreviews[i],
                          fit: BoxFit.fill,
                        ),
                      ),
                    // ── Label (5:174) ───────────────────────────────────
                    Positioned(
                      left: _footerLabelLeft * scale,
                      top: _footerLabelTop * scale,
                      child: Text(
                        recommendation.footerLabel,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: _footerLabelFontSize * scale,
                          fontWeight: FontWeight.w500, // Poppins Medium
                          height: _footerLabelLineHeight /
                              _footerLabelFontSize, // 42 / 30
                          color: _footerLabelColor,
                        ),
                      ),
                    ),
                    // ── Arrow (5:175) ───────────────────────────────────
                    Positioned(
                      left: _footerArrowLeft * scale,
                      top: _footerArrowTop * scale,
                      width: _footerArrowWidth * scale,
                      height: _footerArrowHeight * scale,
                      child: Image.asset(_footerArrowAsset, fit: BoxFit.fill),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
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

  static const double _height = 1910; // design height of the section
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
          // Heading placeholders (32, 19, 420 × 52) and (32, 79, 340 × 42)
          _boneBox(32, 19, 420, 52, 8),
          _boneBox(32, 79, 340, 42, 8),
          // Two rows of card placeholders at the exact grid positions
          for (final double top in <double>[150, 959])
            for (final double left in _kColumnX)
              _boneBox(left, top, 326, top == 150 ? 780 : 775, 29),
          // Footer placeholder
          _boneBox(33, 1773, 1014, 117, 22),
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
              "Couldn't load recommendations",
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
