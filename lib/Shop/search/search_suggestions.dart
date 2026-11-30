import 'package:flutter/material.dart';

import 'search_models.dart';

class SearchSuggestions extends StatelessWidget {
  const SearchSuggestions({
    super.key,
    required this.suggestions,
    required this.onTap,
  });

  final List<SearchSuggestion> suggestions;
  final ValueChanged<SearchSuggestion> onTap;

  static const double maxHeight = 215.0;

  @override
  Widget build(BuildContext context) {
    if (suggestions.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 12, 16, 6),
          child: Text(
            'Suggestions',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 13.0,
              fontWeight: FontWeight.w600,
              color: Color(0xFF596477),
            ),
          ),
        ),
        ConstrainedBox(
          constraints: const BoxConstraints(maxHeight: maxHeight),
          child: Scrollbar(
            thumbVisibility: suggestions.length > 4,
            child: ListView.separated(
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              physics: const ClampingScrollPhysics(),
              itemCount: suggestions.length,
              separatorBuilder: (_, _) => const Divider(
                height: 1,
                thickness: 0.8,
                indent: 56,
                color: Color(0xFFF1F1F3),
              ),
              itemBuilder: (BuildContext context, int index) {
                final SearchSuggestion suggestion = suggestions[index];
                return Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () => onTap(suggestion),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16.0,
                        vertical: 7.0,
                      ),
                      child: Row(
                        children: <Widget>[
                          _Leading(suggestion: suggestion),
                          const SizedBox(width: 12.0),
                          Expanded(
                            child: Text(
                              suggestion.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 13.5,
                                fontWeight: FontWeight.w500,
                                color: Color(0xFF333333),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8.0),
                          _Badge(kind: suggestion.kind),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        const Divider(height: 1, color: Color(0xFFE5E8EF)),
      ],
    );
  }
}

class _Leading extends StatelessWidget {
  const _Leading({required this.suggestion});

  final SearchSuggestion suggestion;

  @override
  Widget build(BuildContext context) {
    final String? image = suggestion.image;
    if (image == null || image.isEmpty) {
      IconData iconData = Icons.person_outline;
      if (suggestion.kind == SearchSuggestionKind.shop) {
        iconData = Icons.storefront_outlined;
      } else if (suggestion.kind == SearchSuggestionKind.product) {
        iconData = Icons.shopping_bag_outlined;
      }
      return Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          color: const Color(0xFFF6F7FA),
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: const Color(0xFFE5E8EF), width: 0.8),
        ),
        alignment: Alignment.center,
        child: Icon(iconData, color: const Color(0xFF596477), size: 16),
      );
    }
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        color: const Color(0xFFF6F7FA),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: const Color(0xFFE5E8EF), width: 0.8),
      ),
      alignment: Alignment.center,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: Image.asset(
          image,
          width: 22,
          height: 22,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({required this.kind});

  final SearchSuggestionKind kind;

  @override
  Widget build(BuildContext context) {
    Color bg;
    Color fg;
    String label;

    switch (kind) {
      case SearchSuggestionKind.shop:
        bg = const Color(0xFFFFF4E5);
        fg = const Color(0xFFB76E00);
        label = 'Shop';
        break;
      case SearchSuggestionKind.seller:
        bg = const Color(0xFFEBF3FF);
        fg = const Color(0xFF276FDF);
        label = 'Seller';
        break;
      case SearchSuggestionKind.product:
        bg = const Color(0xFFEAF8ED);
        fg = const Color(0xFF299C4C);
        label = 'Product';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontFamily: 'Inter',
          fontSize: 10.5,
          fontWeight: FontWeight.w600,
          color: fg,
        ),
      ),
    );
  }
}
