class FilterCategory {
  final String label;
  final bool isMultiLine;

  const FilterCategory({required this.label, this.isMultiLine = false});
}

class SortOption {
  final String label;
  final String iconAsset;

  const SortOption({required this.label, required this.iconAsset});
}

const List<FilterCategory> filterCategories = [
  FilterCategory(label: 'Sort By'),
  FilterCategory(label: 'Country Of\nOrigin', isMultiLine: true),
  FilterCategory(label: 'Price'),
  FilterCategory(label: 'Brand'),
  FilterCategory(label: 'Type'),
  FilterCategory(label: 'Sugar Profile'),
  FilterCategory(label: 'Quantity'),
  FilterCategory(label: 'Price per\n100ml', isMultiLine: true),
  FilterCategory(label: 'Taste Profile'),
  FilterCategory(label: 'Flavour Family'),
];

const List<SortOption> sortOptions = [
  SortOption(
    label: 'Relevance (default)',
    iconAsset: 'assets/shop/product_list/filter/sort_relevance.svg',
  ),
  SortOption(
    label: 'Price (low to high)',
    iconAsset: 'assets/shop/product_list/filter/sort_price_asc.svg',
  ),
  SortOption(
    label: 'Price (high to low)',
    iconAsset: 'assets/shop/product_list/filter/sort_price_desc.svg',
  ),
  SortOption(
    label: 'Rating (high to low)',
    iconAsset: 'assets/shop/product_list/filter/sort_rating.svg',
  ),
  SortOption(
    label: 'Discount (high to low)',
    iconAsset: 'assets/shop/product_list/filter/sort_discount.svg',
  ),
  SortOption(
    label: 'Price per 100ml\n(low to high)',
    iconAsset: 'assets/shop/product_list/filter/sort_unit_price.svg',
  ),
];

const Map<String, List<String>> filterOptionsMap = {
  'Country Of\nOrigin': [
    'India',
    'USA',
    'UAE',
    'Afghanistan',
    'Iran',
    'Turkey',
    'Vietnam',
  ],
  'Price': [
    'Under ₹200',
    '₹200 - ₹500',
    '₹500 - ₹1000',
    'Above ₹1000',
  ],
  'Brand': [
    'Happilo',
    'Farmley',
    'Open Secret',
    'True Elements',
    'Wonderland',
  ],
  'Type': [
    'Dry Fruits',
    'Dates',
    'Gift Box',
    'Potli',
    'Sweets',
    'Nuts & Seeds',
  ],
  'Sugar Profile': [
    'No Added Sugar',
    'Low Sugar',
    'Natural Sugar',
    'Sugar Free',
  ],
  'Quantity': [
    '100 g - 250 g',
    '250 g - 500 g',
    '500 g - 1 kg',
    '1 kg+',
  ],
  'Price per\n100ml': [
    'Under ₹100/100g',
    '₹100 - ₹200/100g',
    'Above ₹200/100g',
  ],
  'Taste Profile': [
    'Sweet',
    'Nutty',
    'Crunchy',
    'Roasted & Salted',
    'Rich',
  ],
  'Flavour Family': [
    'Classic',
    'Chocolate',
    'Cardamom',
    'Berry',
    'Spicy',
  ],
};
