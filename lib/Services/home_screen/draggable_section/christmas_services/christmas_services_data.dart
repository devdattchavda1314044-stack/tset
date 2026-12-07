import 'christmas_service_category.dart';
import 'christmas_service_provider.dart';

/// Static preview data for the Christmas Services section.
///
/// Development/mock data only. Replace [_allProviders] with a verified API/DB
/// repository result before production and keep [providersFor] as the single
/// lookup entry point used by the UI.
///
/// Every provider name, price, rating, review count and availability below is
/// sample data. Do not present these values as verified business information in
/// production.
abstract final class ChristmasServicesData {
  static const String topPicksCategoryId = 'top_picks';

  static const String _providerAssets =
      'assets/services/draggable_section/christmas_services/providers/';

  static const String _tailor1 = '${_providerAssets}tailor_1.jpg';
  static const String _tailor2 = '${_providerAssets}tailor_2.jpg';
  static const String _tailor3 = '${_providerAssets}tailor_3.jpg';
  static const String _tailor4 = '${_providerAssets}tailor_4.jpg';

  static const String _freelancer1 = '${_providerAssets}freelancer_1.jpg';
  static const String _freelancer2 = '${_providerAssets}freelancer_2.jpg';
  static const String _freelancer3 = '${_providerAssets}freelancer_3.jpg';
  static const String _freelancer4 = '${_providerAssets}freelancer_4.jpg';
  static const String _freelancer5 = '${_providerAssets}freelancer_5.png';

  static const String _electrician1 = '${_providerAssets}electrician_1.jpg';
  static const String _electrician2 = '${_providerAssets}electrician_2.jpg';
  static const String _electrician3 = '${_providerAssets}electrician_3.jpg';
  static const String _electrician4 = '${_providerAssets}electrician_4.jpg';

  static const String _plumber1 = '${_providerAssets}plumber_1.jpg';
  static const String _plumber2 = '${_providerAssets}plumber_2.jpg';
  static const String _plumber3 = '${_providerAssets}plumber_3.jpg';
  static const String _plumber4 = '${_providerAssets}plumber_4.jpg';

  static const String _carpenter1 = '${_providerAssets}carpenter_1.jpg';
  static const String _carpenter2 = '${_providerAssets}carpenter_2.jpg';
  static const String _carpenter3 = '${_providerAssets}carpenter_3.jpg';
  static const String _carpenter4 = '${_providerAssets}carpenter_4.jpg';

  static const String _photographer1 = '${_providerAssets}photographer_1.jpg';
  static const String _photographer2 = '${_providerAssets}photographer_2.jpg';
  static const String _photographer3 = '${_providerAssets}photographer_3.jpg';
  static const String _photographer4 = '${_providerAssets}photographer_4.jpg';

  static const String _event1 = '${_providerAssets}event_1.jpg';
  static const String _event2 = '${_providerAssets}event_2.jpg';
  static const String _event3 = '${_providerAssets}event_3.jpg';
  static const String _event4 = '${_providerAssets}event_4.jpg';

  static const String _cleaning1 = '${_providerAssets}cleaning_1.jpg';
  static const String _cleaning2 = '${_providerAssets}cleaning_2.jpg';
  static const String _cleaning3 = '${_providerAssets}cleaning_3.jpg';
  static const String _cleaning4 = '${_providerAssets}cleaning_4.jpg';
  static const String _cleaning5 = '${_providerAssets}cleaning_5.jpg';
  static const String _cleaning6 = '${_providerAssets}cleaning_6.png';

  static const String _repair1 = '${_providerAssets}repair_1.jpg';
  static const String _repair2 = '${_providerAssets}repair_2.jpg';

  static const List<ChristmasServiceCategory> categories =
      <ChristmasServiceCategory>[
        ChristmasServiceCategory(
          id: topPicksCategoryId,
          name: 'Top Picks',
          iconKey: 'workspace_premium',
        ),
        ChristmasServiceCategory(
          id: 'tailors',
          name: 'Tailors',
          iconKey: 'content_cut',
        ),
        ChristmasServiceCategory(
          id: 'freelancers',
          name: 'Freelancers',
          iconKey: 'laptop_mac',
        ),
        ChristmasServiceCategory(
          id: 'electricians',
          name: 'Electricians',
          iconKey: 'electrical_services',
        ),
        ChristmasServiceCategory(
          id: 'plumbers',
          name: 'Plumbers',
          iconKey: 'plumbing',
        ),
        ChristmasServiceCategory(
          id: 'carpenters',
          name: 'Carpenters',
          iconKey: 'carpenter',
        ),
        ChristmasServiceCategory(
          id: 'photographers',
          name: 'Photographers',
          iconKey: 'photo_camera',
        ),
        ChristmasServiceCategory(
          id: 'event_planners',
          name: 'Event Planners',
          iconKey: 'event_available',
        ),
        ChristmasServiceCategory(
          id: 'cleaning_services',
          name: 'Cleaning Services',
          iconKey: 'cleaning_services',
        ),
        ChristmasServiceCategory(
          id: 'home_repairs',
          name: 'Home Repairs',
          iconKey: 'home_repair_service',
        ),
      ];

  static final Map<String, String> _categoryNames = <String, String>{
    for (final ChristmasServiceCategory category in categories)
      category.id: category.name,
  };

  /// Display name for a provider's own category, not the selected top-picks tab.
  static String categoryNameFor(String categoryId) {
    return _categoryNames[categoryId] ?? '';
  }

  /// Assets used by the overlapping circular previews on the see-all button.
  static const List<String> seeAllPreviewAssets = <String>[
    _cleaning1,
    _tailor1,
    _event1,
  ];

  static const List<String> _topPickIds = <String>[
    'cleaning_glow',
    'tailor_north_star',
    'electric_voltfix',
    'photographer_frame_focus',
    'plumber_aquafix',
    'event_evergreen',
  ];

  static final Map<String, List<ChristmasServiceProvider>>
  _providersByCategory = _buildProviderGroups();

  static List<ChristmasServiceProvider> providersFor(String categoryId) {
    return _providersByCategory[categoryId] ??
        const <ChristmasServiceProvider>[];
  }

  static Map<String, List<ChristmasServiceProvider>> _buildProviderGroups() {
    final Map<String, List<ChristmasServiceProvider>> grouped =
        <String, List<ChristmasServiceProvider>>{};
    for (final ChristmasServiceProvider provider in _allProviders) {
      grouped
          .putIfAbsent(provider.categoryId, () => <ChristmasServiceProvider>[])
          .add(provider);
    }

    final Map<String, ChristmasServiceProvider> byId =
        <String, ChristmasServiceProvider>{
          for (final ChristmasServiceProvider provider in _allProviders)
            provider.id: provider,
        };
    grouped[topPicksCategoryId] = <ChristmasServiceProvider>[
      for (final String id in _topPickIds)
        if (byId[id] != null) byId[id]!,
    ];

    return <String, List<ChristmasServiceProvider>>{
      for (final MapEntry<String, List<ChristmasServiceProvider>> entry
          in grouped.entries)
        entry.key: List<ChristmasServiceProvider>.unmodifiable(entry.value),
    };
  }

  static final List<ChristmasServiceProvider>
  _allProviders = <ChristmasServiceProvider>[
    // ---------------------------------------------------------------- Tailors
    ChristmasServiceProvider(
      id: 'tailor_north_star',
      categoryId: 'tailors',
      relatedLabel: 'All tailors',
      providerName: 'North Star Tailors',
      serviceType: 'Custom stitching',
      description: 'Bespoke fits and precise festive alterations.',
      imageAssets: <String>[_tailor1, _tailor2, _tailor3],
      startingPrice: 349,
      rating: 4.8,
      reviewCount: 214,
      availability: 'Available today',
      tags: <String>['Home pickup', '7-day fit'],
    ),
    ChristmasServiceProvider(
      id: 'tailor_threadline',
      categoryId: 'tailors',
      relatedLabel: 'All tailors',
      providerName: 'Threadline Studio',
      serviceType: 'Blouse & kurta',
      description: 'Festive blouses, kurtas and family sets.',
      imageAssets: <String>[_tailor2, _tailor3, _tailor4],
      startingPrice: 299,
      rating: 4.7,
      reviewCount: 168,
      availability: 'Slots this week',
      tags: <String>['Custom fit', 'Ladies wear'],
    ),
    ChristmasServiceProvider(
      id: 'tailor_stitch_story',
      categoryId: 'tailors',
      relatedLabel: 'All tailors',
      providerName: 'Stitch & Story',
      serviceType: 'Bridal alterations',
      description: 'Careful bridal and occasion-wear alterations.',
      imageAssets: <String>[_tailor3, _tailor4, _tailor1],
      startingPrice: 599,
      rating: 4.9,
      reviewCount: 96,
      availability: 'Book 2 days ahead',
      tags: <String>['Bridal', 'Trial fitting'],
    ),
    ChristmasServiceProvider(
      id: 'tailor_fit_room',
      categoryId: 'tailors',
      relatedLabel: 'All tailors',
      providerName: 'The Fit Room',
      serviceType: 'Suit alterations',
      description: 'Sharp formal alterations with a quick turnaround.',
      imageAssets: <String>[_tailor4, _tailor1, _tailor2],
      startingPrice: 449,
      rating: 4.6,
      reviewCount: 132,
      availability: 'Available tomorrow',
      tags: <String>['Formalwear', 'Express'],
    ),

    // ------------------------------------------------------------ Freelancers
    ChristmasServiceProvider(
      id: 'freelance_meera',
      categoryId: 'freelancers',
      relatedLabel: 'All freelancers',
      providerName: 'Meera Designs',
      serviceType: 'Graphic design',
      description: 'Festive campaigns, invites and brand kits.',
      imageAssets: <String>[_freelancer5, _freelancer1, _freelancer4],
      startingPrice: 799,
      rating: 4.8,
      reviewCount: 187,
      availability: 'Available this week',
      tags: <String>['Branding', 'Remote'],
    ),
    ChristmasServiceProvider(
      id: 'freelance_pixelcraft',
      categoryId: 'freelancers',
      relatedLabel: 'All freelancers',
      providerName: 'PixelCraft Studio',
      serviceType: 'Web & app build',
      description: 'Small business sites and booking flows.',
      imageAssets: <String>[_freelancer3, _freelancer2, _freelancer4],
      startingPrice: 1499,
      rating: 4.7,
      reviewCount: 241,
      availability: 'Accepting projects',
      tags: <String>['Web', 'Apps'],
    ),
    ChristmasServiceProvider(
      id: 'freelance_wordworks',
      categoryId: 'freelancers',
      relatedLabel: 'All freelancers',
      providerName: 'WordWorks',
      serviceType: 'Content & copy',
      description: 'Product copy, social posts and festive campaigns.',
      imageAssets: <String>[_freelancer5, _freelancer3, _freelancer1],
      startingPrice: 499,
      rating: 4.6,
      reviewCount: 118,
      availability: 'Available today',
      tags: <String>['Copywriting', 'Social'],
    ),
    ChristmasServiceProvider(
      id: 'freelance_kavya',
      categoryId: 'freelancers',
      relatedLabel: 'All freelancers',
      providerName: 'Kavya Consulting',
      serviceType: 'Business consulting',
      description: 'Planning support for small festive businesses.',
      imageAssets: <String>[_freelancer1, _freelancer4, _freelancer2],
      startingPrice: 999,
      rating: 4.9,
      reviewCount: 154,
      availability: 'Consults on request',
      tags: <String>['Strategy', 'Advice'],
    ),

    // ----------------------------------------------------------- Electricians
    ChristmasServiceProvider(
      id: 'electric_voltfix',
      categoryId: 'electricians',
      relatedLabel: 'All electricians',
      providerName: 'VoltFix Electricals',
      serviceType: 'Wiring & repairs',
      description: 'Licensed electricians for festive lighting and repairs.',
      imageAssets: <String>[_electrician1, _electrician2, _electrician4],
      startingPrice: 199,
      rating: 4.8,
      reviewCount: 326,
      availability: 'Available today',
      tags: <String>['Licensed', 'Same-day'],
    ),
    ChristmasServiceProvider(
      id: 'electric_brightworks',
      categoryId: 'electricians',
      relatedLabel: 'All electricians',
      providerName: 'BrightWorks',
      serviceType: 'Switch & socket',
      description: 'Quick fixes for switches, sockets and fittings.',
      imageAssets: <String>[_electrician2, _electrician3, _electrician1],
      startingPrice: 149,
      rating: 4.7,
      reviewCount: 208,
      availability: 'Available today',
      tags: <String>['Quick fix', 'Verified'],
    ),
    ChristmasServiceProvider(
      id: 'electric_metro',
      categoryId: 'electricians',
      relatedLabel: 'All electricians',
      providerName: 'Metro Electric Co.',
      serviceType: 'Fan & appliance',
      description: 'Installation and repair for fans and appliances.',
      imageAssets: <String>[_electrician3, _electrician4, _electrician2],
      startingPrice: 249,
      rating: 4.6,
      reviewCount: 174,
      availability: 'Slots tomorrow',
      tags: <String>['Installation', 'Insured'],
    ),
    ChristmasServiceProvider(
      id: 'electric_safewire',
      categoryId: 'electricians',
      relatedLabel: 'All electricians',
      providerName: 'SafeWire Solutions',
      serviceType: 'Safety inspection',
      description: 'Home safety checks before the festive season.',
      imageAssets: <String>[_electrician4, _electrician1, _electrician3],
      startingPrice: 399,
      rating: 4.9,
      reviewCount: 143,
      availability: 'Book this week',
      tags: <String>['Inspection', 'Certified'],
    ),

    // -------------------------------------------------------------- Plumbers
    ChristmasServiceProvider(
      id: 'plumber_aquafix',
      categoryId: 'plumbers',
      relatedLabel: 'All plumbers',
      providerName: 'AquaFix Plumbing',
      serviceType: 'Leak & tap repair',
      description: 'Fast fixes for taps, leaks and blocked drains.',
      imageAssets: <String>[_plumber1, _plumber2, _plumber3],
      startingPrice: 179,
      rating: 4.8,
      reviewCount: 295,
      availability: 'Available today',
      tags: <String>['Same-day', 'Verified'],
    ),
    ChristmasServiceProvider(
      id: 'plumber_pipeworks',
      categoryId: 'plumbers',
      relatedLabel: 'All plumbers',
      providerName: 'PipeWorks',
      serviceType: 'Bathroom fittings',
      description: 'Taps, showers and bathroom fitting upgrades.',
      imageAssets: <String>[_plumber2, _plumber3, _plumber4],
      startingPrice: 299,
      rating: 4.7,
      reviewCount: 186,
      availability: 'Available tomorrow',
      tags: <String>['Fittings', 'Insured'],
    ),
    ChristmasServiceProvider(
      id: 'plumber_flowright',
      categoryId: 'plumbers',
      relatedLabel: 'All plumbers',
      providerName: 'FlowRight Services',
      serviceType: 'Drainage & blockage',
      description: 'Practical help for slow and blocked drains.',
      imageAssets: <String>[_plumber3, _plumber1, _plumber4],
      startingPrice: 249,
      rating: 4.6,
      reviewCount: 161,
      availability: 'Available today',
      tags: <String>['Drainage', 'Quick fix'],
    ),
    ChristmasServiceProvider(
      id: 'plumber_hydrocare',
      categoryId: 'plumbers',
      relatedLabel: 'All plumbers',
      providerName: 'HydroCare',
      serviceType: 'Tank & pump care',
      description: 'Water tank, pump and pressure maintenance.',
      imageAssets: <String>[_plumber4, _plumber2, _plumber1],
      startingPrice: 349,
      rating: 4.8,
      reviewCount: 122,
      availability: 'Book this week',
      tags: <String>['Pumps', 'Maintenance'],
    ),

    // ------------------------------------------------------------ Carpenters
    ChristmasServiceProvider(
      id: 'carpenter_woodcraft',
      categoryId: 'carpenters',
      relatedLabel: 'All carpenters',
      providerName: 'WoodCraft Interiors',
      serviceType: 'Modular furniture',
      description: 'Made-to-fit wardrobes, shelves and storage.',
      imageAssets: <String>[_carpenter2, _carpenter1, _carpenter3],
      startingPrice: 899,
      rating: 4.8,
      reviewCount: 176,
      availability: 'Consults this week',
      tags: <String>['Custom', 'Home visit'],
    ),
    ChristmasServiceProvider(
      id: 'carpenter_grain_saw',
      categoryId: 'carpenters',
      relatedLabel: 'All carpenters',
      providerName: 'Grain & Saw',
      serviceType: 'Custom carpentry',
      description: 'Solid-wood pieces built for your space.',
      imageAssets: <String>[_carpenter3, _carpenter4, _carpenter1],
      startingPrice: 749,
      rating: 4.7,
      reviewCount: 143,
      availability: 'Available next week',
      tags: <String>['Solid wood', 'Warranty'],
    ),
    ChristmasServiceProvider(
      id: 'carpenter_oakline',
      categoryId: 'carpenters',
      relatedLabel: 'All carpenters',
      providerName: 'Oakline Works',
      serviceType: 'Door & window',
      description: 'Sticking doors, frames and window repairs.',
      imageAssets: <String>[_carpenter1, _carpenter2, _carpenter4],
      startingPrice: 349,
      rating: 4.6,
      reviewCount: 198,
      availability: 'Available today',
      tags: <String>['Repairs', 'Same-day'],
    ),
    ChristmasServiceProvider(
      id: 'carpenter_woodsmith',
      categoryId: 'carpenters',
      relatedLabel: 'All carpenters',
      providerName: 'The Woodsmith',
      serviceType: 'Furniture restore',
      description: 'Restoring and polishing well-loved furniture.',
      imageAssets: <String>[_carpenter4, _carpenter3, _carpenter2],
      startingPrice: 599,
      rating: 4.9,
      reviewCount: 87,
      availability: 'Book this week',
      tags: <String>['Restoration', 'Polish'],
    ),

    // ---------------------------------------------------------- Photographers
    ChristmasServiceProvider(
      id: 'photographer_frame_focus',
      categoryId: 'photographers',
      relatedLabel: 'All photographers',
      providerName: 'Frame & Focus Studio',
      serviceType: 'Portraits & events',
      description: 'Warm, candid coverage for festive gatherings.',
      imageAssets: <String>[_photographer1, _photographer3, _photographer2],
      startingPrice: 1499,
      rating: 4.9,
      reviewCount: 203,
      availability: 'Weekend slots',
      tags: <String>['Event coverage', 'Edited photos'],
    ),
    ChristmasServiceProvider(
      id: 'photographer_lumen',
      categoryId: 'photographers',
      relatedLabel: 'All photographers',
      providerName: 'Lumen Stories',
      serviceType: 'Wedding photography',
      description: 'Story-led wedding and reception coverage.',
      imageAssets: <String>[_photographer2, _photographer4, _photographer1],
      startingPrice: 3999,
      rating: 4.8,
      reviewCount: 156,
      availability: 'Booking open',
      tags: <String>['Weddings', 'Albums'],
    ),
    ChristmasServiceProvider(
      id: 'photographer_shutter_lane',
      categoryId: 'photographers',
      relatedLabel: 'All photographers',
      providerName: 'Shutter Lane',
      serviceType: 'Product & brand',
      description: 'Clean product and campaign photography.',
      imageAssets: <String>[_photographer3, _photographer1, _photographer4],
      startingPrice: 999,
      rating: 4.7,
      reviewCount: 129,
      availability: 'Slots this week',
      tags: <String>['Studio', 'Brand'],
    ),
    ChristmasServiceProvider(
      id: 'photographer_golden_hour',
      categoryId: 'photographers',
      relatedLabel: 'All photographers',
      providerName: 'Golden Hour Media',
      serviceType: 'Pre-wedding & events',
      description: 'Natural, cinematic shoots at golden hour.',
      imageAssets: <String>[_photographer4, _photographer2, _photographer3],
      startingPrice: 2499,
      rating: 4.8,
      reviewCount: 111,
      availability: 'Available Sunday',
      tags: <String>['Outdoor', 'Cinematic'],
    ),

    // --------------------------------------------------------- Event Planners
    ChristmasServiceProvider(
      id: 'event_evergreen',
      categoryId: 'event_planners',
      relatedLabel: 'All event planners',
      providerName: 'Evergreen Event Co.',
      serviceType: 'Weddings & receptions',
      description: 'Planning, décor and on-day coordination.',
      imageAssets: <String>[_event1, _event2, _event3],
      startingPrice: 4999,
      rating: 4.9,
      reviewCount: 88,
      availability: 'Consults this week',
      tags: <String>['Full planning', 'Décor'],
    ),
    ChristmasServiceProvider(
      id: 'event_candlelight',
      categoryId: 'event_planners',
      relatedLabel: 'All event planners',
      providerName: 'Candlelight Celebrations',
      serviceType: 'Birthdays & parties',
      description: 'Warm private celebrations with thoughtful detail.',
      imageAssets: <String>[_event3, _event1, _event4],
      startingPrice: 1999,
      rating: 4.7,
      reviewCount: 74,
      availability: 'Available this month',
      tags: <String>['Party décor', 'Catering'],
    ),
    ChristmasServiceProvider(
      id: 'event_merry_bright',
      categoryId: 'event_planners',
      relatedLabel: 'All event planners',
      providerName: 'Merry & Bright Events',
      serviceType: 'Corporate & festive',
      description: 'Year-end parties, décor and festive theming.',
      imageAssets: <String>[_event2, _event4, _event1],
      startingPrice: 2999,
      rating: 4.8,
      reviewCount: 63,
      availability: 'Book 1 week ahead',
      tags: <String>['Corporate', 'Theming'],
    ),
    ChristmasServiceProvider(
      id: 'event_gathering',
      categoryId: 'event_planners',
      relatedLabel: 'All event planners',
      providerName: 'The Gathering Studio',
      serviceType: 'Décor & styling',
      description: 'Tablescapes, florals and styled corners.',
      imageAssets: <String>[_event4, _event3, _event2],
      startingPrice: 1499,
      rating: 4.6,
      reviewCount: 57,
      availability: 'Slots this week',
      tags: <String>['Styling', 'Rentals'],
    ),

    // ------------------------------------------------------ Cleaning Services
    ChristmasServiceProvider(
      id: 'cleaning_glow',
      categoryId: 'cleaning_services',
      relatedLabel: 'All cleaning services',
      providerName: 'Glow & Co. Cleaning',
      serviceType: 'Home deep cleaning',
      description: 'Room-by-room deep clean for the festive season.',
      imageAssets: <String>[_cleaning1, _cleaning2, _cleaning3],
      startingPrice: 599,
      rating: 4.8,
      reviewCount: 412,
      availability: 'Available today',
      tags: <String>['Deep clean', 'Eco supplies'],
    ),
    ChristmasServiceProvider(
      id: 'cleaning_freshnest',
      categoryId: 'cleaning_services',
      relatedLabel: 'All cleaning services',
      providerName: 'FreshNest Home Care',
      serviceType: 'Regular home cleaning',
      description: 'Reliable weekly cleaning for busy homes.',
      imageAssets: <String>[_cleaning3, _cleaning4, _cleaning1],
      startingPrice: 349,
      rating: 4.7,
      reviewCount: 318,
      availability: 'Available tomorrow',
      tags: <String>['Weekly', 'Trusted'],
    ),
    ChristmasServiceProvider(
      id: 'cleaning_purespace',
      categoryId: 'cleaning_services',
      relatedLabel: 'All cleaning services',
      providerName: 'PureSpace Experts',
      serviceType: 'Kitchen & bathroom',
      description: 'Degreasing and sanitising for wet areas.',
      imageAssets: <String>[_cleaning2, _cleaning5, _cleaning6],
      startingPrice: 499,
      rating: 4.8,
      reviewCount: 276,
      availability: 'Slots this week',
      tags: <String>['Sanitising', 'Kitchen'],
    ),
    ChristmasServiceProvider(
      id: 'cleaning_crystal',
      categoryId: 'cleaning_services',
      relatedLabel: 'All cleaning services',
      providerName: 'CrystalClean',
      serviceType: 'Sofa & carpet care',
      description: 'Gentle deep cleaning for upholstery and rugs.',
      imageAssets: <String>[_cleaning4, _cleaning5, _cleaning3],
      startingPrice: 449,
      rating: 4.6,
      reviewCount: 194,
      availability: 'Available this week',
      tags: <String>['Sofa', 'Carpet'],
    ),

    // ------------------------------------------------------------ Home Repairs
    ChristmasServiceProvider(
      id: 'repair_fixit',
      categoryId: 'home_repairs',
      relatedLabel: 'All home repairs',
      providerName: 'FixIt Home Services',
      serviceType: 'General handyman',
      description: 'Small fixes, mounting and seasonal maintenance.',
      imageAssets: <String>[_repair1, _repair2, _electrician1],
      startingPrice: 149,
      rating: 4.7,
      reviewCount: 287,
      availability: 'Available today',
      tags: <String>['Handyman', 'Same-day'],
    ),
    ChristmasServiceProvider(
      id: 'repair_homeguard',
      categoryId: 'home_repairs',
      relatedLabel: 'All home repairs',
      providerName: 'HomeGuard Repairs',
      serviceType: 'Plumbing & electrical',
      description: 'Two-trade fixes handled in a single visit.',
      imageAssets: <String>[_plumber1, _electrician2, _plumber2],
      startingPrice: 249,
      rating: 4.8,
      reviewCount: 211,
      availability: 'Available tomorrow',
      tags: <String>['Multi-trade', 'Verified'],
    ),
    ChristmasServiceProvider(
      id: 'repair_makeover',
      categoryId: 'home_repairs',
      relatedLabel: 'All home repairs',
      providerName: 'Makeover Menders',
      serviceType: 'Painting & wall repair',
      description: 'Patch, paint and finish worn walls and ceilings.',
      imageAssets: <String>[_carpenter1, _repair2, _carpenter2],
      startingPrice: 399,
      rating: 4.6,
      reviewCount: 163,
      availability: 'Book this week',
      tags: <String>['Painting', 'Finishing'],
    ),
    ChristmasServiceProvider(
      id: 'repair_allround',
      categoryId: 'home_repairs',
      relatedLabel: 'All home repairs',
      providerName: 'AllRound Maintenance',
      serviceType: 'Fixture & appliance',
      description: 'Appliance checks, fixture swaps and odd jobs.',
      imageAssets: <String>[_electrician3, _repair2, _plumber3],
      startingPrice: 299,
      rating: 4.7,
      reviewCount: 138,
      availability: 'Slots this week',
      tags: <String>['Appliances', 'Check-up'],
    ),
  ];
}
