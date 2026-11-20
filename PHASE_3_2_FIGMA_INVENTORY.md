# PHASE 3.2 — Figma Inventory Report

**Source file:** `sub-part`
**Page:** `Page 1` (`0:1`) — the only page in the document
**Editor:** Figma (design file)
**Plugin bridge:** FigmaBridge v1.15.0, mode `client`, port `3055`
**Report generated:** 2026-11-06T17:16Z
**Method:** READ-ONLY inspection via `figma.*` Plugin API (`getNodeByIdAsync`, `absoluteBoundingBox`, `fills`, `strokes`, `effects`, `fontName`, `imageTransform`, `getBytesAsync`) + `exportAsync` screenshots.

> **No edits were made to the Figma file. No Flutter files were touched. No assets were exported or created.**
> Screenshots here are visual references only — they live in a temp folder, not in the project.

---

## 0. Scope and Method Notes

| Item | Detail |
|---|---|
| Frames inspected | 4 (`2:2`, `2:3`, `2:4`, `2:5`) |
| Total nodes walked recursively | 110 |
| Rects with image fills | 37 (all on page) |
| Text nodes | 35 |
| Images exported | **NONE** (per instruction) |
| Properties I could not read via API | Marked `NOT VERIFIED` inline |

### Coordinate convention used below

All `x` / `y` are **relative to the frame's own top-left corner** (frame-local space), and the frame's own position is given on its header row as `@x,y` in page/absolute space. This makes the numbers directly usable as offsets in Flutter. `absX`/`absY` were also captured and are listed only where relevant.

---

## 1. THE SHARED IMAGE HASH — INVESTIGATED AND RESOLVED

This was flagged in phase 3.2.0 and is now fully diagnosed.

```
imageHash (all 37 nodes): 9712dc87d77d3d2ca14107fa2ee5cf1617a9fd12
getImageByHash(hash)      -> returns null
getBytesAsync()           -> returns 2,732,260 bytes (2.73 MB)
```

**Verdict: it is ONE composite atlas bitmap, not 37 broken references.**

Every image-fill node carries a distinct `imageTransform` — a 2×3 affine matrix mapping node-local UV space into atlas UV space. Sampling a different window of the same atlas produces a different visible image.

Proof — three diverse nodes, their UV windows derived by inverting the transform (`u = a·u' + tx`, `v = d·v' + ty`):

| Node | Name | Size | U range | V range |
|---|---|---|---|---|
| `2:6` | Header · scalloped arch top border | 400×19 | 0.0000 → 1.0000 | 0.0966 → 0.1044 |
| `2:29` | Product photo · IRIS tea light candle box | 100×103.5 | 0.0525 → 0.3025 | 0.1910 → 0.2338 |
| `2:105` | Illustration · playing cards and champagne | 78×54 | 0.0000 → 0.1950 | 0.3574 → 0.3797 |

Non-overlapping windows, sane aspect ratios, and the rendered screenshot of `2:2` shows correct distinct imagery on every card. **The atlas theory is confirmed.**

### Practical consequence for later implementation (recorded, not actioned)

- ❌ Do **not** dedupe by `imageHash` — you would emit one bitmap 37 times.
- ✅ When export is authorised, export **per node** via `node.exportAsync({ format: 'PNG', constraint: { type: 'SCALE', value: 2 } })`, or crop the atlas per-node using the recorded `imageTransform`.
- The atlas is 2.73 MB decoded; the source is a single PNG/JPEG asset baked into the file. Its pixel dimensions: `NOT VERIFIED` — the API exposed bytes but not width/height, and I did not decode the header to avoid reading binary data back into context.

---

## 2. FRAME INVENTORY — TOP LEVEL

| # | Frame name | Node ID | Parent | Size (w×h) | Page position | Clip | Fill |
|---|---|---|---|---|---|---|---|
| 01 | Grand Diwali sale — editable | `2:2` | Page 1 (`0:1`) | 400 × 350 | @1020, −74 | yes | `#FDF3DB` solid |
| 02 | Gifting corner — editable | `2:3` | Page 1 (`0:1`) | 400 × 192 | @1020, 276 | yes | `#FDF3DB` solid |
| 03 | Zomato vouchers — editable | `2:4` | Page 1 (`0:1`) | 400 × 45 | @1020, 468 | yes | `#FDF3DB` solid |
| 04 | Weekend party deals — editable | `2:5` | Page 1 (`0:1`) | 400 × 98 | @1020, 513 | yes | `#FFEDC2` solid |

**Vertical stacking on the page** (useful for confirming design intent of a single scrollable column):

```
2:2  y = -74   h = 350   -> occupies -74 .. 276
2:3  y = 276   h = 192   -> occupies 276 .. 468
2:4  y = 468   h = 45    -> occupies 468 .. 513
2:5  y = 513   h = 98    -> occupies 513 .. 611
```

The four frames stack **edge-to-edge with zero gaps**. Total combined height **685 px** at width **400 px**. This is a single continuous home-page column, not four independent cards.

### Global properties across all four frames

| Property | Value |
|---|---|
| Auto-layout | **NONE on all four** — every frame is `layoutMode: NONE`, absolute positioning |
| Opacity | 1.0 on all |
| Rotation | 0 on all |
| Blend mode | NORMAL on all |
| Effects / shadows | **NONE on any node in the entire file** |
| Masks | **NONE anywhere in the file** |
| Hidden layers | **NONE — every node has `visible: true`** |
| Locked layers | none reported locked |
| Strokes | Only two nodes in the whole file have strokes (see §4.10) |

> **Implementation note:** because the design is 100% absolute-positioned, a `Stack` + `Positioned` port is the faithful approach. Converting to `Column`/`Row` flex is a design decision that would shift layout, not a faithful port.

---

## 3. FLUTTER PHASE MAPPING

| Phase | Name | Figma frame | Node ID | Figma size | Flutter height (÷1, design px) |
|---|---|---|---|---|---|
| 3.2.1 | Advertisement Header | top zone of `01 · Grand Diwali sale` | `2:6`–`2:11` | 400 × 68 | 68 |
| 3.2.2 | Five Product Boxes | remainder of `01 · Grand Diwali sale` | `2:12`–`2:132` | 400 × 282 | 282 |
| 3.2.3 | Gifting Corner | `02 · Gifting corner` | `2:3` whole | 400 × 192 | 192 |
| 3.2.4 | Zomato Voucher | `03 · Zomato vouchers` | `2:4` whole | 400 × 45 | 45 |
| 3.2.5 | Weekend Party Deals | `04 · Weekend party deals` | `2:5` whole | 400 × 98 | 98 |

**Phase 3.2.1 / 3.2.2 split boundary:** the header zone ends at `y = 68` inside frame `2:2`. The first product box (`2:12`, Tea light candles) begins at `y = 75`. Gap between header block and product grid = **7 px**.

### 3.2.1 — Advertisement Header (nodes `2:6` … `2:11`)

| ID | Name | Type | x | y | w | h | Asset |
|---|---|---|---|---|---|---|---|
| `2:6` | Header · scalloped arch top border | RECTANGLE | 0 | 0 | 400 | 19 | image fill |
| `2:7` | Header · left arch and diya illustration | RECTANGLE | 0 | 19 | 94 | 55 | image fill |
| `2:8` | Header · right arch and diya illustration | RECTANGLE | 309 | 19 | 91 | 55 | image fill |
| `2:9` | Header · gold diamond divider | RECTANGLE | 166 | 44 | 65 | 8 | image fill |
| `2:10` | Heading · Grand Diwali sale | TEXT | 94 | 14 | 212 | 36 | — |
| `2:11` | Subtitle · Your essential festive picks | TEXT | 106 | 54.2 | 188 | 12 | — |

Note the overlap: the diya illustrations (`2:7`, `2:8`) sit **behind** the heading text (`2:10`) at y 19–74 vs y 14–50 — the heading is centred between the two diyas, drawn on top.

### 3.2.2 — Five Product Boxes (nodes `2:12` … `2:132`)

| ID | Name | Type | x | y | w | h | Radius | Clip |
|---|---|---|---|---|---|---|---|---|
| `2:12` | Category · Tea light candles | FRAME | 12.5 | 75 | 116.8 | 263 | 13 | yes |
| `2:14` | Category · Bedsheets, decor and dining | FRAME | 141.8 | 75 | 117 | 125.5 | 13 | yes |
| `2:16` | Category · Artisanal gift boxes | FRAME | 270.7 | 75 | 116.8 | 125.5 | 13 | yes |
| `2:18` | Category · Appliances and gadgets | FRAME | 141.8 | 213 | 117 | 125 | 13 | yes |
| `2:20` | Category · Halloween party | FRAME | 270.7 | 213 | 116.8 | 125 | 13 | yes |

**Grid geometry (measured, not assumed):**

- Left column x = 12.5, card width 116.8 → right edge 129.3
- Middle column x = 141.8, width 117 → right edge 258.8 → **column gutter = 12.5 px**
- Right column x = 270.7, width 116.8 → right edge 387.5 → **column gutter = 11.9 px** (12.5 nominal, sub-pixel rounding)
- Right margin: 400 − 387.5 = **12.5 px** → symmetric 12.5 px page margin ✓
- Row 1 y = 75, height 125.5 → bottom 200.5
- Row 2 y = 213 → **row gutter = 12.5 px** ✓
- Row 2 bottom = 338 → frame bottom 350 → **12 px bottom margin** ✓

> **Important:** the first card (`2:12`, Tea light candles) is a **tall/featured card spanning both rows**: h = 263 = 125.5 + 12.5 + 125 = 263 ✓ exactly two rows plus the gutter. So the grid is a 2×3 layout where cell (0,0) is merged vertically. The Flutter port must not treat it as a uniform 5-up grid — it's 5 boxes in a **2-row, 3-column layout with the first cell spanning 2 rows**.

Per-card internal structure: each of the four small cards (`2:14`, `2:16`, `2:18`, `2:20`) has an identical 6-part composition:
1. Background rect with image-fill gradient (`radius 13`) — `2:15`, `2:17`, `2:19`, `2:21`
2. Offer cream pill (`#FFE4A7`, radius 6) — `2:30`, `2:36`, `2:42`, `2:48`
3. Offer red pill (`#B30740`, radius 5) — `2:31`, `2:37`, `2:43`, `2:49`
4. Offer prefix text (`Inter Bold 8.3px`, `#292C28`) — `2:32`, `2:38`, `2:44`, `2:50`
5. Offer value text (`Inter Bold 8.3px`, `#FFFFFF`) — `2:33`, `2:39`, `2:45`, `2:51`
6. Title text (`Inter Medium 12.7px`, `#292C28`, 2 lines) — `2:34`, `2:40`, `2:46`, `2:52`
7. One to three product photo rects — `2:123`–`2:125`, `2:126`–`2:128`, `2:129`–`2:130`, `2:131`–`2:132`

The tall card (`2:12`) is different: it has its own `Bree Serif` titles, a price-crossed-out treatment, and a single big product photo.

### 3.2.3 — Gifting Corner (frame `2:3`)

3 identical cards, horizontal 3-up, same 400 width and same 12.5/13 px margins.

| ID | Name | x | y | w | h |
|---|---|---|---|---|---|
| `2:58` | Gift category · Chocolates and hampers | 13 | 47 | 116 | 135.5 |
| `2:69` | Gift category · Dry fruits | 142 | 47 | 116 | 135.5 |
| `2:80` | Gift category · Indian sweets | 271 | 47 | 116.5 | 135.5 |

Gutters: 142 − (13+116) = **13 px**; 271 − (142+116) = **13 px**. Right edge 271+116.5 = 387.5 → right margin 12.5. Symmetric ✓

Each card is 4 parts:
1. `Card · golden label background` — `#FBD594`, radius 12, at y 77, h 58.5 (the bottom label panel) — `2:59`, `2:70`, `2:81`
2. `Product imagery · <name>` — FRAME, 0,0, 116×80, clip — contains 3–4 photo rects — `2:61`, `2:72`, `2:83`
3. `Offer badge · pink background` — `#DD3D74`, 0,79, 116×22.5 — `2:66`, `2:77`, `2:87`
4. `Offer label · Up to XX% OFF` — `Inter Semi Bold 10.6px`, `#FFFFFF`, centred — `2:67`, `2:78`, `2:88`
5. `Category label · <name>` — `Inter Medium 10.5px`, `#292C28`, centred — `2:68`, `2:79`, `2:89`

### 3.2.4 — Zomato Voucher (frame `2:4`)

2 identical 2-up voucher chips.

| ID | Name | x | y | w | h | Fill | Radius | Clip |
|---|---|---|---|---|---|---|---|---|
| `2:90` | Voucher · ₹200 Zomato | 12.5 | 3 | 181.5 | 41 | `#E9CA8D` | 8 | yes |
| `2:96` | Voucher · ₹500 Zomato | 206.2 | 3 | 181.5 | 41 | `#E9CA8D` | 8 | yes |

Gutter: 206.2 − (12.5+181.5) = **12.2 px** (12.5 nominal). Right edge 206.2+181.5 = 387.7. Symmetric ✓

Both vouchers share the exact same 5-slot internal structure — this is a clean candidate for a single reusable Flutter widget parameterised by `(amount, threshold)`:

| Slot | `2:90` child | `2:96` child | Spec |
|---|---|---|---|
| Brand icon | `2:91` | `2:97` | RECTANGLE 31×31 @5.1,5.2, radius 5.5, `#E92E40` |
| Brand wordmark | `2:92` | `2:98` | TEXT "zomato" @6.2,16, 29×8, `Inter Bold Italic 7px`, `#FFFFFF`, letter-spacing −0.35 |
| Title | `2:93` "₹200 Zomato Voucher" | `2:99` "₹500 Zomato Voucher" | TEXT @39,8.7, 129.5×12, `Inter Bold 10.7px`, `#10140D`, LEFT |
| Eligibility | `2:94` "On order above ₹999" | `2:100` "On order above ₹1,999" | TEXT @39,23, 132×11, `Inter Regular 9.6px`, `#10140D`, LEFT |
| Chevron | `2:95` | `2:101` | VECTOR 4.3×8.6 @170,16, stroke `#11160E` 1.3px, **no fill** |

> Note: the wordmark IS a text node, not an image. The zomato logo is reconstructed with Inter Bold Italic + negative letter-spacing. In Flutter this needs either an italic-Inter approximation or the real wordmark asset. `NOT VERIFIED` — whether the visual is intended to be the authentic Zomato logo or a typographic stand-in; the layer name says "wordmark" but the content is live text.

### 3.2.5 — Weekend Party Deals (frame `2:5`)

Single banner, no sub-cards.

| ID | Name | Type | x | y | w | h | Details |
|---|---|---|---|---|---|---|---|
| `2:102` | Background · upper ornamental border and light rays | RECTANGLE | 0 | 0 | 400 | 44 | image fill |
| `2:103` | Background · center gold rays behind headline | RECTANGLE | 78 | 44 | 246 | 38 | **GRADIENT_LINEAR** `#F7E2A7` → `#FFEDC2`, vertical (handle positions ⟂ giving top→bottom) |
| `2:104` | Background · lower cream-gold surface | RECTANGLE | 78 | 82 | 246 | 16 | image fill |
| `2:105` | Illustration · playing cards and champagne | RECTANGLE | 0 | 44 | 78 | 54 | image fill |
| `2:106` | Illustration · glowing candle and Halloween pumpkin | RECTANGLE | 324 | 44 | 76 | 54 | image fill |
| `2:107` | Headline · Weekend | TEXT | 94 | 44 | 95 | 36 | Cormorant Garamond Bold 31 / lh 36 / ls −2.85 / `#900A35` |
| `2:108` | Headline · Party Deals | TEXT | 189 | 44 | 119 | 36 | Cormorant Garamond Bold Italic 31 / lh 36 / ls −1.4 / `#900A35` |

Note `2:103` is one of only two non-image, non-solid paints in the entire file — a linear gradient.

---

## 4. FULL RECURSIVE LAYER DUMP

Format: `id · name · type · x,y · w×h` with properties inline. All coordinates frame-local. All nodes `visible: true`, `opacity: 1`, `rotation: 0` unless noted.

### 4.1 Frame `2:2` — `01 · Grand Diwali sale — editable`

Root: `2:2` FRAME 400×350 @1020,−74 · clip · fill `#FDF3DB` · 11 children

```
├─ 2:6   RECTANGLE  "Header · scalloped arch top border"            0,0      400×19     image(crop)
├─ 2:7   RECTANGLE  "Header · left arch and diya illustration"      0,19      94×55     image(crop)
├─ 2:8   RECTANGLE  "Header · right arch and diya illustration"   309,19      91×55     image(crop)
├─ 2:9   RECTANGLE  "Header · gold diamond divider"               166,44      65×8      image(crop)
├─ 2:10  TEXT       "Heading · Grand Diwali sale"                  94,14     212×36     see §4.2
├─ 2:11  TEXT       "Subtitle · Your essential festive picks"     106,54.2   188×12     see §4.2
├─ 2:12  FRAME      "Category · Tea light candles"                12.5,75   116.8×263  clip, radius 13
│   ├─ 2:13  RECTANGLE "Background · gold gradient"                  0,0    116.8×263  radius 13, image(crop)
│   ├─ 2:22  TEXT      "Title · Diwali decor"                        5,19     107×16   Bree Serif Regular 13.5 / lh 15.525 / #292C28 / center
│   ├─ 2:23  TEXT      "Subtitle · Pixel lights at ₹69"             15,35      64×13   Bree Serif Regular 10.5 / lh 12.075 / #9C1350 / center
│   ├─ 2:24  RECTANGLE "Original price · cream background"          41,58      35×29   radius 6, #FFE6AD
│   ├─ 2:25  TEXT      "Original price · ₹599"                      43,62      31×13   Inter Medium 10.5 / lh 12.075 / #292C28 / center
│   ├─ 2:26  RECTANGLE "Sale price · red badge"                    31,77.8      55×26   radius 6, #B20B43
│   ├─ 2:27  TEXT      "Sale price · ₹149"                         32,81.5      53×18   Inter Bold 15.5 / lh 17.825 / #FFFFFF / center
│   ├─ 2:28  TEXT      "Product label · Tea light candles"           10,109     97×30   Inter Semi Bold 12.3 / lh 14.8 / #292C28 / center, 2 lines
│   ├─ 2:29  RECTANGLE "Product photo · IRIS tea light candle box"  8.5,153.5  100×103.5 image(crop)
│   └─ 2:122 TEXT      "Subtitle price · ₹69"                        82,36      20×13   Inter Bold 10.5 / lh AUTO / #9C1350 / LEFT
├─ 2:14  FRAME      "Category · Bedsheets, decor and dining"     141.8,75      117×125.5 clip, radius 13
│   ├─ 2:15  RECTANGLE "Background · gold gradient"                 0,0     117×125.5 radius 13, image(crop)
│   ├─ 2:30  RECTANGLE "Offer · cream label background"           18,0        81×19.5  radius 6, #FFE4A7
│   ├─ 2:31  RECTANGLE "Offer · red value background"             72,0        27×19.5  radius 5, #B30740
│   ├─ 2:32  TEXT      "Offer prefix · Starting at"               20,5.4        50×10  Inter Bold 8.3 / lh 9.545 / #292C28 / center
│   ├─ 2:33  TEXT      "Offer value · ₹69"                        73,5.4        25×10  Inter Bold 8.3 / lh 9.545 / #FFFFFF / center
│   ├─ 2:34  TEXT      "Title · Bedsheets, decor and dining"       5,25       107×29  Inter Medium 12.7 / lh 14.3 / #292C28 / center, 2 lines
│   ├─ 2:123 RECTANGLE "Product photo · printed dinner plates"     0,59       117×32  image(crop)
│   ├─ 2:124 RECTANGLE "Product photo · gold votive candle"        0,91        60×34.5 image(crop)
│   └─ 2:125 RECTANGLE "Product photo · folded green bedding"     60,91        57×34.5 image(crop)
├─ 2:16  FRAME      "Category · Artisanal gift boxes"           270.7,75   116.8×125.5 clip, radius 13
│   ├─ 2:17  RECTANGLE "Background · gold gradient"                 0,0    116.8×125.5 radius 13, image(crop)
│   ├─ 2:36  RECTANGLE "Offer · cream label background"           18,0       80.8×19.5 radius 6, #FFE4A7
│   ├─ 2:37  RECTANGLE "Offer · red value background"             52,0       46.8×19.5 radius 5, #B30740
│   ├─ 2:38  TEXT      "Offer prefix · Up to"                     20,5.4        30×10  Inter Bold 8.3 / #292C28 / center
│   ├─ 2:39  TEXT      "Offer value · 70% OFF"                    53,5.4      44.8×10  Inter Bold 8.3 / #FFFFFF / center
│   ├─ 2:40  TEXT      "Title · Artisanal gift boxes"              4,25       109×29  Inter Medium 12.7 / #292C28 / center, 2 lines
│   ├─ 2:126 RECTANGLE "Product photo · perfume and candle gifts"  0,59        40×66.5 image(crop)
│   ├─ 2:127 RECTANGLE "Product photo · Happy Diwali gift box"    40,59        46×66.5 image(crop)
│   └─ 2:128 RECTANGLE "Product photo · incense and festive sweets" 86,59     30.8×66.5 image(crop)
├─ 2:18  FRAME      "Category · Appliances and gadgets"         141.8,213     117×125   clip, radius 13
│   ├─ 2:19  RECTANGLE "Background · gold gradient"                 0,0       117×125  radius 13, image(crop)
│   ├─ 2:42  RECTANGLE "Offer · cream label background"           18,0        81×19.5 radius 6, #FFE4A7
│   ├─ 2:43  RECTANGLE "Offer · red value background"             52,0        47×19.5 radius 5, #B30740
│   ├─ 2:44  TEXT      "Offer prefix · Up to"                     20,5.4        30×10  Inter Bold 8.3 / #292C28 / center
│   ├─ 2:45  TEXT      "Offer value · 80% OFF"                    53,5.4        45×10  Inter Bold 8.3 / #FFFFFF / center
│   ├─ 2:46  TEXT      "Title · Appliances and gadgets"            3,25       111×29  Inter Medium 12.7 / #292C28 / center, 2 lines
│   ├─ 2:129 RECTANGLE "Product photo · black air fryer"          0,58.5      73.5×66.5 image(crop)
│   └─ 2:130 RECTANGLE "Product photo · blue JBL speaker"        73.5,58.5    43.5×66.5 image(crop)
└─ 2:20  FRAME      "Category · Halloween party"                270.7,213   116.8×125   clip, radius 13
    ├─ 2:21  RECTANGLE "Background · gold gradient"                 0,0     116.8×125  radius 13, image(crop)
    ├─ 2:48  RECTANGLE "Offer · cream label background"             18,0     80.8×19.5 radius 6, #FFE4A7
    ├─ 2:49  RECTANGLE "Offer · red value background"               52,0     46.8×19.5 radius 5, #B30740
    ├─ 2:50  TEXT      "Offer prefix · Up to"                       20,5.4      30×10  Inter Bold 8.3 / #292C28 / center
    ├─ 2:51  TEXT      "Offer value · 85% OFF"                      53,5.4    44.8×10  Inter Bold 8.3 / #FFFFFF / center
    ├─ 2:52  TEXT      "Title · Halloween party"                     4,25       109×29  Inter Medium 12.7 / #292C28 / center, 2 lines
    ├─ 2:131 RECTANGLE "Product photo · Halloween candy and pumpkin lanterns" 0,59 65×66 image(crop)
    └─ 2:132 RECTANGLE "Product photo · skeleton Halloween costume" 65,59      51.8×66 image(crop)
```

### 4.2 Text properties — frame `2:2`

| ID | Characters | Family | Style/Weight | Size | Line height | Letter spacing | Color | Align |
|---|---|---|---|---|---|---|---|---|
| `2:10` | `GRAND DIWALI SALE` | Girassol | Regular / 400 | 30 | 36 px | −0.8 px | `#AC2852` (+ stroke 0.9 `#AC2852` OUTSIDE) | CENTER |
| `2:11` | `YOUR ESSENTIAL FESTIVE PICKS` | Inter | Semi Bold / 600 | 9.8 | 11.27 px | 0 % | `#A52F51` | CENTER |
| `2:22` | `Diwali Decor` | Bree Serif | Regular / 400 | 13.5 | 15.525 px | 0 % | `#292C28` | CENTER |
| `2:23` | `Pixel lights at` | Bree Serif | Regular / 400 | 10.5 | 12.075 px | 0 % | `#9C1350` | CENTER |
| `2:25` | `₹599` | Inter | Medium / 500 | 10.5 | 12.075 px | 0 % | `#292C28` | CENTER |
| `2:27` | `₹149` | Inter | Bold / 700 | 15.5 | 17.825 px | 0 % | `#FFFFFF` | CENTER |
| `2:28` | `Tea Light⏎Candles` | Inter | Semi Bold / 600 | 12.3 | 14.8 px | 0 % | `#292C28` | CENTER |
| `2:122` | `₹69` | Inter | Bold / 700 | 10.5 | AUTO | 0 % | `#9C1350` | LEFT |
| `2:32` | `Starting at` | Inter | Bold / 700 | 8.3 | 9.545 px | 0 % | `#292C28` | CENTER |
| `2:33` | `₹69` | Inter | Bold / 700 | 8.3 | 9.545 px | 0 % | `#FFFFFF` | CENTER |
| `2:34` | `Bedsheets,⏎Decor & Dining` | Inter | Medium / 500 | 12.7 | 14.3 px | 0 % | `#292C28` | CENTER |
| `2:38` | `Up to` | Inter | Bold / 700 | 8.3 | 9.545 px | 0 % | `#292C28` | CENTER |
| `2:39` | `70% OFF` | Inter | Bold / 700 | 8.3 | 9.545 px | 0 % | `#FFFFFF` | CENTER |
| `2:40` | `Artisanal⏎Gift Boxes` | Inter | Medium / 500 | 12.7 | 14.3 px | 0 % | `#292C28` | CENTER |
| `2:44` | `Up to` | Inter | Bold / 700 | 8.3 | 9.545 px | 0 % | `#292C28` | CENTER |
| `2:45` | `80% OFF` | Inter | Bold / 700 | 8.3 | 9.545 px | 0 % | `#FFFFFF` | CENTER |
| `2:46` | `Appliances⏎& Gadgets` | Inter | Medium / 500 | 12.7 | 14.3 px | 0 % | `#292C28` | CENTER |
| `2:50` | `Up to` | Inter | Bold / 700 | 8.3 | 9.545 px | 0 % | `#292C28` | CENTER |
| `2:51` | `85% OFF` | Inter | Bold / 700 | 8.3 | 9.545 px | 0 % | `#FFFFFF` | CENTER |
| `2:52` | `Halloween⏎Party` | Inter | Medium / 500 | 12.7 | 14.3 px | 0 % | `#292C28` | CENTER |

`paragraphSpacing` = 0 on every text node. No text uses `textCase` transforms or decorations. No text node uses mixed fonts/sizes — every node reports a single uniform style (`fontSize` and `fontName` never `figma.mixed`).

The "₹" glyph is a live character (U+20B9), not an image.

### 4.3 Frame `2:3` — `02 · Gifting corner — editable`

Root: `2:3` FRAME 400×192 @1020,276 · clip · fill `#FDF3DB` · 6 children

```
├─ 2:55  RECTANGLE "Heading ornament · left rule and diamonds"     17,13    115×12  image(crop)
├─ 2:56  RECTANGLE "Heading ornament · right rule and diamonds"   265,13    108×12  image(crop)
├─ 2:57  TEXT      "Heading · Gifting corner"                     132,9     132×21  Inter Bold 17.5 / lh 21 / #B4073D / CENTER
├─ 2:58  FRAME     "Gift category · Chocolates and hampers"        13,47    116×135.5
│   ├─ 2:59  RECTANGLE "Card · golden label background"             0,77    116×58.5  radius 12, #FBD594
│   ├─ 2:61  FRAME     "Product imagery · Chocolates and hampers"   0,0     116×80    clip
│   │   ├─ 2:62  RECTANGLE "Photo · Cadbury Silk miniature gift box"        3.5,0   40×79    image(crop)
│   │   ├─ 2:63  RECTANGLE "Photo · Cadbury box upper right edge"           43.5,0  44.5×20  image(crop)
│   │   ├─ 2:64  RECTANGLE "Photo · Ferrero Rocher chocolate box"           43.5,20 65.5×59  image(crop)
│   │   └─ 2:65  RECTANGLE "Presentation base · left edge"                  0,77    116×3    image(crop)
│   ├─ 2:66  RECTANGLE "Offer badge · pink background"              0,79    116×22.5  #DD3D74
│   ├─ 2:67  TEXT      "Offer label · Up to 40% OFF"                2,83.5  112×13    Inter Semi Bold 10.6 / lh 12.72 / #FFFFFF / CENTER
│   └─ 2:68  TEXT      "Category label · Chocolates and hampers"    4,108   108×25    Inter Medium 10.5 / lh 12.2 / #292C28 / CENTER
├─ 2:69  FRAME     "Gift category · Dry fruits"                   142,47    116×135.5
│   ├─ 2:70  RECTANGLE "Card · golden label background"             0,77    116×58.5  radius 12, #FBD594
│   ├─ 2:72  FRAME     "Product imagery · Dry fruits"               0,0     116×80    clip
│   │   ├─ 2:73  RECTANGLE "Photo · Decorative Dhamaka gift box"            7,0     65.5×80  image(crop)
│   │   ├─ 2:74  RECTANGLE "Photo · Maroon dry fruit gift bag"              72.5,5  39×75    image(crop)
│   │   ├─ 2:75  RECTANGLE "Photo · Date Bites tin"                         42,29   37×51    image(crop)
│   │   └─ 2:76  RECTANGLE "Presentation base · dry fruit gifts"            0,78    116×2    image(crop)
│   ├─ 2:77  RECTANGLE "Offer badge · pink background"              0,79    116×22.5  #DD3D74
│   ├─ 2:78  TEXT      "Offer label · Up to 50% OFF"                2,83.5  112×13    Inter Semi Bold 10.6 / #FFFFFF / CENTER
│   └─ 2:79  TEXT      "Category label · Dry fruits"                4,112   108×13    Inter Medium 10.5 / #292C28 / CENTER
└─ 2:80  FRAME     "Gift category · Indian sweets"                271,47    116.5×135.5
    ├─ 2:81  RECTANGLE "Card · golden label background"             0,77    116.5×58.5 radius 12, #FBD594
    ├─ 2:83  FRAME     "Product imagery · Indian sweets"            0,0     116.5×80   clip
    │   ├─ 2:84  RECTANGLE "Photo · Haldiram kaju katli gift box"           3.5,1   96.5×79  image(crop)
    │   ├─ 2:85  RECTANGLE "Photo · Laddoo assortment in brass bowl"        49,23   65×57    image(crop)
    │   └─ 2:86  RECTANGLE "Presentation base · sweet gifts"                0,78    116.5×2  image(crop)
    ├─ 2:87  RECTANGLE "Offer badge · pink background"              0,79    116.5×22.5 #DD3D74
    ├─ 2:88  TEXT      "Offer label · Up to 40% OFF"                2,83.5  112.5×13  Inter Semi Bold 10.6 / #FFFFFF / CENTER
    └─ 2:89  TEXT      "Category label · Indian sweets"             4,112   108.5×13  Inter Medium 10.5 / #292C28 / CENTER
```

### 4.4 Text properties — frame `2:3`

| ID | Characters | Family | Style/Weight | Size | Line height | Color | Align |
|---|---|---|---|---|---|---|---|
| `2:57` | `Gifting Corner` | Inter | Bold / 700 | 17.5 | 21 px | `#B4073D` | CENTER |
| `2:67` | `Up to 40% OFF` | Inter | Semi Bold / 600 | 10.6 | 12.72 px | `#FFFFFF` | CENTER |
| `2:68` | `Chocolates &⏎Hampers` | Inter | Medium / 500 | 10.5 | 12.2 px | `#292C28` | CENTER |
| `2:78` | `Up to 50% OFF` | Inter | Semi Bold / 600 | 10.6 | 12.72 px | `#FFFFFF` | CENTER |
| `2:79` | `Dry Fruits` | Inter | Medium / 500 | 10.5 | 12.2 px | `#292C28` | CENTER |
| `2:88` | `Up to 40% OFF` | Inter | Semi Bold / 600 | 10.6 | 12.72 px | `#FFFFFF` | CENTER |
| `2:89` | `Indian Sweets` | Inter | Medium / 500 | 10.5 | 12.2 px | `#292C28` | CENTER |

### 4.5 Frame `2:4` — `03 · Zomato vouchers — editable`

Root: `2:4` FRAME 400×45 @1020,468 · clip · fill `#FDF3DB` · 2 children

```
├─ 2:90  FRAME  "Voucher · ₹200 Zomato"   12.5,3  181.5×41  clip, radius 8, fill #E9CA8D
│   ├─ 2:91  RECTANGLE "Brand icon · red rounded square"       5.1,5.2   31×31    radius 5.5, #E92E40
│   ├─ 2:92  TEXT      "Brand wordmark · zomato"               6.2,16    29×8     Inter Bold Italic 7 / lh 7.7 / ls −0.35 px / #FFFFFF / LEFT
│   ├─ 2:93  TEXT      "Voucher title · ₹200 Zomato Voucher"    39,8.7  129.5×12  Inter Bold 10.7 / lh 11.77 / #10140D / LEFT
│   ├─ 2:94  TEXT      "Eligibility · On order above ₹999"      39,23    132×11    Inter Regular 9.6 / lh 10.56 / #10140D / LEFT
│   └─ 2:95  VECTOR    "Action · right chevron"              170,16        4.3×8.6  stroke #11160E 1.3 CENTER, no fill
└─ 2:96  FRAME  "Voucher · ₹500 Zomato"  206.2,3  181.5×41  clip, radius 8, fill #E9CA8D
    ├─ 2:97  RECTANGLE "Brand icon · red rounded square"       5.1,5.2   31×31    radius 5.5, #E92E40
    ├─ 2:98  TEXT      "Brand wordmark · zomato"               6.2,16    29×8     Inter Bold Italic 7 / ls −0.35 px / #FFFFFF / LEFT
    ├─ 2:99  TEXT      "Voucher title · ₹500 Zomato Voucher"    39,8.7  129.5×12  Inter Bold 10.7 / #10140D / LEFT
    ├─ 2:100 TEXT      "Eligibility · On order above ₹1,999"    39,23    132×11    Inter Regular 9.6 / #10140D / LEFT
    └─ 2:101 VECTOR    "Action · right chevron"              170,16        4.3×8.6  stroke #11160E 1.3 CENTER
```

### 4.6 Text properties — frame `2:4`

| ID | Characters | Family | Style/Weight | Size | Line height | Letter spacing | Color | Align |
|---|---|---|---|---|---|---|---|---|
| `2:92` | `zomato` | Inter | Bold Italic / 700, slnt −10 | 7 | 7.7 px | −0.35 px | `#FFFFFF` | LEFT |
| `2:93` | `₹200 Zomato Voucher` | Inter | Bold / 700 | 10.7 | 11.77 px | 0 % | `#10140D` | LEFT |
| `2:94` | `On order above ₹999` | Inter | Regular / 400 | 9.6 | 10.56 px | 0 % | `#10140D` | LEFT |
| `2:98` | `zomato` | Inter | Bold Italic / 700, slnt −10 | 7 | 7.7 px | −0.35 px | `#FFFFFF` | LEFT |
| `2:99` | `₹500 Zomato Voucher` | Inter | Bold / 700 | 10.7 | 11.77 px | 0 % | `#10140D` | LEFT |
| `2:100` | `On order above ₹1,999` | Inter | Regular / 400 | 9.6 | 10.56 px | 0 % | `#10140D` | LEFT |

### 4.7 Frame `2:5` — `04 · Weekend party deals — editable`

Root: `2:5` FRAME 400×98 @1020,513 · clip · fill `#FFEDC2` · 7 children

```
├─ 2:102 RECTANGLE "Background · upper ornamental border and light rays"  0,0   400×44  image(crop)
├─ 2:103 RECTANGLE "Background · center gold rays behind headline"       78,44  246×38  GRADIENT_LINEAR #F7E2A7→#FFEDC2
├─ 2:104 RECTANGLE "Background · lower cream-gold surface"               78,82  246×16  image(crop)
├─ 2:105 RECTANGLE "Illustration · playing cards and champagne"           0,44   78×54  image(crop)
├─ 2:106 RECTANGLE "Illustration · glowing candle and Halloween pumpkin" 324,44  76×54  image(crop)
├─ 2:107 TEXT      "Headline · Weekend"                                  94,44   95×36  Cormorant Garamond Bold 31 / lh 36 / ls −2.85 px / #900A35 / LEFT
└─ 2:108 TEXT      "Headline · Party deals"                             189,44  119×36  Cormorant Garamond Bold Italic 31 / lh 36 / ls −1.4 px / #900A35 / LEFT
```

### 4.8 Text properties — frame `2:5`

| ID | Characters | Family | Style/Weight | Size | Line height | Letter spacing | Color |
|---|---|---|---|---|---|---|---|
| `2:107` | `Weekend` | Cormorant Garamond | Bold / 700 | 31 | 36 px | −2.85 px | `#900A35` |
| `2:108` | `Party Deals` | Cormorant Garamond | Bold Italic / 700 | 31 | 36 px | −1.4 px | `#900A35` |

### 4.9 Complete image-fill manifest (37 nodes)

All share `imageHash` `9712dc87d77d3d2ca14107fa2ee5cf1617a9fd12`, all `scaleMode: CROP`, all `scalingFactor: 1`, all filters neutral (exposure/contrast/saturation/temperature/tint/highlights/shadows = 0).

`imageTransform` is a 2×3 affine `[[a, b, tx], [c, d, ty]]` mapping node UV → atlas UV. Recorded verbatim below because it is the only way to reconstruct the correct sub-image from the atlas.

| Node | Name | Size | imageTransform |
|---|---|---|---|
| `2:6` | Header · scalloped arch top border | 400×19 | `[[1,0,0],[0,0.007853643,0.096570730]]` |
| `2:7` | Header · left arch and diya illustration | 94×55 | `[[0.235,0,0],[0,0.022734232,0.104424372]]` |
| `2:8` | Header · right arch and diya illustration | 91×55 | `[[0.2275,0,0.7725],[0,0.022734232,0.104424372]]` |
| `2:9` | Header · gold diamond divider | 65×8 | `[[0.1625,0,0.415],[0,0.003306797,0.114758112]]` |
| `2:13` | Background · gold gradient (card 1) | 116.8×263 | `[[0.292,0,0.03125],[0,0.004960196,0.185027555]]` |
| `2:15` | Background · gold gradient (card 2) | 117×125.5 | `[[0.2925,0,0.3545],[0,0.000826699,0.150719538]]` |
| `2:17` | Background · gold gradient (card 3) | 116.8×125.5 | `[[0.292,0,0.67675],[0,0.002893448,0.149066135]]` |
| `2:19` | Background · gold gradient (card 4) | 117×125 | `[[0.2925,0,0.3545],[0,0.002686773,0.206108391]]` |
| `2:21` | Background · gold gradient (card 5) | 116.8×125 | `[[0.292,0,0.67675],[0,0.002893448,0.206108391]]` |
| `2:29` | Product photo · IRIS tea light candle box | 100×103.5 | `[[0.25,0,0.0525],[0,0.042781688,0.191021129]]` |
| `2:55` | Heading ornament · left rule and diamonds | 115×12 | `[[0.2875,0,0.0425],[0,0.004960196,0.246616662]]` |
| `2:56` | Heading ornament · right rule and diamonds | 108×12 | `[[0.27,0,0.6625],[0,0.004960196,0.246616662]]` |
| `2:62` | Photo · Cadbury Silk miniature gift box | 40×79 | `[[0.1,0,0.04125],[0,0.032654621,0.260670543]]` |
| `2:63` | Photo · Cadbury box upper right edge | 44.5×20 | `[[0.11125,0,0.14125],[0,0.008266994,0.260670543]]` |
| `2:64` | Photo · Ferrero Rocher chocolate box | 65.5×59 | `[[0.16375,0,0.14125],[0,0.024387632,0.268937558]]` |
| `2:65` | Presentation base · left edge | 116×3 | `[[0.29,0,0.0325],[0,0.001240049,0.292498469]]` |
| `2:73` | Photo · Decorative Dhamaka gift box | 65.5×80 | `[[0.16375,0,0.3725],[0,0.033067975,0.260670543]]` |
| `2:74` | Photo · Maroon dry fruit gift bag | 39×75 | `[[0.0975,0,0.53625],[0,0.031001225,0.262737274]]` |
| `2:75` | Photo · Date Bites tin | 37×51 | `[[0.0925,0,0.46],[0,0.021080833,0.272657692]]` |
| `2:76` | Presentation base · dry fruit gifts | 116×2 | `[[0.29,0,0.355],[0,0.000826699,0.292911798]]` |
| `2:84` | Photo · Haldiram kaju katli gift box | 96.5×79 | `[[0.24125,0,0.68625],[0,0.032654621,0.261083871]]` |
| `2:85` | Photo · Laddoo assortment in brass bowl | 65×57 | `[[0.1625,0,0.8],[0,0.023560930,0.270177603]]` |
| `2:86` | Presentation base · sweet gifts | 116.5×2 | `[[0.29125,0,0.6775],[0,0.000826699,0.292911798]]` |
| `2:102` | Background · upper ornamental border and light rays | 400×44 | `[[1,0,0],[0,0.018187385,0.339206994]]` |
| `2:104` | Background · lower cream-gold surface | 246×16 | `[[0.615,0,0.195],[0,0.006613595,0.373101652]]` |
| `2:105` | Illustration · playing cards and champagne | 78×54 | `[[0.195,0,0],[0,0.022320883,0.357394367]]` |
| `2:106` | Illustration · glowing candle and Halloween pumpkin | 76×54 | `[[0.19,0,0.81],[0,0.022320883,0.357394367]]` |
| `2:123` | Product photo · printed dinner plates | 117×32 | `[[0.2925,0,0.3545],[0,0.013227189,0.151959583]]` |
| `2:124` | Product photo · gold votive candle | 60×34.5 | `[[0.15,0,0.3545],[0,0.014260564,0.165186778]]` |
| `2:125` | Product photo · folded green bedding | 57×34.5 | `[[0.1425,0,0.5045],[0,0.014260564,0.165186778]]` |
| `2:126` | Product photo · perfume and candle gifts | 40×66.5 | `[[0.1,0,0.67675],[0,0.027487753,0.151959583]]` |
| `2:127` | Product photo · Happy Diwali gift box | 46×66.5 | `[[0.115,0,0.77675],[0,0.027487753,0.151959583]]` |
| `2:128` | Product photo · incense and festive sweets | 30.8×66.5 | `[[0.077,0,0.89175],[0,0.027487753,0.151959583]]` |
| `2:129` | Product photo · black air fryer | 73.5×66.5 | `[[0.18375,0,0.3545],[0,0.027487753,0.208795160]]` |
| `2:130` | Product photo · blue JBL speaker | 43.5×66.5 | `[[0.10875,0,0.53825],[0,0.027487753,0.208795160]]` |
| `2:131` | Product photo · Halloween candy and pumpkin lanterns | 65×66 | `[[0.1625,0,0.67675],[0,0.027281078,0.209001839]]` |
| `2:132` | Product photo · skeleton Halloween costume | 51.8×66 | `[[0.1295,0,0.83925],[0,0.027281078,0.209001839]]` |

> Frame `2:4` (Zomato vouchers) contains **zero** image fills — it is entirely solid-colour rectangles plus text plus one vector chevron. It can be built in Flutter with no assets at all.

### 4.10 Strokes — the complete list (only 3 nodes in the file)

| Node | Name | Stroke | Weight | Align |
|---|---|---|---|---|
| `2:10` | Heading · Grand Diwali sale | SOLID `#AC2852` | 0.9 | OUTSIDE |
| `2:95` | Action · right chevron (`2:90`) | SOLID `#11160E` | 1.3 | CENTER |
| `2:101` | Action · right chevron (`2:96`) | SOLID `#11160E` | 1.3 | CENTER |

`2:10`'s 0.9 px outside stroke on a text node is how the bubbly Girassol headline gets its weight — in Flutter this maps to a `TextStyle` with a `Paint`-based stroke foreground layered under the fill.

No dash patterns. No stroke weights on frames. No opacity on strokes.

---

## 5. DESIGN TOKENS EXTRACTED

### 5.1 Colour palette (every distinct value in the file)

| Hex | Role | Used on |
|---|---|---|
| `#FDF3DB` | page/frame background cream | `2:2`, `2:3`, `2:4` |
| `#FFEDC2` | weekend banner cream | `2:5` |
| `#F7E2A7` | gradient start | `2:103` |
| `#FBD594` | gifting card label gold | `2:59`, `2:70`, `2:81` |
| `#FFE6AD` | original-price chip cream | `2:24` |
| `#FFE4A7` | offer cream pill | `2:30`, `2:36`, `2:42`, `2:48` |
| `#E9CA8D` | voucher chip background | `2:90`, `2:96` |
| `#B20B43` | sale price badge red | `2:26` |
| `#B30740` | offer value pill red | `2:31`, `2:37`, `2:43`, `2:49` |
| `#B4073D` | gifting heading red | `2:57` |
| `#AC2852` | headline fill + stroke | `2:10` |
| `#A52F51` | headline subtitle | `2:11` |
| `#9C1350` | "Pixel lights at" magenta | `2:23`, `2:122` |
| `#900A35` | weekend headline deep red | `2:107`, `2:108` |
| `#DD3D74` | gifting offer badge pink | `2:66`, `2:77`, `2:87` |
| `#E92E40` | Zomato brand red | `2:91`, `2:97` |
| `#292C28` | primary ink (near-black green) | 12 text nodes |
| `#10140D` | voucher ink | `2:93`, `2:94`, `2:99`, `2:100` |
| `#11160E` | chevron stroke | `2:95`, `2:101` |
| `#FFFFFF` | white | 7 text nodes |

### 5.2 Typography scale

| Family | Weights used | Sizes | Where |
|---|---|---|---|
| **Girassol** | Regular 400 | 30 | Brand headline only (`2:10`) |
| **Cormorant Garamond** | Bold 700, Bold Italic 700 | 31 | Weekend banner headline only (`2:107`, `2:108`) |
| **Bree Serif** | Regular 400 | 10.5, 13.5 | Tall card titles (`2:22`, `2:23`) |
| **Inter** | Regular 400, Medium 500, Semi Bold 600, Bold 700, Bold Italic 700 | 7, 8.3, 9.6, 9.8, 10.5, 10.6, 10.7, 12.3, 12.7, 15.5, 17.5 | everything else |

**Font availability risk:** Girassol, Bree Serif and Cormorant Garamond are Google Fonts. `NOT VERIFIED` — whether they are already bundled in the Flutter app; that check belongs in the implementation phase.

### 5.3 Radius scale

`5`, `5.5`, `6`, `8`, `12`, `13` — no single consistent scale. Values are all inline (no Figma radius variables/styles exist in this file — checked, none returned).

### 5.4 Spacing scale

Effective gutters and margins measured across frames: **12.5 px** (page margin, product-grid gutter), **13 px** (gifting-grid gutter), **12 px** (product-grid bottom margin). All consistent with a nominal **12–13 px** rhythm.

---

## 6. REUSABLE COMPONENTS AND ASSETS

### 6.1 Repeated structural patterns (Flutter widget candidates)

| Pattern | Instances | Node IDs | Widget shape |
|---|---|---|---|
| **Small product card** (offer pill + title + photos) | 4 | `2:14`, `2:16`, `2:18`, `2:20` | `ProductCard(imageSet, offerPrefix, offerValue, title)` |
| **Tall featured product card** | 1 | `2:12` | `FeaturedProductCard` — needs its own layout |
| **Gifting card** (photo stack + gold panel + pink badge) | 3 | `2:58`, `2:69`, `2:80` | `GiftingCard(imageSet, offerLabel, categoryLabel)` |
| **Zomato voucher chip** | 2 | `2:90`, `2:96` | `ZomatoVoucher(amount, threshold)` — pixel-identical apart from two strings |
| **Offer cream pill + red pill pair** | 4 | `2:30/31`, `2:36/37`, `2:42/43`, `2:48/49` | `OfferPill(prefix, value)` |
| **Section heading with ornaments** | 1 | `2:55`, `2:56`, `2:57` | `OrnamentedHeading(text)` |

The `2:90` / `2:96` pair is the strongest reuse case — identical dimensions, identical children, only `₹200`/`₹500` and `₹999`/`₹1,999` differ.

### 6.2 Asset classification

**Distinct image sources:** 1 atlas bitmap in Figma, but **37 distinct intended assets** after UV-cropping. Logical asset groups:

| Group | Node IDs | Count | Description |
|---|---|---|---|
| Festival header ornaments | `2:6`, `2:7`, `2:8`, `2:9` | 4 | scalloped border, 2 diya/arch illustrations, gold diamond divider |
| Card backgrounds | `2:13`, `2:15`, `2:17`, `2:19`, `2:21` | 5 | gold gradient plates, one per product card (each a different UV window → visually distinct) |
| Diwali product photos | `2:29`, `2:123`, `2:124`, `2:125`, `2:126`, `2:127`, `2:128` | 7 | tea lights, plates, votive, bedding, perfume set, Happy Diwali box, incense |
| Appliance / Halloween photos | `2:129`, `2:130`, `2:131`, `2:132` | 4 | air fryer, JBL speaker, Halloween candy, skeleton costume |
| Gifting ornaments | `2:55`, `2:56` | 2 | left/right rule + diamonds |
| Gifting product photos | `2:62`, `2:63`, `2:64`, `2:65`, `2:73`, `2:74`, `2:75`, `2:76`, `2:84`, `2:85`, `2:86` | 11 | Cadbury ×2, Ferrero, bases ×3, Dhamaka box, dry-fruit bag, Date Bites, kaju katli, laddoo |
| Weekend banner art | `2:102`, `2:104`, `2:105`, `2:106` | 4 | top ornament + rays, lower surface, playing cards, pumpkin/candle |
| **Total** | | **37** | |

**Vector / no-asset nodes:**

- `2:95`, `2:101` — chevrons. Native `Icon(Icons.chevron_right)` or a `CustomPainter` path. No bitmap needed.
- All `SOLID`-filled rectangles (price pills, badges, icons) — pure Flutter `Container` + `BoxDecoration`.
- `2:103` — the only true gradient; `LinearGradient` in Flutter.

**Text-reconstructed logos:**

- `2:92`, `2:98` — the zomato wordmark is live text in `Inter Bold Italic` with −0.35 px tracking, not a bitmap. Flutter can reproduce it with the same font/style, or swap in the official brand SVG. Decision recorded as **open**, to be settled at implementation.

### 6.3 Screenshot references

| Frame | Temp path | Size |
|---|---|---|
| `2:2` | `C:\Users\Admin\AppData\Local\Temp\figma-bridge\01_Grand_Diwali_sale_editable-2_2-1793985132480.png` | 400×350, 139,040 B |
| `2:3` | `C:\Users\Admin\AppData\Local\Temp\figma-bridge\02_Gifting_corner_editable-2_3-1793985442473.png` | 400×192, 73,335 B |
| `2:4` | `C:\Users\Admin\AppData\Local\Temp\figma-bridge\03_Zomato_vouchers_editable-2_4-1793985442779.png` | 400×45, 6,235 B |
| `2:5` | `C:\Users\Admin\AppData\Local\Temp\figma-bridge\04_Weekend_party_deals_editable-2_5-1793985442960.png` | 400×98, 44,852 B |

These are export-buffer files in the OS temp directory, **not** project assets. Nothing was written into the Flutter project.

---

## 7. NOT VERIFIED — explicit list

Everything below could not be read or is genuinely ambiguous. Nothing was guessed.

| # | Item | Why not verified |
|---|---|---|
| 1 | Atlas bitmap pixel dimensions | `getImageByHash` returns `null`; `getBytesAsync` gives byte length (2,732,260) but not a decoded width/height. Header not decoded by design. |
| 2 | Whether every atlas UV window is pixel-perfect `NOT VERIFIED` quality at 2× density | Requires an actual render comparison, which needs export — out of scope for this phase. |
| 3 | Figma variables / paint styles / text styles associated with these nodes | No `boundVariables`, no `fillStyleId`, no `textStyleId` were returned for any node — the file appears to use zero local styles, but full library audit was not requested and not run. |
| 4 | Whether Girassol / Bree Serif / Cormorant Garamond are already bundled in the Flutter app | Requires reading `pubspec.yaml` and font assets — outside this read-only Figma scope. |
| 5 | Whether the Zomato mark is intended as official brand asset | Layer named "wordmark" but contains live text. Design intent ambiguous. |
| 6 | Figma-side `constraints` / responsive behaviour | Not present — every frame is a fixed 400 px absolute layout; no constraint data applies. |
| 7 | Component master definitions | None exist. All 4 frames are plain FRAMEs; there are zero `COMPONENT` / `COMPONENT_SET` nodes in the file. Reuse in §6.1 is inferred from structural repetition, not from Figma components. |
| 8 | Original product prices / discount arithmetic correctness | Not a design property; pricing text read verbatim, values not audited for business correctness. |
| 9 | Colour space (sRGB vs display-P3) of fills | API returned RGBA without profile info. |
| 10 | Whether page has other hidden content | Only one page exists; all its children were walked. No hidden nodes found. This is verified-empty, listed for completeness. |

---

## 8. SUMMARY TABLE — ONE-LINE PER FRAME

| Frame | Node | Size | Layers | Image fills | Text nodes | Auto-layout | Effects | Radius | Clip |
|---|---|---|---|---|---|---|---|---|---|
| 01 · Grand Diwali sale | `2:2` | 400×350 | 56 | 20 | 20 | none | none | 6, 13, 6 | yes |
| 02 · Gifting corner | `2:3` | 400×192 | 33 | 13 | 7 | none | none | 12 | yes |
| 03 · Zomato vouchers | `2:4` | 400×45 | 13 | **0** | 6 | none | none | 5.5, 8 | yes |
| 04 · Weekend party deals | `2:5` | 400×98 | 8 | 4 | 2 | none | none | — | yes |
| **Total** | | **685 px tall** | **110** | **37** | **35** | | | | |

---

## 9. STATUS

- Inspection scope: **complete** — all 4 frames, all 110 nodes recursively.
- Figma file state: **unmodified**.
- Flutter project: **unmodified**.
- Assets exported: **none**.
- Implementation: **not started**.

Ready for the implementation phase whenever you give the go.