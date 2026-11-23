import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../Shop/product_screen/product_detail.dart';
import '../Shop/sdui/render/section_renderer.dart';
import '../Shop/sdui/surface_repository.dart';
import '../Shop/sdui/surface_route.dart';
import '../Shop/sdui/surface_view.dart';
import '../Shop/widgets/bottom_navigation_bar/bottom_navigation_bar.dart';
import 'models/offer_product.dart';
import 'sdui/offer_sections.dart';
import 'sdui/offers_config.dart';
import 'widgets/categories_section.dart';
import 'widgets/filter_bar_section.dart';
import 'widgets/status_navigation_section.dart';

/// Offer Screen — Phase 1: Status and navigation, Phase 2: Categories,
/// Phase 3: Filter bar, and **Step F: a server-driven body**.
///
/// ## What is chrome here, and what is body
///
/// The body is the inner scroll's children, and only those: the hero and the
/// product grid used to be two literal lines in that `Column` and are now
/// `_config.sections`, in whatever order the panel published.
///
/// Everything else is chrome — and chrome of a kind the home screen does not
/// have. `StatusNavigationSection` sits above the body; `CategoriesSection` is
/// a **vertical rail beside it**, a sibling in a `Row`; `FilterBarSection`
/// sits above the scroll inside the right-hand column. None of the three is a
/// section type, so none appears in `sections` and the server's
/// `SurfaceRegistry::chrome('shops.offers')` is empty — see
/// [OffersConfig.chrome].
///
/// That is worth stating, because it is the generalisation Step F actually
/// needed: chrome is not "the thing at the top", and it is not one global
/// list. It is whatever a given screen draws outside its own orderable body.
class OfferScreen extends StatefulWidget {
  const OfferScreen({super.key, this.isInShell = false});

  /// Whether this screen is rendered inside AppShell's content Navigator.
  /// When true, the bottom navigation bar is omitted (rendered by shell).
  final bool isInShell;

  @override
  State<OfferScreen> createState() => _OfferScreenState();
}

class _OfferScreenState extends State<OfferScreen> {
  int _currentTab = 3;

  /// This surface's three tiers, keyed `shops.offers` — its own cache entry
  /// and its own ETag, independent of the home screen's
  /// ([OffersConfig.repository]).
  final SurfaceRepository<OffersConfig> _configRepository =
      OffersConfig.repository();

  OffersConfig _config = OffersConfig.defaults;

  @override
  void initState() {
    super.initState();
    _loadConfig();
  }

  /// Tier 2 then 3 first, then tier 1 when it arrives.
  ///
  /// Unawaited on purpose and in that order: the screen paints from the cache
  /// or the compiled-in defaults immediately and never waits on a request, so
  /// a slow connection costs nothing visible. The same sequence
  /// `screen.dart` uses, because it is the same repository.
  Future<void> _loadConfig() async {
    final OffersConfig cached = await _configRepository.load();
    if (!mounted) return;
    setState(() => _config = cached);

    final OffersConfig? fresh = await _configRepository.refresh();
    if (!mounted || fresh == null) return;
    setState(() => _config = fresh);
  }

  @override
  void dispose() {
    _configRepository.dispose();
    super.dispose();
  }

  void _openProduct(OfferProduct product) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const ProductDetailScreen()),
    );
  }

  /// The body, in the order the payload asks for.
  ///
  /// `SurfaceView.children` rather than `SurfaceSliverList` because this body
  /// is inside an existing `SingleChildScrollView` + `Column`, exactly as the
  /// home screen's is. Converting it to a `CustomScrollView` to get lazy
  /// building would be a scroll-behaviour change smuggled in under a
  /// rendering change — and this body is two blocks long.
  List<Widget> _buildBody() {
    final SectionRenderer renderer = OfferSections.renderer(
      onProductTap: _openProduct,
      onBlockAction: (Map<String, Object?> action) =>
          SurfaceRoute.follow(context, action),
    );

    return SurfaceView.children(context, _config.sections, renderer);
  }

  void _onBottomTabChanged(int index) {
    if (index == 0) {
      // Returning to Home works correctly
      Navigator.of(context).pop();
    } else if (index == 3) {
      // Already on Offers, avoid duplicate navigation stacks
      return;
    } else {
      setState(() {
        _currentTab = index;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        bottomNavigationBar: widget.isInShell
            ? null
            : ShopBottomNavBar(
                currentIndex: _currentTab,
                onTabChanged: _onBottomTabChanged,
              ),
        body: Column(
          children: <Widget>[
            const StatusNavigationSection(),
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  const CategoriesSection(),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: <Widget>[
                        const FilterBarSection(),
                        Expanded(
                          child: SingleChildScrollView(
                            physics: const ClampingScrollPhysics(),
                            child: Column(
                              // Step D for this surface: the two literal
                              // children that used to be here are now the
                              // payload's ordered blocks, with the identical
                              // pair as the compiled-in fallback.
                              children: _buildBody(),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
