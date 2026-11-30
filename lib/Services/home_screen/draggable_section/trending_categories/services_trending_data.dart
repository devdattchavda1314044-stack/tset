/// Trending category card shown in the horizontally scrolling row.
class ServicesTrendingCategory {
  const ServicesTrendingCategory({
    required this.asset,
    required this.name,
    required this.searches,
  });

  final String asset;
  final String name;
  final String searches;
}

class ServicesTrendingData {
  ServicesTrendingData._();

  static const String assetDirectory =
      'assets/services/draggable_section/trending_categories/';

  static const List<ServicesTrendingCategory> items =
      <ServicesTrendingCategory>[
        ServicesTrendingCategory(
          asset: '${assetDirectory}trending_car_rental.png',
          name: 'Car Rental',
          searches: '256 Searches',
        ),
        ServicesTrendingCategory(
          asset: '${assetDirectory}trending_taxi_services.png',
          name: 'Taxi Services',
          searches: '368 Searches',
        ),
        ServicesTrendingCategory(
          asset: '${assetDirectory}trending_restaurants.png',
          name: 'Restaurants',
          searches: '250 Searches',
        ),
      ];

  static const double referenceWidth = 1080;
  static const double horizontalInset = 42;
  static const double cardGap = 26;
  static const double cardWidth = 310;
  static const double cardHeight = 323;
  static const double cornerRadius = 12;
  static const double imageToName = 26;
  static const double nameToCount = 21;
}
