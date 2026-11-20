import '../models/deck_up_product_model.dart';

class DeckUpData {
  static const List<DeckUpProductModel> products = <DeckUpProductModel>[
    // Card 1: 3:13693
    DeckUpProductModel(
      id: 'deck_up_1',
      nodeId: '3:13693',
      imageAsset: 'assets/startup/deck_up_your_home/images/card_1_photo.png',
      packQuantity: '30 pcs',
      unitPrice: '₹3.30/pc',
      price: '₹99',
      originalPrice: '₹249',
      hasPriceDropTicket: false,
      offerText: '₹150 OFF',
      title: 'IRIS Tea Light\nCandles\n(Unscented)',
      featureTags: <String>[
        'Paraffin Wax',
        'Long Lasting',
        '4.5" x 5" x 7.4"',
      ],
      deliveryTime: '8 mins',
      stockCount: '3 left',
      discoveryActionLabel: 'See more like this',
    ),
    // Card 2: 3:13750
    DeckUpProductModel(
      id: 'deck_up_2',
      nodeId: '3:13750',
      imageAsset: 'assets/startup/deck_up_your_home/images/card_2_photo.png',
      packQuantity: '50 pcs',
      unitPrice: '₹2.98/pc',
      price: '₹149',
      originalPrice: '₹599',
      hasPriceDropTicket: true,
      offerText: 'Price Drop',
      title: 'IRIS Tea Light\nCandles\n(Unscented)',
      featureTags: <String>[
        'Paraffin Wax',
        'Long Lasting',
        '2.5 Hrs Burn Time',
      ],
      deliveryTime: '8 mins',
      stockCount: '2 left',
      discoveryActionLabel: 'See more like this',
    ),
    // Card 3: 3:13818
    DeckUpProductModel(
      id: 'deck_up_3',
      nodeId: '3:13818',
      imageAsset: 'assets/startup/deck_up_your_home/images/card_3_photo.png',
      packQuantity: '30 pcs',
      unitPrice: '₹3.30/pc',
      price: '₹99',
      originalPrice: '₹299',
      hasPriceDropTicket: true,
      offerText: 'Price Drop',
      title: 'Tea Light Candles\nby Shubh\nSanskaar',
      featureTags: <String>[
        '1.1"',
        'Non-Toxic',
        'Paraffin Wax',
        '1-1.5 Hrs Burn Ti...',
      ],
      deliveryTime: '8 mins',
      stockCount: null,
      discoveryActionLabel: 'See more like this',
    ),
    // Card 4: 3:13883
    DeckUpProductModel(
      id: 'deck_up_4',
      nodeId: '3:13883',
      imageAsset: 'assets/startup/deck_up_your_home/images/card_4_photo.png',
      packQuantity: '6 Batteries',
      unitPrice: null,
      price: '₹199',
      originalPrice: '₹499',
      hasPriceDropTicket: true,
      offerText: 'Price Drop',
      title: 'LED Tea Light\nParaffin Candles',
      featureTags: <String>[
        '6 pcs',
        'Butterfly',
        'Long Lasting',
      ],
      promotionText: '3% OFF',
      deliveryTime: '8 mins',
      stockCount: null,
      discoveryActionLabel: 'See more like this',
    ),
  ];
}
