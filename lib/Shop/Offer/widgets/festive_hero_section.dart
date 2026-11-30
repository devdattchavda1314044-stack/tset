import 'package:flutter/material.dart';

class FestiveHeroSection extends StatelessWidget {
  const FestiveHeroSection({super.key, this.onShopNow});

  final VoidCallback? onShopNow;

  static const double referenceWidth = 1080.0;
  static const double figmaWidth = 843.6298828125;
  static const double figmaHeight = 589.9644165039062;
  static const String diffuserAsset =
      'assets/offer/festive_hero/diffuser_product_photography.png';
  static const String logoAsset = 'assets/offer/festive_hero/iris_logo.png';

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double scale = constraints.maxWidth / figmaWidth;
        final double width = figmaWidth * scale;
        final double height = figmaHeight * scale;
        return MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: TextScaler.noScaling),
          child: SizedBox(
            width: width,
            height: height,
            child: ClipRect(
              child: Stack(
                children: <Widget>[
                  const Positioned.fill(child: _HeroBackdrop()),
                  Positioned(
                    left: 405.4804 * scale,
                    top: 0,
                    width: 438.1495 * scale,
                    height: 589.9644 * scale,
                    child: Image.asset(diffuserAsset, fit: BoxFit.cover),
                  ),
                  Positioned(
                    left: 48.0427 * scale,
                    top: 51.8861 * scale,
                    width: 518.8612 * scale,
                    child: Text(
                      'Make every\ncorner festive',
                      style: TextStyle(
                        color: const Color(0xFF20211F),
                        fontFamily: 'Nunito Sans',
                        fontSize: 55.73 * scale,
                        fontWeight: FontWeight.w800,
                        height: 74.947 / 55.73,
                      ),
                    ),
                  ),
                  Positioned(
                    left: 48.0427 * scale,
                    top: 224.8399 * scale,
                    width: 422.7758 * scale,
                    child: Text(
                      'Fragrant decor\ngifts from Iris',
                      style: TextStyle(
                        color: const Color(0xFF242424),
                        fontFamily: 'Nunito Sans',
                        fontSize: 38.434 * scale,
                        fontWeight: FontWeight.w600,
                        height: 49.964 / 38.434,
                      ),
                    ),
                  ),
                  Positioned(
                    left: 48.0427 * scale,
                    top: 461.21 * scale,
                    width: 222.9182 * scale,
                    height: 82.6335 * scale,
                    child: Material(
                      color: const Color(0xFF20211F),
                      borderRadius: BorderRadius.circular(17.2954 * scale),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(17.2954 * scale),
                        onTap: onShopNow,
                        child: Center(
                          child: Text(
                            'Shop now',
                            style: TextStyle(
                              color: Colors.white,
                              fontFamily: 'Nunito Sans',
                              fontSize: 32.67 * scale,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 682.2064 * scale,
                    top: 44.1993 * scale,
                    width: 121.0676 * scale,
                    height: 126.8327 * scale,
                    child: Image.asset(diffuserAsset, fit: BoxFit.cover),
                  ),
                  Positioned(
                    left: 689.8932 * scale,
                    top: 49.9644 * scale,
                    width: 96.0854 * scale,
                    height: 115.3025 * scale,
                    child: Image.asset(logoAsset, fit: BoxFit.contain),
                  ),
                  Positioned(
                    left: 787.9003 * scale,
                    top: 48.0427 * scale,
                    child: Text(
                      '®',
                      style: TextStyle(
                        color: Colors.black,
                        fontFamily: 'Nunito Sans',
                        fontSize: 13.452 * scale,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _HeroBackdrop extends StatelessWidget {
  const _HeroBackdrop();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: <Color>[
            Color(0xFFCBB399),
            Color(0xFFD0BAA4),
            Color(0xFFD7BEA8),
            Color(0xFFE0CAB3),
          ],
          stops: <double>[0, 0.31, 0.63, 1],
        ),
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: <Color>[const Color(0x1F87735E), const Color(0x0087735E)],
          ),
        ),
      ),
    );
  }
}
