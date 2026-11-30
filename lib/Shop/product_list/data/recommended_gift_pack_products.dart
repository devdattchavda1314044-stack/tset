import 'package:flutter/material.dart';

import '../models/product_list_item.dart';

/// Recommended product grid data rendered after the Promotional Slider
/// on the Product List screen.
///
/// Keeps data separate and API-ready while mirroring the top gift pack grid's
/// visual design, images, prices, discounts, and ratings.
const List<ProductListItem> recommendedGiftPackProducts = [
  // Row 1, Column 1: Happilo Dhamaka
  ProductListItem(
    id: '3:1767',
    name: 'Happilo Dhamaka\nDiwali Dry Fruits\nGift Pack',
    packQuantity: '245 g',
    imageAsset: 'assets/shop/product_list/products/product_1.png',
    imageAssets: <String>[
      'assets/shop/product_list/products/product_1.png',
      'assets/shop/product_list/products/product_2.png',
      'assets/shop/product_list/products/product_3.png',
    ],
    salePrice: '₹699',
    mrp: '₹1,200',
    discount: '₹501 OFF',
    rating: 5.0,
    ratingCount: '563',
    deliveryTime: '8 mins',
    stockLeft: '3 left',
    isVegetarian: true,
    isAd: true,
    optionsText: '2 options',
  ),

  // Row 1, Column 2: Farmley Classic Delight Date Bites
  ProductListItem(
    id: '3:1802',
    name: 'Farmley Classic\nDelight Date Bites',
    packQuantity: '200 g',
    imageAsset: 'assets/shop/product_list/products/product_2.png',
    salePrice: '₹331',
    mrp: '₹425',
    discount: '22% OFF on MRP',
    unitPrice: '₹160/100 g',
    rating: 5.0,
    ratingCount: '22,432',
    deliveryTime: '8 mins',
    isVegetarian: true,
    productBadgeText: 'Trending',
    productBadgeColor: Color(0xFFE92744),
    productBadgeBgColor: Color(0xFFFFF3F1),
  ),

  // Row 1, Column 3: Happilo Dry Fruit Potli
  ProductListItem(
    id: '3:1834',
    name: 'Happilo Dry Fruit\nPotli',
    packQuantity: '500 g',
    imageAsset: 'assets/shop/product_list/products/product_3.png',
    salePrice: '₹589',
    mrp: '₹1,600',
    discount: '₹1,011 OFF',
    rating: 3.0,
    ratingCount: '138',
    deliveryTime: '8 mins',
    stockLeft: '1 left',
    isVegetarian: true,
    optionsText: '3 options',
    popularityText: '1k+ sold last week',
  ),

  // Row 2, Column 1: Open Secret Brownie
  ProductListItem(
    id: '3:1871',
    name: 'Open Secret\nBrownie, Dry Fruits\n& Biscuits Gift Pack',
    packQuantity: '121 g',
    imageAsset: 'assets/shop/product_list/products/product_4.png',
    salePrice: '₹249',
    mrp: '₹350',
    discount: 'Price Drop',
    rating: 4.0,
    ratingCount: '3,362',
    deliveryTime: '8 mins',
    isVegetarian: true,
    optionsText: '3 options',
    productBadgeText: 'Top Rated',
    productBadgeColor: Color(0xFF795300),
    productBadgeBgColor: Color(0xFFFFF7D6),
  ),

  // Row 2, Column 2: Happilo Mangalam
  ProductListItem(
    id: '3:1905',
    name: 'Happilo Mangalam\nDry Fruits Gift Pack\n(Suka Meva Gift\nPack)',
    packQuantity: '127 g\nPack of 5',
    imageAsset: 'assets/shop/product_list/products/product_5.png',
    salePrice: '₹1,029',
    mrp: '₹1,750',
    discount: 'Price Drop',
    rating: 3.0,
    ratingCount: '3,389',
    deliveryTime: '8 mins',
    isVegetarian: true,
    isAd: true,
    optionsText: '3 options',
    multipackText: 'Pack of\n5',
  ),

  // Row 2, Column 3: Wonderland Foods Dried Anjeer
  ProductListItem(
    id: '3:1940',
    name: 'Wonderland Foods\nDried Anjeer',
    packQuantity: '200 g',
    imageAsset: 'assets/shop/product_list/products/product_6.png',
    salePrice: '₹249',
    mrp: '₹399',
    discount: '₹150 OFF',
    unitPrice: '₹125/100 g',
    rating: 4.0,
    ratingCount: '3,369',
    deliveryTime: '8 mins',
    stockLeft: '1 left',
    isVegetarian: true,
    productBadgeText: 'Fasting Special',
    productBadgeColor: Color(0xFF9D3C19),
    productBadgeBgColor: Color(0xFFFFF3F1),
  ),
];
