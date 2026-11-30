import '../../weekend_party_deals/party_collection_data.dart';
import '../../weekend_party_deals/party_product_data.dart';

/// Collection tabs shown in the Startup "Deal of Day" section.
///
/// Kept in a dedicated Startup data file so the Home Screen Weekend Party
/// Deals data can evolve independently.
abstract final class DealOfDayCollections {
  static const List<PartyCollectionData> items = <PartyCollectionData>[
    PartyCollectionData(
      startingPrice: 'Starting at ₹39',
      name: 'Halloween\nSpecials',
      thumbnailAsset:
          'assets/shop/weekend_party_deals/collection_halloween.png',
      width: 112,
      selected: false,
    ),
    PartyCollectionData(
      startingPrice: 'Starting at ₹19',
      name: 'Candy\nCorner',
      thumbnailAsset:
          'assets/shop/weekend_party_deals/collection_candy_corner.png',
      width: 112,
      selected: false,
    ),
    PartyCollectionData(
      startingPrice: 'Starting at ₹49',
      name: 'Card Party\n& Poker Sets',
      thumbnailAsset:
          'assets/shop/weekend_party_deals/collection_card_party.png',
      width: 112,
      selected: false,
    ),
  ];
}

/// Product groups shown in the Startup "Deal of Day" carousel.
///
/// Independent from [PartyProductGroups] on the Home Screen.
abstract final class DealOfDayProductGroups {
  static const List<PartyProductData> groupA = <PartyProductData>[
    PartyProductData(
      id: '3:2483',
      name: 'Fake Blood (Red) - Toyshine',
      packSize: '50 ml',
      imageAsset: 'assets/shop/weekend_party_deals/product_fake_blood.png',
      currentPrice: '₹49',
      hasYellowPriceBadge: true,
      originalPrice: '₹299',
      savings: '₹250 OFF',
      attributes: <String>['1.18" x 1.18" x 3.20"'],
      deliveryEstimate: '◉ 8 mins',
      stock: '▣ 1 left',
      relatedLabel: 'See more like this ›',
    ),
    PartyProductData(
      id: '3:2505',
      name: 'Picfest Fake Currency For Game Set',
      packSize: '1 pack',
      imageAsset: 'assets/shop/weekend_party_deals/product_fake_currency.png',
      currentPrice: '₹99',
      hasYellowPriceBadge: false,
      originalPrice: '₹450',
      attributes: <String>['Paper'],
      ratingStars: '★★★★☆',
      reviewCount: '4,009',
      deliveryEstimate: '◉ 8 mins',
      stock: '▣ 3 left',
      relatedLabel: 'See more like this ›',
    ),
    PartyProductData(
      id: '3:2529',
      name: 'Parax Halloween Skeleton Costume (Large)',
      packSize: '1 pc',
      imageAsset: 'assets/shop/weekend_party_deals/product_skeleton_costume.png',
      currentPrice: '₹229',
      hasYellowPriceBadge: true,
      originalPrice: '₹749',
      savings: '₹520 OFF',
      attributes: <String>['Fleece', '16 years'],
      deliveryEstimate: '◉ 8 mins',
      stock: '▣ 1 left',
      relatedLabel: "All Kid's Costumes ›",
    ),
  ];

  static const List<PartyProductData> groupB = <PartyProductData>[
    PartyProductData(
      id: 'candy-1',
      name: 'Halloween Candy Pumpkin Mix',
      packSize: '200 g',
      imageAsset:
          'assets/shop/festive/products/halloween_party/product_halloween_candy_pumpkin_2x.png',
      currentPrice: '₹19',
      hasYellowPriceBadge: true,
      originalPrice: '₹49',
      savings: '₹30 OFF',
      attributes: <String>['Assorted'],
      deliveryEstimate: '◉ 8 mins',
      stock: '▣ 5 left',
      relatedLabel: 'See more like this ›',
    ),
    PartyProductData(
      id: 'candy-2',
      name: 'Tea Light Candles Box',
      packSize: '10 pcs',
      imageAsset:
          'assets/shop/festive/products/tea_light_candles/product_tea_light_box.png',
      currentPrice: '₹29',
      hasYellowPriceBadge: false,
      originalPrice: '₹79',
      attributes: <String>['Unscented'],
      ratingStars: '★★★★★',
      reviewCount: '1,204',
      deliveryEstimate: '◉ 8 mins',
      stock: '▣ 12 left',
      relatedLabel: 'See more like this ›',
    ),
    PartyProductData(
      id: 'candy-3',
      name: 'Gold Votive Candle',
      packSize: '1 pc',
      imageAsset:
          'assets/shop/festive/products/bedsheets_decor_dining/product_gold_votive_candle_2x.png',
      currentPrice: '₹39',
      hasYellowPriceBadge: true,
      originalPrice: '₹99',
      savings: '₹60 OFF',
      attributes: <String>['Decorative'],
      deliveryEstimate: '◉ 8 mins',
      stock: '▣ 2 left',
      relatedLabel: 'See more like this ›',
    ),
  ];

  static const List<PartyProductData> groupC = <PartyProductData>[
    PartyProductData(
      id: 'card-1',
      name: 'Picfest Fake Currency For Game Set',
      packSize: '1 pack',
      imageAsset: 'assets/shop/weekend_party_deals/product_fake_currency.png',
      currentPrice: '₹49',
      hasYellowPriceBadge: true,
      originalPrice: '₹199',
      savings: '₹150 OFF',
      attributes: <String>['Paper'],
      deliveryEstimate: '◉ 8 mins',
      stock: '▣ 4 left',
      relatedLabel: 'See more like this ›',
    ),
    PartyProductData(
      id: 'card-2',
      name: 'Parax Halloween Skeleton Costume (Large)',
      packSize: '1 pc',
      imageAsset: 'assets/shop/weekend_party_deals/product_skeleton_costume.png',
      currentPrice: '₹149',
      hasYellowPriceBadge: false,
      originalPrice: '₹499',
      attributes: <String>['Fleece'],
      ratingStars: '★★★★☆',
      reviewCount: '892',
      deliveryEstimate: '◉ 8 mins',
      stock: '▣ 1 left',
      relatedLabel: "All Kid's Costumes ›",
    ),
    PartyProductData(
      id: 'card-3',
      name: 'Fake Blood (Red) - Toyshine',
      packSize: '100 ml',
      imageAsset: 'assets/shop/weekend_party_deals/product_fake_blood.png',
      currentPrice: '₹79',
      hasYellowPriceBadge: true,
      originalPrice: '₹299',
      savings: '₹220 OFF',
      attributes: <String>['1.18" x 1.18" x 3.20"'],
      deliveryEstimate: '◉ 8 mins',
      stock: '▣ 3 left',
      relatedLabel: 'See more like this ›',
    ),
  ];

  static List<PartyProductData> forIndex(int index) {
    switch (index) {
      case 0:
        return groupA;
      case 1:
        return groupB;
      case 2:
        return groupC;
      default:
        return groupA;
    }
  }
}
