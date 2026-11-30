/// Data model for one Services home category tile.
///
/// Kept independent of the widget tree so the grid can later be fed by an API
/// response without changing any layout code.
class ServicesCategoryData {
  const ServicesCategoryData({
    required this.label,
    required this.iconAsset,
    this.badge,
  });

  /// Visible text under the icon. Line breaks are handled by the item widget.
  final String label;

  /// Services-specific transparent PNG asset for the category icon.
  final String iconAsset;

  /// Optional small label shown beneath the text (used by "Ask Astro").
  final String? badge;

  static const String _iconBase = 'assets/services/category/icons';

  /// The 16 categories of the reference grid, in exact display order.
  static const List<ServicesCategoryData> items = <ServicesCategoryData>[
    ServicesCategoryData(
      label: 'B2b',
      iconAsset: '$_iconBase/services_category_b2b.png',
    ),
    ServicesCategoryData(
      label: 'Doctors',
      iconAsset: '$_iconBase/services_category_doctors.png',
    ),
    ServicesCategoryData(
      label: 'Travel',
      iconAsset: '$_iconBase/services_category_travel.png',
    ),
    ServicesCategoryData(
      label: 'Car Hire',
      iconAsset: '$_iconBase/services_category_car_hire.png',
    ),
    ServicesCategoryData(
      label: 'Beauty',
      iconAsset: '$_iconBase/services_category_beauty.png',
    ),
    ServicesCategoryData(
      label: 'Ask Astro',
      iconAsset: '$_iconBase/services_category_ask_astro.png',
      badge: 'Beta',
    ),
    ServicesCategoryData(
      label: 'Wedding\nPlanning',
      iconAsset: '$_iconBase/services_category_wedding_planning.png',
    ),
    ServicesCategoryData(
      label: 'Education',
      iconAsset: '$_iconBase/services_category_education.png',
    ),
    ServicesCategoryData(
      label: 'Packers &\nMovers',
      iconAsset: '$_iconBase/services_category_packers_movers.png',
    ),
    ServicesCategoryData(
      label: 'Repairs &\nServices',
      iconAsset: '$_iconBase/services_category_repairs_services.png',
    ),
    ServicesCategoryData(
      label: 'Gym',
      iconAsset: '$_iconBase/services_category_gym.png',
    ),
    ServicesCategoryData(
      label: 'Jobs',
      iconAsset: '$_iconBase/services_category_jobs.png',
    ),
    ServicesCategoryData(
      label: 'Loans',
      iconAsset: '$_iconBase/services_category_loans.png',
    ),
    ServicesCategoryData(
      label: 'Real Estate',
      iconAsset: '$_iconBase/services_category_real_estate.png',
    ),
    ServicesCategoryData(
      label: 'PG/Hostel',
      iconAsset: '$_iconBase/services_category_pg_hostel.png',
    ),
    ServicesCategoryData(
      label: 'Show More',
      iconAsset: '$_iconBase/services_category_show_more.png',
    ),
  ];

  /// Parses one category from a future API payload.
  factory ServicesCategoryData.fromJson(Map<String, dynamic> json) {
    return ServicesCategoryData(
      label: json['label'] as String,
      iconAsset: json['iconAsset'] as String,
      badge: json['badge'] as String?,
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
    'label': label,
    'iconAsset': iconAsset,
    'badge': badge,
  };
}
