import '../../category_sections/data/category_section.dart';
import '../../category_sections/data/category_section_repository.dart';
import '../../category_sections/data/local_category_section_repository.dart';

/// Local (offline) implementation of [CategorySectionRepository] for the
/// duplicated category sections on the Shop screen.
///
/// It serves the exact same bundled Figma data as
/// `LocalCategorySectionRepository` (file `bottom_data`, page `Page 1`,
/// root frame `2:2`) under **distinct section ids**, so the duplicated
/// Grocery & Kitchen / Snacks & Drinks / Beauty & Personal Care sections can
/// be loaded, configured and swapped independently of the originals:
///
/// | Original section            | Original id          | Duplicate id                          |
/// |-----------------------------|----------------------|---------------------------------------|
/// | Grocery & Kitchen (`2:3`)   | `grocery-kitchen`    | `grocery-kitchen-duplicate`           |
/// | Snacks & Drinks (`2:4`)     | `snacks-drinks`      | `snacks-drinks-duplicate`             |
/// | Beauty & Personal Care `2:5`| `beauty-personal-care`| `beauty-personal-care-duplicate`     |
///
/// The content is reused — never copied — by re-wrapping the public
/// `LocalCategorySectionRepository.kShopCategorySections` constants with
/// [CategorySection.copyWith], so titles, category lists, image asset paths,
/// order, counts and bottom paddings stay byte-identical to the originals
/// and future data changes in the local repository propagate automatically.
///
/// Like every repository in this project it is transport-agnostic: when the
/// Laravel REST API goes live, the duplicate section widgets accept any
/// `CategorySectionRepository` (e.g. a remote one that serves the duplicate
/// ids from the database) without any widget change.
class LocalDuplicateCategorySectionRepository
    implements CategorySectionRepository {
  const LocalDuplicateCategorySectionRepository();

  /// Distinct section ids for the duplicated sections.
  static const String groceryKitchenId = 'grocery-kitchen-duplicate';
  static const String snacksDrinksId = 'snacks-drinks-duplicate';
  static const String beautyPersonalCareId = 'beauty-personal-care-duplicate';

  /// The three duplicated sections in Shop display order, each carrying the
  /// identical content of its original with only the id replaced.
  static final List<CategorySection> kDuplicateCategorySections =
      <CategorySection>[
    for (final CategorySection original
        in LocalCategorySectionRepository.kShopCategorySections)
      _duplicateOf(original),
  ];

  /// Maps an original section id to its duplicate id.
  static CategorySection _duplicateOf(CategorySection original) {
    final String duplicateId = switch (original.id) {
      'grocery-kitchen' => groceryKitchenId,
      'snacks-drinks' => snacksDrinksId,
      'beauty-personal-care' => beautyPersonalCareId,
      _ => '${original.id}-duplicate',
    };
    return original.copyWith(id: duplicateId);
  }

  @override
  Future<List<CategorySection>> loadSections() async =>
      kDuplicateCategorySections;

  @override
  Future<CategorySection?> loadSection(String sectionId) async {
    for (final CategorySection section in kDuplicateCategorySections) {
      if (section.id == sectionId) {
        return section;
      }
    }
    return null;
  }
}
