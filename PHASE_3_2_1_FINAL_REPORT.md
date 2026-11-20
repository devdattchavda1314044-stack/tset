# PHASE 3.2.1 — FINAL REPORT

**Task:** Replace the existing Advertisement with a Figma-based implementation
**Project:** `D:\projects\master\main-user-app`
**Figma file:** `sub-part` — Page `Page 1` — Frame `2:2` ("01 · Grand Diwali sale — editable")
**Status:** COMPLETE — awaiting explicit approval before Phase 3.2.2

---

## 1. Old Advertisement Removed

| Item | Detail |
|---|---|
| Widget file | `lib/Shop/header/sub_advertiesment_header.dart` — **deleted** |
| Widget class | `SubAdvertiesmentHeader` — **deleted** |
| Home-screen reference | `lib/Shop/screen.dart` import + `SubAdvertiesmentHeader()` child — **removed** |
| Old asset (400x350 full tile) | `assets/shop/festive/grand_diwali_sale_header.png` — **removed from `pubspec.yaml`** (no longer referenced by Dart) |
| Old test | `test/sub_advertiesment_header_test.dart` — **replaced** by `test/advertisement_section_test.dart` |

Notes:
- The old widget rendered a **400x350** full-section image and was mislabelled as the advertisement. It has been replaced by the correct **400x68** advertisement band.
- The legacy asset *files* (`grand_diwali_sale_header.png` + `_2x`/`_3x` variants under `assets/shop/festive/`) were **left on disk** but are no longer declared in `pubspec.yaml`, so they are not bundled. Deleting them is safe whenever you want; no other code references them.
- No shared asset (`assets/header/*`) was touched.

**Existing Header / Search Bar / Shopping Categories: unchanged.**
Verified by file timestamps: every file under `lib/Shop/header/` except the deleted one retains its previous modification time. `header_section.dart` was not edited.

---

## 2. Figma Nodes Inspected (live, via FigmaBridge)

All values below are read directly from the Figma Plugin API, not estimated.

| Node ID | Name | Type | X | Y | W | H | Fill / Style |
|---|---|---|---|---|---|---|---|
| `2:2` | 01 · Grand Diwali sale — editable | FRAME | 1020 | -74 | 400 | 350 | SOLID `#FDF3DB`, `clipsContent: true`, radius 0, no effects |
| `2:6` | Header · scalloped arch top border | RECTANGLE | 0 | 0 | 400 | 19 | IMAGE, `scaleMode: CROP`, transform `[[1,0,0],[0,0.00785364,0.09657073]]` |
| `2:7` | Header · left arch and diya illustration | RECTANGLE | 0 | 19 | 94 | 55 | IMAGE, CROP, transform `[[0.235,0,0],[0,0.02273423,0.10442437]]` |
| `2:8` | Header · right arch and diya illustration | RECTANGLE | 309 | 19 | 91 | 55 | IMAGE, CROP, transform `[[0.2275,0,0.7725],[0,0.02273423,0.10442437]]` |
| `2:9` | Header · gold diamond divider | RECTANGLE | 166 | 44 | 65 | 8 | IMAGE, CROP, transform `[[0.1625,0,0.415],[0,0.00330680,0.11475811]]` |
| `2:10` | Heading · Grand Diwali sale | TEXT | 94 | 14 | 212 | 36 | "GRAND DIWALI SALE" · Girassol Regular 30px · lh 36px · ls -0.8px · `#AC2852` · stroke `#AC2852` 0.9px · center-aligned · WIDTH_AND_HEIGHT |
| `2:11` | Subtitle · Your essential festive picks | TEXT | 106 | 54.2 | 188 | 12 | "YOUR ESSENTIAL FESTIVE PICKS" · Inter Semi Bold (wght 600) 9.8px · lh 11.27px · ls 0% · `#A52F51` · center-aligned · HEIGHT auto-resize |

Layer order inside `2:2` (bottom → top): `2:6` … `2:11`, then category cards `2:12`–`2:21` begin at y=75.

### Image fills — important finding
All four illustration rectangles (`2:6`, `2:7`, `2:8`, `2:9`) reference the **same `imageHash`** `9712dc87d77d3d2ca14107fa2ee5cf1617a9fd12` — a single atlas sheet cropped differently per node via each `imageTransform`. They were **not** deduplicated during export. Exporting the frame renders all four crops composited exactly as Figma draws them.

**Node `2:6` image reference exists, but its visible content is only the scalloped border strip.**
Everything was verifiable — nothing is NOT VERIFIED.

---

## 3. Asset Export

| Step | Detail |
|---|---|
| Method | `FigmaBridge_screenshot` on node `2:2`, scale 1, PNG — Figma's own renderer, no manual recreation |
| Full render | 400 x 350 px, 139,040 bytes |
| Crop | `x=0, y=0, w=400, h=68` (System.Drawing one-to-one pixel copy — no resampling) |
| Output | `assets/shop/festive/advertisement/grand_diwali_advertisement.png` — 400 x 68 px, **31,240 bytes** |
| Aspect | 400:68 = **5.8823529** |

### Crop verification (before use)
Pixel-by-pixel comparison of the crop against the **top 68 rows of the original Figma render**, all 4 channels (A/R/G/B):

```
pixels compared: 27200
differing pixels: 0
mismatch: 0.0000 %
```

The asset is byte-for-byte identical to the Figma-rendered band.

> Note: the FigmaBridge `compare` tool reported 68.26% on first run. That figure is an artefact — it stretches the 400:68 reference to the 400:350 layer and reports its own "aspect ratios differ" warning. The honest like-for-like comparison is the 0.00% result above.

---

## 4. Files Created / Modified

### Created
- `lib/Shop/festive/advertisement/advertisement_section.dart`
  - `AdvertisementSection` — StatelessWidget, renders the exported band through `AdvertisementMediaWidget`, `BoxFit.cover`, centred, no extra decoration. Holds `defaultAssetPath`. Public knobs: `type`, `assetPath`, `videoUrl`, `semanticLabel`.
- `lib/Shop/festive/advertisement/advertisement_media_widget.dart`
  - `AdvertisementMediaWidget` + `enum AdvertisementMediaType { image, video }`.
  - Design constants: `referenceWidth = 400.0`, `referenceHeight = 68.0`, `referenceAspectRatio = 400/68`, helper `heightForWidth(width)`.
  - Height is **always** derived from the 400:68 ratio inside a `LayoutBuilder`; an unbounded parent can never stretch or squash the artwork.
  - **Future video readiness:** `type: AdvertisementMediaType.video` + `videoUrl` renders a placeholder branch. The image/video switch is already in place, so adding a player later is a one-branch change with zero API churn. No network calls, no player package, no API integration — as required.
- `test/advertisement_section_test.dart` — geometry, scale, video-placeholder and home-screen placement tests.

### Modified
- `lib/Shop/screen.dart` — import swapped to `festive/advertisement/advertisement_section.dart`; children are now `[HeaderSection(), AdvertisementSection()]`. Advertisement appears **once**, directly after the header, no spacing inserted.
- `pubspec.yaml` — removed `- assets/shop/festive/grand_diwali_sale_header.png`; added `- assets/shop/festive/advertisement/grand_diwali_advertisement.png`.

### Deleted
- `lib/Shop/header/sub_advertiesment_header.dart`
- `test/sub_advertiesment_header_test.dart`

---

## 5. Exact Measurements

| Property | Value |
|---|---|
| Design band | 400 x 68 px |
| Aspect ratio | 400:68 (5.8823529) |
| Asset pixels | 400 x 68 |
| Height formula | `availableWidth / (400/68)` |
| 400 dp screen | 400 x 68 dp |
| 800 dp screen | 800 x 136 dp |
| A73 (411.4 dp logical, 1080 px / 2.625 dpr … density override 432 → 2.7 dpr) | 1080 px wide, 183.6 px tall band (68 x 2.7) |
| Header height above it | 224 dp (unchanged, from Task 3.1.x) |
| Fit | `BoxFit.cover`, `FilterQuality.high`, `Alignment.center` |
| Extra padding / margin | none |
| Extra decoration | none |

---

## 6. Build & Test Results

### `flutter analyze`
```
Analyzing main-user-app...
No issues found! (ran in 5.0s / 6.1s)
```
Zero errors, zero warnings, zero infos.

### `flutter test`
```
00:15 +47: All tests passed!
```
47 / 47 passing, including:
- `advertisement_section_test.dart` — reference ratio constants, 400x68 render, 800x136 proportional scale, video placeholder branch, header-bottom == ad-top equality in `ShopScreen`, single-instance check
- All pre-existing Task 3.1.2 / 3.1.3 / 3.1.4 tests, `widget_test.dart`, `delivery_summary_test.dart`

One defect was found and fixed during the run: the widget originally honoured a bounded height from `Align`, letting the band stretch to 850 px. Height is now always ratio-derived. Confirmed green afterwards.

### Device run
- Device: **SM A736B** (Galaxy A73 5G), Android 16 (API 36), arm64
- Build: `flutter run -d RZCW21BCNTN --release`
- Live focus confirmed via `dumpsys window`: `com.example.main_user_app/.MainActivity`
- Physical: 1080 x 2400, density 450 / override 432

---

## 7. Samsung A73 Portrait Screenshot

```
test_screenshots/phase_3_2_1/samsung_a73_portrait.png        1080 x 2400 (full device)
test_screenshots/phase_3_2_1/samsung_a73_upper_screen.png    1080 x 880  (header + ad)
test_screenshots/phase_3_2_1/samsung_a73_advertisement_crop.png  1080 x 184 (ad band only)
test_screenshots/phase_3_2_1/figma_advertisement_1080.png    1080 x 184 (Figma ref @ device scale)
test_screenshots/phase_3_2_1/pixel_difference.png            1080 x 184 (diff heatmap)
test_screenshots/phase_3_2_1/side_by_side_comparison.png     1080 x 388 (Figma top / device bottom)
```

Capture note: `adb exec-out screencap -p > file` corrupts the PNG on this PowerShell setup (UTF-16 redirect, header bytes `FF FE FD FF`). The screenshot above was captured with `adb shell screencap -p /sdcard/…` + `adb pull`, verified as a real PNG (`89 50 4E 47 0D 0A 1A 0A`).

---

## 8. Figma Comparison Results (genuine numbers)

Alignment sweep located the band's true pixel origin on the device at **y = 605 px**. Best-offset results against the Figma reference upscaled to 1080 px wide:

| Metric | Result |
|---|---|
| Offset | top = 605 px, height = 184 px (= 68 x 2.7, exact) |
| Mean absolute per-channel difference (R/G/B) | **4.77 / 255** |
| Pixels differing > 24/255 | **4.95 %** |
| Pixels differing > 64/255 | **0.00 %** |
| Structural / layout mismatch | none visible in the side-by-side |

Residual ≈5% is concentrated on anti-aliased glyph edges and the dotted scallop border — the expected result of Android's resampling of a 400-px-wide asset onto a 1080-px canvas. No `>64` deviations means no misplacement, no colour shift, no cropping and no stretching.

Verified visually in `side_by_side_comparison.png`: the six elements (scalloped arch, left arch/diya, right arch/diya, gold diamond divider, heading, subtitle) sit at the same relative positions in both.

---

## 9. Verification Checklist

- [x] Old advertisement widget removed from the active home-screen layout
- [x] Old asset no longer declared in `pubspec.yaml`
- [x] No shared header asset touched
- [x] Header, Search Bar, Shopping Categories unchanged
- [x] New advertisement appears exactly once, immediately after the header
- [x] Ad top edge == header bottom edge (asserted in test, `closeTo(…, 1e-6)`)
- [x] 400:68 aspect ratio preserved and enforced in code
- [x] No extra cropping, stretching or decoration
- [x] Separate, reusable files under `lib/Shop/festive/advertisement/`
- [x] Media widget structured for future API video (placeholder branch only)
- [x] `flutter analyze` — no issues
- [x] `flutter test` — 47/47 pass
- [x] Real Galaxy A73 portrait screenshot captured
- [x] Genuine pixel comparison reported
- [x] Tasks 3.1.1–3.1.4 untouched
- [x] Services module untouched
- [x] Phase 3.2.2–3.2.5 not started
- [x] Landscape not optimised (out of scope)

---

## 10. Remaining Issues / Notes

1. **Legacy assets on disk** — `assets/shop/festive/grand_diwali_sale_header.png` and its `2.0x`/`3.0x` copies still exist but are unbundled. Safe to delete at your discretion; left in place deliberately so nothing shared is destroyed.
2. **1x-only asset** — the exported advertisement is 400x68 @1x. It still renders correctly on the A73 (4.95% >24 diff, 0% >64), but a 2x/3x variant would tighten edge sharpness if you ever want near-zero diff.
3. **Video branch is a placeholder** — `AdvertisementMediaType.video` draws a play glyph on the band colour. Implementing the player is deferred to the API phase by design.
4. **Prior stale report** — the previous `PHASE_3_2_1_FINAL_REPORT.md` described the 400x350 tile as the advertisement. This report supersedes it.
5. **Portrait only** — landscape behaviour of the new band is untested by request.

---

**STOP.** Phase 3.2.1 is complete. Awaiting explicit approval before Phase 3.2.2.