import '../models/order_model.dart';

/// Static initial orders matching the reference screenshot and demonstration data.
final List<OrderModel> initialOrders = <OrderModel>[
  const OrderModel(
    id: 'ord_101',
    deliveryStatus: 'Arrived in 7 minutes',
    amount: '₹191',
    date: '18 Nov',
    time: '8:51 pm',
    products: <OrderProductItem>[
      OrderProductItem(
        id: 'p_medimix_body_wash',
        name: 'Medimix Ayurvedic Body Wash',
        thumbnailAsset: 'assets/shop/cart/your_wishlist/biotique_almond.png',
        price: '₹191',
      ),
    ],
  ),
  const OrderModel(
    id: 'ord_102',
    deliveryStatus: 'Arrived in 9 minutes',
    amount: '₹197',
    date: '24 Sep',
    time: '9:18 pm',
    products: <OrderProductItem>[
      OrderProductItem(
        id: 'p_whole_farm_cashews',
        name: 'Whole Farm Jumbo Roasted Cashews',
        thumbnailAsset:
            'assets/shop/category_sections/category_dry_fruits_cereals.png',
        price: '₹197',
      ),
    ],
  ),
  const OrderModel(
    id: 'ord_103',
    deliveryStatus: 'Arrived in 10 minutes',
    amount: '₹349',
    date: '07 Sep',
    time: '9:44 am',
    products: <OrderProductItem>[
      OrderProductItem(
        id: 'p_amul_cow_ghee',
        name: 'Amul Pure Cow Ghee Pouch',
        thumbnailAsset:
            'assets/shop/category_sections/category_oil_ghee_masala.png',
        price: '₹349',
      ),
    ],
  ),
  const OrderModel(
    id: 'ord_104',
    deliveryStatus: 'Arrived in 8 minutes',
    amount: '₹142',
    date: '14 Aug',
    time: '6:20 pm',
    products: <OrderProductItem>[
      OrderProductItem(
        id: 'p_farmley_date_bites',
        name: 'Farmley Date Bites Snack Pack',
        thumbnailAsset:
            'assets/shop/curated_gift_boxes/product_farmley_date_bites.png',
        price: '₹142',
      ),
    ],
  ),
  const OrderModel(
    id: 'ord_105',
    deliveryStatus: 'Arrived in 12 minutes',
    amount: '₹285',
    date: '29 Jul',
    time: '11:15 am',
    products: <OrderProductItem>[
      OrderProductItem(
        id: 'p_tea_coffee_drinks',
        name: 'Premium Tea & Filter Coffee Roast',
        thumbnailAsset:
            'assets/shop/category_sections/category_tea_coffee_milk_drinks.png',
        price: '₹285',
      ),
    ],
  ),
  const OrderModel(
    id: 'ord_106',
    deliveryStatus: 'Arrived in 6 minutes',
    amount: '₹99',
    date: '15 Jun',
    time: '4:30 pm',
    products: <OrderProductItem>[
      OrderProductItem(
        id: 'p_artisan_cookies',
        name: 'Artisanal Butter Cookies',
        thumbnailAsset:
            'assets/shop/category_sections/category_bakery_biscuits.png',
        price: '₹99',
      ),
    ],
  ),
];
