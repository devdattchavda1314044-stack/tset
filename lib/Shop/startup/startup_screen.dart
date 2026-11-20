import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'sections/deck_up_your_home_section.dart';
import 'sections/furnishing_dining_section.dart';
import 'sections/top_buys_section.dart';

/// Startup Screen entry point.
///
/// Figma root frame `3:13139` is 1080×3940.
/// Phase 1: `3:13140` — Furnishing and dining campaign (1080×1396).
/// Phase 2: `3:13408` — Top buys (1080×1350).
/// Phase 3: `3:13689` — Deck up your home for Diwali (1080×1194).
class StartupScreen extends StatelessWidget {
  const StartupScreen({
    super.key,
    this.isInShell = false,
    this.onBack,
  });

  /// When true, AppShell owns the bottom navigation bar.
  final bool isInShell;

  /// Optional back callback, used when embedded in a shell to return home.
  final VoidCallback? onBack;

  static const double figmaWidth = 1080.0;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: const Color(0xFFFEF5E4),
        body: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            final double scale = constraints.maxWidth / figmaWidth;
            return MediaQuery(
              data: MediaQuery.of(context).copyWith(
                textScaler: TextScaler.noScaling,
              ),
              child: SingleChildScrollView(
                physics: const ClampingScrollPhysics(),
                child: Column(
                  children: <Widget>[
                    FurnishingDiningSection(
                      scale: scale,
                      onBack: onBack,
                    ),
                    TopBuysSection(
                      scale: scale,
                    ),
                    DeckUpYourHomeSection(
                      scale: scale,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
