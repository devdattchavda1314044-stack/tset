/// Rent & Hire category. Labels are rendered as Flutter text below the image.
class ServicesRentItem {
  const ServicesRentItem({required this.asset, required this.label});

  final String asset;
  final String label;
}

class ServicesRentData {
  ServicesRentData._();

  static const String assetDirectory =
      'assets/services/draggable_section/rent_and_hire/';

  static const List<ServicesRentItem> items = <ServicesRentItem>[
    ServicesRentItem(
      asset: '${assetDirectory}rent_hire_vehicles.png',
      label: 'HIRE\nVEHICLES',
    ),
    ServicesRentItem(
      asset: '${assetDirectory}rent_clothes.png',
      label: 'RENT\nCLOTHES',
    ),
    ServicesRentItem(
      asset: '${assetDirectory}rent_furniture.png',
      label: 'RENT\nFURNITURE',
    ),
    ServicesRentItem(
      asset: '${assetDirectory}rent_appliance.png',
      label: 'RENT\nAPPLIANCE',
    ),
  ];

  static const double referenceWidth = 1080;
  static const double horizontalInset = 42;
  static const double cardGap = 28;
  static const double cardWidth = 232;
  static const double cardHeight = 325;
  static const double cornerRadius = 14;
  static const double imageToLabel = 40;
}
