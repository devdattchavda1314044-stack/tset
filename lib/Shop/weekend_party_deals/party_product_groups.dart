import 'party_product_data.dart';

class PartyProductGroups {
  static const List<PartyProductData> groupA = [
    PartyProductData(
      id: '3:2483',
      name: 'Fake Blood (Red) - Toyshine',
      packSize: '50 ml',
      imageAsset: 'assets/shop/weekend_party_deals/product_fake_blood.png',
      currentPrice: '₹49',
      hasYellowPriceBadge: true,
      originalPrice: '₹299',
      savings: '₹250 OFF',
      attributes: ['1.18" x 1.18" x 3.20"'],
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
      attributes: ['Paper'],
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
      attributes: ['Fleece', '16 years'],
      deliveryEstimate: '◉ 8 mins',
      stock: '▣ 1 left',
      relatedLabel: "All Kid's Costumes ›",
    ),
  ];

  static const List<PartyProductData> groupB = [
    PartyProductData(
      id: 'candy-1',
      name: 'Halloween Candy Pumpkin Mix',
      packSize: '200 g',
      imageAsset: 'assets/shop/festive/products/halloween_party/product_halloween_candy_pumpkin_2x.png',
      currentPrice: '₹19',
      hasYellowPriceBadge: true,
      originalPrice: '₹49',
      savings: '₹30 OFF',
      attributes: ['Assorted'],
      deliveryEstimate: '◉ 8 mins',
      stock: '▣ 5 left',
      relatedLabel: 'See more like this ›',
    ),
    PartyProductData(
      id: 'candy-2',
      name: 'Tea Light Candles Box',
      packSize: '10 pcs',
      imageAsset: 'assets/shop/festive/products/tea_light_candles/product_tea_light_box.png',
      currentPrice: '₹29',
      hasYellowPriceBadge: false,
      originalPrice: '₹79',
      attributes: ['Unscented'],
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
      imageAsset: 'assets/shop/festive/products/bedsheets_decor_dining/product_gold_votive_candle_2x.png',
      currentPrice: '₹39',
      hasYellowPriceBadge: true,
      originalPrice: '₹99',
      savings: '₹60 OFF',
      attributes: ['Decorative'],
      deliveryEstimate: '◉ 8 mins',
      stock: '▣ 2 left',
      relatedLabel: 'See more like this ›',
    ),
  ];

  static const List<PartyProductData> groupC = [
    PartyProductData(
      id: 'card-1',
      name: 'Picfest Fake Currency For Game Set',
      packSize: '1 pack',
      imageAsset: 'assets/shop/weekend_party_deals/product_fake_currency.png',
      currentPrice: '₹49',
      hasYellowPriceBadge: true,
      originalPrice: '₹199',
      savings: '₹150 OFF',
      attributes: ['Paper'],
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
      attributes: ['Fleece'],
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
      attributes: ['1.18" x 1.18" x 3.20"'],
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
