import 'package:flutter/material.dart';

import '../../media_ref.dart';
import '../section_model.dart';
import '../style_tokens.dart';
import 'block_text.dart';
import 'product_rail_block.dart';

/// `tab_strip` — the composite of §5.6 (12-sdui-generic-catalogue.md).
///
/// ONE block owning the tabs and the rail together: the tabs drive the rail,
/// and the selection is the block's own state — not a cross-block channel. A
/// two-blocks-plus-`source` pair was rejected (§5.6): it reopens a closed
/// decision and asks a payload-level addressing contract to be guessed from a
/// single instance.
///
/// This is the first block whose content is **nested**: each tab carries its
/// own list of product-card items (`products`), so `item_schema` stops being a
/// flat list of flat maps here. That nested contract is the real work §5.6
/// names, not the tabs.
///
/// ## What a tab carries (§5.6 Q1, settled)
/// A `label`, a `thumbnail`, a `starting_price` string, and its own `products`.
/// Not arbitrary blocks — one instance is not enough to generalise a
/// tab→block protocol (G2).
///
/// ## Where per-tab items live (§5.6 Q2, settled)
/// Curated, nested under each tab. Not queried-per-tab: the named-query layer
/// cannot do a query per tab yet (§5.6).
///
/// ## Responsive by reflow, not scale
/// The tab row reflows (tab widths distribute across the width) and the rail
/// reflows (card width is a token). Nothing multiplies by `width / ref` — the
/// trap doc 12 §10.3 names, and what the bespoke party pair did.
class TabStripBlock extends StatefulWidget {
  const TabStripBlock({super.key, required this.section, this.onAction});

  final SectionModel section;

  /// Invoked with a product card's `action` map when a card in the rail is
  /// tapped.
  final void Function(Map<String, Object?> action)? onAction;

  /// The tab thumbnail's bundled fallback — the party collection thumbnail art.
  static const String tabFallbackAsset =
      'assets/shop/weekend_party_deals/collection_halloween.png';

  @override
  State<TabStripBlock> createState() => _TabStripBlockState();
}

class _TabStripBlockState extends State<TabStripBlock> {
  /// The selected tab. The composite owns this — which is the whole reason it
  /// is one block and not two: the tabs and the rail that follows them cannot be
  /// split without a selection channel between them.
  int _selected = 0;

  void _select(int index) {
    if (index == _selected) return;
    setState(() => _selected = index);
  }

  @override
  Widget build(BuildContext context) {
    final List<TabStripTab> tabs = TabStripTab.parseAll(widget.section.items);
    if (tabs.isEmpty) return const SizedBox.shrink();

    final int safe = _selected.clamp(0, tabs.length - 1);
    final TabStripTab selected = tabs[safe];
    final SectionStyle style = widget.section.style;
    final String? heading = blockText(widget.section.config, 'heading');
    final String? tagline = blockText(widget.section.config, 'tagline');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        if (style.showHeading && (heading != null || tagline != null)) ...<Widget>[
          BlockHeading(heading: heading, tagline: tagline),
          const SizedBox(height: 10),
        ],
        _TabRow(tabs: tabs, selected: safe, onSelect: _select),
        const SizedBox(height: 10),
        // The rail beneath the tabs, showing the selected tab's products. It is
        // the same `product_rail` block the catalogue already has — a tab strip
        // does not invent a second card widget, it drives the one that exists.
        // The `ValueKey` changes with the tab, so switching remounts the rail
        // and its scroll resets to the start, exactly as the bespoke pair did.
        if (selected.products.isNotEmpty)
          ProductRailBlock(
            key: ValueKey<int>(safe),
            section: SectionModel(
              uid: 'tab_${safe}_rail',
              type: 'product_rail',
              style: style,
              config: const <String, Object?>{},
              items: selected.products,
            ),
            onAction: widget.onAction,
          )
        else
          const SizedBox.shrink(),
      ],
    );
  }
}

/// One parsed tab. Nothing here can throw; an unusable row is dropped. A tab's
/// `products` are kept as the raw maps a `product_rail` re-parses, so the rail
/// is the same block whether the JSON came from a const payload or the server.
@immutable
class TabStripTab {
  const TabStripTab({
    required this.label,
    required this.thumbnail,
    this.startingPrice,
    required this.products,
  });

  final String label;
  final MediaRef thumbnail;
  final String? startingPrice;
  final List<Map<String, Object?>> products;

  static TabStripTab? parse(Map<String, Object?> row) {
    final String? label = blockText(row, 'label');
    final MediaRef? thumbnail =
        blockImage(row, 'thumbnail', TabStripBlock.tabFallbackAsset);

    if (label == null || thumbnail == null) return null;

    return TabStripTab(
      label: label,
      thumbnail: thumbnail,
      startingPrice: blockText(row, 'starting_price'),
      products: blockItems(row['products']),
    );
  }

  static List<TabStripTab> parseAll(List<Map<String, Object?>> rows) {
    final List<TabStripTab> tabs = <TabStripTab>[];
    for (final Map<String, Object?> row in rows) {
      final TabStripTab? tab = parse(row);
      if (tab != null) tabs.add(tab);
    }
    return tabs;
  }
}

/// The row of tabs. The selected tab is wider and on an accent ground — the
/// selection is the block's, and this is the only place it is shown.
class _TabRow extends StatelessWidget {
  const _TabRow({required this.tabs, required this.selected, required this.onSelect});

  final List<TabStripTab> tabs;
  final int selected;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 104,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const ClampingScrollPhysics(),
        itemCount: tabs.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (BuildContext context, int index) {
          final TabStripTab tab = tabs[index];
          final bool isSelected = index == selected;

          return GestureDetector(
            onTap: () => onSelect(index),
            behavior: HitTestBehavior.opaque,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeInOut,
              width: isSelected ? 132 : 108,
              decoration: BoxDecoration(
                color: isSelected
                    ? const Color(0xFFE6F5F1)
                    : const Color(0xFFF3F5F7),
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.all(6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: SizedBox(
                      height: 48,
                      width: double.infinity,
                      child: tab.thumbnail.build(fit: BoxFit.cover),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    tab.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF152033),
                    ),
                  ),
                  if (tab.startingPrice != null)
                    Text(
                      tab.startingPrice!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 10,
                        color: Color(0xFF8B95A8),
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
