/// A single Beauty and Grooming card. The artwork (including its gradient and
/// white label) is extracted verbatim from the reference screenshot.
class ServicesBeautyItem {
  const ServicesBeautyItem({required this.asset, required this.label});

  final String asset;
  final String label;
}

class ServicesBeautyData {
  ServicesBeautyData._();

  static const String assetDirectory =
      'assets/services/draggable_section/beauty_and_grooming/';

  static const List<ServicesBeautyItem> items = <ServicesBeautyItem>[
    ServicesBeautyItem(
      asset: '${assetDirectory}beauty_parlour.png',
      label: 'PARLOUR',
    ),
    ServicesBeautyItem(asset: '${assetDirectory}beauty_spa.png', label: 'SPA'),
    ServicesBeautyItem(
      asset: '${assetDirectory}beauty_clinics.png',
      label: 'BEAUTY\nCLINICS',
    ),
    ServicesBeautyItem(
      asset: '${assetDirectory}beauty_makeup.png',
      label: 'MAKEUP',
    ),
  ];

  /// Reference screenshot is 1080 px wide; all geometry scales with width.
  static const double referenceWidth = 1080;
  static const double horizontalInset = 42;
  static const double cardGap = 28;
  static const double cardWidth = 228;
  static const double cardHeight = 322;
  static const double cornerRadius = 14;
  static const double titleToCards = 46;
}
