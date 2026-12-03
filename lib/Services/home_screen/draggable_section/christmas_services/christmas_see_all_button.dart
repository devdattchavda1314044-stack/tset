import 'package:flutter/material.dart';

import 'christmas_services_style.dart';

/// White "See all services" row with overlapping provider previews.
class ChristmasSeeAllButton extends StatelessWidget {
  const ChristmasSeeAllButton({
    super.key,
    required this.scale,
    required this.previewAssets,
    required this.onTap,
  });

  final double scale;
  final List<String> previewAssets;
  final VoidCallback onTap;

  static const double _previewSize = 24;
  static const double _previewOverlap = 10;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: ChristmasServicesStyle.seeAllHorizontalInset * scale,
      ),
      child: Semantics(
        button: true,
        label: 'See all services',
        child: GestureDetector(
          onTap: onTap,
          behavior: HitTestBehavior.opaque,
          child: Container(
            height: ChristmasServicesStyle.seeAllHeight * scale,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12 * scale),
              boxShadow: <BoxShadow>[
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.13),
                  blurRadius: 5 * scale,
                  offset: Offset(0, 1.5 * scale),
                ),
              ],
            ),
            alignment: Alignment.center,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  _PreviewStack(scale: scale, assets: previewAssets),
                  SizedBox(width: 10 * scale),
                  Text(
                    'See all services',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 12.5 * scale,
                      height: 1.1,
                      fontWeight: FontWeight.w600,
                      color: ChristmasServicesStyle.seeAllText,
                    ),
                  ),
                  SizedBox(width: 3 * scale),
                  Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 12 * scale,
                    color: ChristmasServicesStyle.seeAllText,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _PreviewStack extends StatelessWidget {
  const _PreviewStack({required this.scale, required this.assets});

  final double scale;
  final List<String> assets;

  @override
  Widget build(BuildContext context) {
    final double size = ChristmasSeeAllButton._previewSize * scale;
    final double step =
        (ChristmasSeeAllButton._previewSize -
            ChristmasSeeAllButton._previewOverlap) *
        scale;
    final int count = assets.length > 3 ? 3 : assets.length;

    return SizedBox(
      width: count == 0 ? 0 : size + step * (count - 1),
      height: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          for (int index = 0; index < count; index++)
            Positioned(
              left: index * step,
              top: 0,
              child: Container(
                width: size,
                height: size,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFFE8EFE7),
                  border: Border.all(color: Colors.white, width: 1.6 * scale),
                ),
                child: ClipOval(
                  child: RepaintBoundary(
                    child: Image.asset(
                      assets[index],
                      fit: BoxFit.cover,
                      cacheWidth:
                          (size * MediaQuery.devicePixelRatioOf(context))
                              .round()
                              .clamp(1, 512)
                              .toInt(),
                      cacheHeight:
                          (size * MediaQuery.devicePixelRatioOf(context))
                              .round()
                              .clamp(1, 512)
                              .toInt(),
                      filterQuality: FilterQuality.medium,
                      errorBuilder:
                          (
                            BuildContext context,
                            Object error,
                            StackTrace? stackTrace,
                          ) {
                            return const Center(
                              child: Icon(
                                Icons.home_repair_service_rounded,
                                color: Color(0xFF7A9B86),
                                size: 13,
                              ),
                            );
                          },
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
