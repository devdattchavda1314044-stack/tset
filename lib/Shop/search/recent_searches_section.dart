import 'package:flutter/material.dart';

class RecentSearchesSection extends StatelessWidget {
  const RecentSearchesSection({
    super.key,
    required this.searches,
    required this.onSearchTap,
    required this.onRemoveTap,
    required this.onClearAllTap,
  });

  final List<String> searches;
  final ValueChanged<String> onSearchTap;
  final ValueChanged<String> onRemoveTap;
  final VoidCallback onClearAllTap;

  static const double referenceWidth = 1080.0;

  @override
  Widget build(BuildContext context) {
    if (searches.isEmpty) {
      return const SizedBox.shrink();
    }

    final double screenWidth = MediaQuery.sizeOf(context).width;
    final double scale = screenWidth / referenceWidth;

    return Padding(
      padding: EdgeInsets.fromLTRB(32 * scale, 24 * scale, 32 * scale, 8 * scale),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          // ── Section Header: Title + Clear All ─────────────────────────
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Text(
                'Recent Searches',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 40 * scale,
                  fontWeight: FontWeight.w700,
                  height: 52 / 40,
                  letterSpacing: -0.4 * scale,
                  color: const Color(0xFF363636),
                ),
              ),
              GestureDetector(
                onTap: onClearAllTap,
                behavior: HitTestBehavior.opaque,
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 4 * scale),
                  child: Text(
                    'Clear All',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 32 * scale,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFFE23744),
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 20 * scale),
          // ── Chips Wrap ───────────────────────────────────────────────
          Wrap(
            spacing: 20 * scale,
            runSpacing: 20 * scale,
            children: <Widget>[
              for (final String query in searches)
                _RecentSearchChip(
                  query: query,
                  scale: scale,
                  onTap: () => onSearchTap(query),
                  onRemove: () => onRemoveTap(query),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RecentSearchChip extends StatelessWidget {
  const _RecentSearchChip({
    required this.query,
    required this.scale,
    required this.onTap,
    required this.onRemove,
  });

  final String query;
  final double scale;
  final VoidCallback onTap;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FD),
        borderRadius: BorderRadius.circular(48 * scale),
        border: Border.all(
          color: const Color(0xFFE2E6EE),
          width: 1.0,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(48 * scale),
        child: InkWell(
          borderRadius: BorderRadius.circular(48 * scale),
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.fromLTRB(
              28 * scale,
              16 * scale,
              18 * scale,
              16 * scale,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                Icon(
                  Icons.history_rounded,
                  size: 38 * scale,
                  color: const Color(0xFF757F90),
                ),
                SizedBox(width: 16 * scale),
                Text(
                  query,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 32 * scale,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF333333),
                  ),
                ),
                SizedBox(width: 16 * scale),
                GestureDetector(
                  onTap: onRemove,
                  behavior: HitTestBehavior.opaque,
                  child: Padding(
                    padding: EdgeInsets.all(4 * scale),
                    child: Icon(
                      Icons.close_rounded,
                      size: 36 * scale,
                      color: const Color(0xFF969CA9),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
