import 'package:flutter/material.dart';

import '../product_list/navigation_helper.dart';

/// "Upcoming events" section — exact implementation of Figma layer
/// `Upcoming events` (node `10:5693`) from file `home screen`, page
/// `Page 2` ("Shopping app — Gifting").
///
/// Figma geometry (400 × 134 at the 400px reference width):
/// - Section frame `10:5693`: 400 × 134, fill `#EBEBDF`, clips content.
///   The background artwork — the beige fill plus the 30 `Scalloped edge`
///   ellipses (`10:5694`–`10:5723`, 21 × 12 white ellipses in two rows at
///   y = −6 and y = 128, 28px apart) — is exported as ONE PNG
///   (`upcoming_events_background.png`, 3× = 1200 × 402) and rendered
///   full-bleed. It is not recreated with painters or clip paths.
/// - Section heading `10:5724`: 292 × 17 at (54, 27), horizontal, gap 9,
///   cross-axis centered, left-aligned inside its fixed 292px width:
///   52 × 1 rule `#94958B` (`10:5725`), text `UPCOMING EVENTS` (`10:5726`,
///   Inter Bold 12px, letter-spacing 3px, `#33382D`), 52 × 1 rule
///   (`10:5727`).
/// - Events carousel `10:5728`: 502 × 64 at (13, 51), horizontal, gap 14,
///   clips content. Horizontally scrollable in Flutter; at rest the third
///   card is clipped by the section's right edge exactly as in Figma.
/// - Event card `10:5729` / `10:5736` / `10:5743`: 158 × 64, fill
///   `#F8F8FC`, radius 13, padding 4, horizontal, gap 10, cross-axis
///   centered, clips content:
///   - Festival illustration (`10:5730` / `10:5737` / `10:5744`):
///     54 × 56, exported Figma crops of the sprite sheet rectangle.
///   - Event details (`10:5732` / `10:5739` / `10:5746`): 65 × 48,
///     vertical, gap 5:
///     - Event date (`10:5733` / `10:5740` / `10:5747`): Inter Regular
///       9px, letter-spacing 0.3px, `#A18E45`, top at y = 0.
///     - Event title (`10:5734` / `10:5741` / `10:5748`): Inter Bold
///       13px / 16px line height, `#303333`, top at y = 16.
///   - Chevron right (`10:5946` / `10:5949` / `10:5952`): 11 × 11
///     centered vertically, exported Figma vector (2.75 × 5.5 path,
///     stroke `#81858B` 1.6px).
///
/// The third card (`10:5743`) has empty date and title text nodes in
/// Figma — they stay empty here; nothing is invented.
///
/// Rendered only in the non-"All" category content, immediately after
/// [TopBuysSection] (see `lib/Shop/screen.dart`). All measurements scale
/// linearly with the section width (rendered width / 400).
class UpcomingEventsSection extends StatelessWidget {
  const UpcomingEventsSection({
    super.key,
    this.events = kUpcomingEvents,
  });

  /// Figma reference width of the section frame.
  static const double referenceWidth = 400.0;

  /// Figma reference height of the section frame.
  static const double referenceHeight = 134.0;

  /// Background artwork exported from Figma (fill + scalloped edges only).
  static const String backgroundAsset =
      'assets/shop/upcoming_events/upcoming_events_background.png';

  /// Events in Figma layer order (`10:5729`, `10:5736`, `10:5743`).
  final List<UpcomingEvent> events;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double width = constraints.maxWidth;
        final double scale = width / referenceWidth;

        return SizedBox(
          width: width,
          height: referenceHeight * scale,
          child: Stack(
            clipBehavior: Clip.hardEdge,
            children: <Widget>[
              // Complete background artwork — beige fill + scalloped edges —
              // as one exported PNG, full-bleed 400 × 134 in Figma units.
              Positioned.fill(
                child: Image.asset(
                  backgroundAsset,
                  fit: BoxFit.fill,
                  semanticLabel: 'Upcoming events background',
                ),
              ),
              _SectionHeading(scale: scale),
              Positioned(
                left: 13 * scale,
                top: 51 * scale,
                right: 0,
                height: 64 * scale,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  physics: const ClampingScrollPhysics(),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      for (int i = 0; i < events.length; i++) ...<Widget>[
                        if (i > 0) SizedBox(width: 14 * scale),
                        GestureDetector(
                          onTap: () => openProductListScreen(context),
                          behavior: HitTestBehavior.opaque,
                          child: UpcomingEventCard(event: events[i], scale: scale),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// Centered section heading (`10:5724`): rule — title — rule.
class _SectionHeading extends StatelessWidget {
  const _SectionHeading({required this.scale});

  final double scale;

  // Figma geometry (design units at the 400px reference width).
  static const double frameLeft = 54;
  static const double frameTop = 27;
  static const double frameWidth = 292;
  static const double frameHeight = 17;
  static const double ruleWidth = 52;
  static const double ruleHeight = 1;
  static const double ruleTop = 8; // (17 − 1) / 2
  static const double textLeft = 61; // 52 rule + 9 gap
  static const double textTop = 1; // (17 − 15) / 2
  static const double secondRuleLeft = 231; // Figma `Heading rule` x
  static const double fontSize = 12;
  static const double lineHeight = 15;
  static const double letterSpacing = 3;

  static const Color ruleColor = Color(0xFF94958B);
  static const Color textColor = Color(0xFF33382D);

  @override
  Widget build(BuildContext context) {
    // Figma lays this frame out with auto-layout (rule — 9 — title — 9 —
    // rule, 9px trailing slack). The rules are pinned to their exact Figma
    // offsets instead of relying on the title's measured width, because
    // Flutter's Inter metrics differ slightly from Figma's text engine and
    // would otherwise shift the second rule. The frame clips like Figma.
    return Positioned(
      left: frameLeft * scale,
      top: frameTop * scale,
      width: frameWidth * scale,
      height: frameHeight * scale,
      child: Stack(
        clipBehavior: Clip.hardEdge,
        children: <Widget>[
          Positioned(
            left: 0,
            top: ruleTop * scale,
            child: _rule(),
          ),
          Positioned(
            left: textLeft * scale,
            top: textTop * scale,
            child: Text(
              'UPCOMING EVENTS',
              maxLines: 1,
              style: TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w700, // Inter Bold
                fontSize: fontSize * scale,
                height: lineHeight / fontSize, // 15 / 12
                letterSpacing: letterSpacing * scale,
                color: textColor,
              ),
            ),
          ),
          Positioned(
            left: secondRuleLeft * scale,
            top: ruleTop * scale,
            child: _rule(),
          ),
        ],
      ),
    );
  }

  Widget _rule() {
    return Container(
      width: ruleWidth * scale,
      height: ruleHeight * scale,
      color: ruleColor,
    );
  }
}

/// One event card (`10:5729` / `10:5736` / `10:5743`): illustration,
/// date + title, chevron.
class UpcomingEventCard extends StatelessWidget {
  const UpcomingEventCard({
    super.key,
    required this.event,
    required this.scale,
  });

  final UpcomingEvent event;

  /// Geometry scale factor: rendered width / 400 (Figma reference width).
  final double scale;

  // Figma card geometry (design units at the 400px reference width).
  static const double cardWidth = 158;
  static const double cardHeight = 64;
  static const double cardRadius = 13;
  static const double cardPadding = 4;
  static const double contentGap = 10;
  static const double illustrationWidth = 54;
  static const double illustrationHeight = 56;
  static const double detailsWidth = 65;
  static const double detailsHeight = 48;
  static const double dateHeight = 11;
  static const double titleTop = 16;
  static const double chevronSize = 11;
  static const double chevronAssetSize = 44; // exported at 4×

  static const Color cardFill = Color(0xFFF8F8FC);
  static const Color dateColor = Color(0xFFA18E45);
  static const Color titleColor = Color(0xFF303333);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: cardWidth * scale,
      height: cardHeight * scale,
      padding: EdgeInsets.all(cardPadding * scale),
      decoration: BoxDecoration(
        color: cardFill,
        borderRadius: BorderRadius.circular(cardRadius * scale),
      ),
      clipBehavior: Clip.hardEdge,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          SizedBox(
            width: illustrationWidth * scale,
            height: illustrationHeight * scale,
            child: Image.asset(
              event.illustration,
              fit: BoxFit.fill,
              semanticLabel: event.title.replaceAll('\n', ' ').trim().isEmpty
                  ? null
                  : event.title.replaceAll('\n', ' '),
            ),
          ),
          SizedBox(width: contentGap * scale),
          SizedBox(
            width: detailsWidth * scale,
            height: detailsHeight * scale,
            child: Stack(
              clipBehavior: Clip.hardEdge,
              children: <Widget>[
                Positioned(
                  left: 0,
                  top: 0,
                  child: Text(
                    event.date,
                    maxLines: 1,
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w400, // Inter Regular
                      fontSize: 9 * scale,
                      height: dateHeight / 9, // Figma AUTO line height = 11
                      letterSpacing: 0.3 * scale,
                      color: dateColor,
                    ),
                  ),
                ),
                Positioned(
                  left: 0,
                  top: titleTop * scale,
                  width: detailsWidth * scale,
                  child: Text(
                    event.title,
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700, // Inter Bold
                      fontSize: 13 * scale,
                      height: 16 / 13, // Figma line height 16px
                      letterSpacing: 0,
                      color: titleColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: contentGap * scale),
          SizedBox(
            width: chevronSize * scale,
            height: chevronSize * scale,
            child: Image.asset(
              eventChevronAsset,
              fit: BoxFit.fill,
            ),
          ),
        ],
      ),
    );
  }

  /// Exported Figma chevron vector (`10:5946`, 11 × 11 at 4× = 44 × 44).
  static const String eventChevronAsset =
      'assets/shop/upcoming_events/event_chevron_right.png';
}

/// One event card's content — exact Figma data, no invented values.
class UpcomingEvent {
  const UpcomingEvent({
    required this.id,
    required this.date,
    required this.title,
    required this.illustration,
  });

  /// Figma card node id (stable identifier for tests/data sources).
  final String id;

  /// Date label exactly as rendered (`29 OCT, THU`); empty when Figma's
  /// text node is empty (third card).
  final String date;

  /// Event title exactly as rendered, including Figma's line break
  /// (`Karva\nChauth`); empty when Figma's text node is empty.
  final String title;

  /// Exported Figma illustration crop (`Festival illustration` frame).
  final String illustration;
}

/// The three cards of Figma layer `Events carousel` (`10:5728`), in layer
/// order. Text content is exactly what the Figma text nodes contain —
/// the third card has empty date/title nodes and keeps them empty.
const List<UpcomingEvent> kUpcomingEvents = <UpcomingEvent>[
  UpcomingEvent(
    id: '10:5729',
    date: '29 OCT, THU',
    title: 'Karva\nChauth',
    illustration: 'assets/shop/upcoming_events/event_karva_chauth.png',
  ),
  UpcomingEvent(
    id: '10:5736',
    date: '8 NOV, SUN',
    title: 'Diwali',
    illustration: 'assets/shop/upcoming_events/event_diwali.png',
  ),
  UpcomingEvent(
    id: '10:5743',
    date: '',
    title: '',
    illustration: 'assets/shop/upcoming_events/event_puja_thali.png',
  ),
];
