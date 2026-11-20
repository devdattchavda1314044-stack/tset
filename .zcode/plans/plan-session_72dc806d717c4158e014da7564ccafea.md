# Task 3.6 Phase 2 Implementation Plan

## Files to Create / Modify

| Action | File |
|---|---|
| Create | `assets/shop/featured_this_week/lifelong_brand_in_focus.png` |
| Create | `assets/shop/featured_this_week/google_play_ecard.png` |
| Create | `assets/shop/featured_this_week/portronics_brand_in_focus.png` |
| Create | `assets/shop/featured_this_week/featured_promotion.png` |
| Modify | `pubspec.yaml` — add 4 asset registrations |
| Replace | `lib/Shop/featured_this_week/featured_this_week_section.dart` |
| Modify | `test/featured_this_week_section_test.dart` — update tests |

## Implementation Steps

1. **Asset Registration**
   - Add `assets/shop/featured_this_week/*.png` entries to `pubspec.yaml`

2. **Carousel Widget**
   - Use `LayoutBuilder` with `scale = width / 400`
   - Outer `Container(width: maxWidth, height: referenceHeight * scale)`
   - `SingleChildScrollView(scrollDirection: Axis.horizontal, physics: BouncingScrollPhysics())`
   - `Row` with four cards, gap `8 * scale`
   - Each card: `SizedBox(width: 116 * scale, height: 138 * scale)`
   - Border: `Border.all(color: 0xFF3478FF, width: 2.5 * scale)`
   - `BorderRadius.circular(13 * scale)`
   - `Image.asset` with `BoxFit.contain` (verified Figma `scaleMode: FILL`)

3. **Update Tests**
   - Update `test/featured_this_week_section_test.dart` to remove assertions that check for no Image/InkWell
   - Add assertions for carousel width and card count

4. **Run Verification**
   - `flutter analyze`
   - `flutter test test/featured_this_week_section_test.dart`