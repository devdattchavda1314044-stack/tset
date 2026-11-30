import '../product_list/filter/product_filter_bottom_sheet.dart';
import '../product_list/models/product_list_item.dart';

/// Applies the existing Product List filter/sort rules to a wishlist subset.
List<ProductListItem> applyWishlistFilters(
  ProductFilterState filterState,
  List<ProductListItem> source,
) {
  List<ProductListItem> filtered = List<ProductListItem>.from(source);

  final Set<String>? selectedBrands = filterState.selectedCheckboxes['Brand'];
  if (selectedBrands != null && selectedBrands.isNotEmpty) {
    filtered = filtered.where((product) {
      return selectedBrands.any(
        (brand) => product.name.toLowerCase().contains(brand.toLowerCase()),
      );
    }).toList();
  }

  switch (filterState.selectedSortIndex) {
    case 1:
      filtered.sort(
        (a, b) => _parsePrice(a.salePrice).compareTo(_parsePrice(b.salePrice)),
      );
      break;
    case 2:
      filtered.sort(
        (a, b) => _parsePrice(b.salePrice).compareTo(_parsePrice(a.salePrice)),
      );
      break;
    case 3:
      filtered.sort((a, b) => b.rating.compareTo(a.rating));
      break;
    case 4:
      filtered.sort(
        (a, b) => _parsePrice(b.discount ?? '0')
            .compareTo(_parsePrice(a.discount ?? '0')),
      );
      break;
    case 5:
      filtered.sort(
        (a, b) => _parsePrice(a.unitPrice ?? '9999')
            .compareTo(_parsePrice(b.unitPrice ?? '9999')),
      );
      break;
    default:
      break;
  }

  return filtered;
}

int _parsePrice(String value) {
  return int.tryParse(value.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;
}
