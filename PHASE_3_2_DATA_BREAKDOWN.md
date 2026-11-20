# Phase 3.2 — Data Inventory Verification & Breakdown

**Status:** Verified  
**Date:** November 6, 2026  
**Scope:** Grand Diwali Sale (`3:2454`) through Gifting Corner (`3:2456`)

---

## 1. Image Assets — Detailed Breakdown

### Critical Finding: Artwork Image Structure

The Figma design uses **ONE single shared raster image** (not 10 independent assets).

- **Image Hash:** `9712dc87d77d3d2ca14107fa2ee5cf1617a9fd12`
- **Full Image Dimensions:** 400 × 2400 px
- **Scale Mode:** FILL
- **Shared Across:** All 4 frames in `Festive offers` (`3:2453`)
- **Each frame clips a vertical strip** of this single image using Y-offset positioning

The "10 image assets" from the Phase 3.2 inventory was an **estimate for a dynamic Flutter implementation** — not what exists in Figma. Here is the corrected breakdown:

### Actual Figma Image Assets

| # | Image Name | Figma Node | Type | Actually in Figma? | Notes |
|---|---|---|---|---|---|
| 1 | Master promotional artwork | `3:2455` / `3:2457` / `3:2459` / `3:2461` | Single raster image (400×2400) | **YES** — VERIFIED | One image, hash `9712dc87...`, clipped into 4 viewports. All 4 RECTANGLE nodes reference the identical `imageHash`. |

**That is 1 actual image asset in Figma.**

### Estimated Image Assets for Flutter Implementation

If the Flutter app renders this UI dynamically (not as a single image), the following individual assets would be needed. These are **NOT separate images in Figma** — they are visual regions within the master artwork:

| # | Image Name | Section | Type | Visible in Figma? | Notes |
|---|---|---|---|---|---|
| 1 | Grand Diwali Sale header background | Grand Diwali Sale | Background / Hero banner | YES — baked into master artwork, clip region y: 224–~290 | Festive typography with diya lamps, dark gradient background |
| 2 | Diwali Lights thumbnail (pixel lights) | Grand Diwali Sale → Card 1 | Card image | YES — baked into master artwork | Shows pixel string lights product photo |
| 3 | Diwali Decor thumbnail (tea light candles) | Grand Diwali Sale → Card 2 | Card image | YES — baked into master artwork | Shows tea light candle product photo with MRP strikethrough |
| 4 | Artisanal Gift Boxes thumbnail | Grand Diwali Sale → Card 3 | Card image | YES — baked into master artwork | Shows decorative gift boxes |
| 5 | Appliances & Gadgets thumbnail | Grand Diwali Sale → Card 4 | Card image | YES — baked into master artwork | Shows kitchen/electronic appliances |
| 6 | Halloween Party thumbnail | Grand Diwali Sale → Card 5 | Card image | YES — baked into master artwork | Shows skeleton costume, fake blood, Halloween props |
| 7 | Bedsheets, Decor & Dining banner | Grand Diwali Sale → Bottom banner | Promotional banner | YES — baked into master artwork, clip region y: ~510–574 | Wide lifestyle campaign image |
| 8 | Chocolates & Hampers composite | Gifting Corner → Card 1 | Card image | YES — baked into master artwork | Shows Cadbury Silk Miniatures + Ferrero Rocher |
| 9 | Dry Fruits composite | Gifting Corner → Card 2 | Card image | YES — baked into master artwork | Shows premium gift box + Date Bites tin |
| 10 | Indian Sweets composite | Gifting Corner → Card 3 | Card image | YES — baked into master artwork | Shows Haldiram's Kaju Katli + ladoos bowl |

**Summary:**
- **Figma actual image assets:** **1** (single master artwork)
- **Estimated separate assets for dynamic Flutter UI:** **10** (sliced/extracted from master artwork)

---

## 2. Interactive Controls — Detailed Verification

### Figma Prototype Interactions Check

A script inspection of all nodes under `Festive offers` (`3:2453`), `Grand Diwali sale artwork` (`3:2454`), and `Gifting corner offers` (`3:2456`) confirmed:

- **`node.reactions`:** Empty array on every node
- **`node.hyperlink`:** `null` on every node
- **Total Figma clickable nodes:** **0**

### Visually Implied Controls

These are controls that *would* be interactive in the Flutter app based on the visual design pattern (tappable cards/banners), but have **no actual Figma prototype wiring**:

| # | Control Name | Section | Purpose | Figma Clickable Node? |
|---|---|---|---|---|
| 1 | Diwali Lights Card | Grand Diwali Sale | Navigate to Diwali lights product listing (Starting ₹69) | **NO** — no reactions, no hyperlink |
| 2 | Diwali Decor Card | Grand Diwali Sale | Navigate to candles & decor listing (₹149, MRP ₹599) | **NO** — no reactions, no hyperlink |
| 3 | Artisanal Gift Boxes Card | Grand Diwali Sale | Navigate to gift boxes category (Up to 70% OFF) | **NO** — no reactions, no hyperlink |
| 4 | Appliances & Gadgets Card | Grand Diwali Sale | Navigate to electronics/appliances (Up to 80% OFF) | **NO** — no reactions, no hyperlink |
| 5 | Halloween Party Card | Grand Diwali Sale | Navigate to Halloween themed products (Up to 85% OFF) | **NO** — no reactions, no hyperlink |
| 6 | Bedsheets, Decor & Dining Banner | Grand Diwali Sale | Navigate to home decor/dining collection (Starting ₹69) | **NO** — no reactions, no hyperlink |
| 7 | Chocolates & Hampers Card | Gifting Corner | Navigate to chocolate gift hampers (Up to 40% OFF) | **NO** — no reactions, no hyperlink |
| 8 | Dry Fruits Card | Gifting Corner | Navigate to dry fruit gift boxes (Up to 50% OFF) | **NO** — no reactions, no hyperlink |
| 9 | Indian Sweets Card | Gifting Corner | Navigate to traditional sweets (Up to 40% OFF) | **NO** — no reactions, no hyperlink |

**Summary:**
- **Figma verified clickable controls:** **0**
- **Visually implied interactive controls (for Flutter):** **9**
- **All 9 are architectural assumptions** — the Figma design provides no interaction data

---

## 3. API Data Groups — Detailed Breakdown

These are **estimated** data structures for a dynamic Flutter implementation. No backend API exists in Figma.

### Data Group 1: `festive_hero_and_picks`

| Field | Type | Example Value | Notes |
|---|---|---|---|
| `section_id` | String | `"grand_diwali_sale"` | Section identifier |
| `section_title` | String | `"Grand Diwali Sale"` | Main heading |
| `sub_title` | String | `"Essential Festive Picks"` | Sub-section heading |
| `background_image_url` | String | CDN URL | Hero header artwork |
| `background_color` | String | `"#FFF4D9"` | Parent container background (verified from Figma) |
| `categories[]` | Array of 5 | See below | Festive pick category cards |
| `categories[].id` | String | `"diwali_lights"` | Category identifier |
| `categories[].title` | String | `"Diwali Lights"` | Card title |
| `categories[].subtitle` | String | `"Pixel lights"` | Product descriptor |
| `categories[].price_label` | String | `"Starting ₹69"` | Price/discount text |
| `categories[].original_price` | String? | `"₹599"` | Strikethrough MRP (visible on Diwali Decor card only) |
| `categories[].discount_label` | String? | `"Up to 80% OFF"` | Discount badge (on cards 3, 4, 5) |
| `categories[].image_url` | String | CDN URL | Category thumbnail |
| `categories[].deep_link` | String | `"app://category/diwali-lights"` | Navigation target |

- **Number of records:** 1 section header + 5 category items = **6 records**
- **UI elements using this data:** Grand Diwali Sale header, "Essential Festive Picks" label, 5 category cards

### Data Group 2: `campaign_banner`

| Field | Type | Example Value | Notes |
|---|---|---|---|
| `banner_id` | String | `"bedsheets_decor_dining"` | Banner identifier |
| `title` | String | `"Bedsheets, Decor & Dining"` | Banner heading |
| `price_label` | String | `"Starting ₹69"` | Price callout |
| `image_url` | String | CDN URL | Full-width banner image |
| `deep_link` | String | `"app://collection/home-decor"` | Navigation target |

- **Number of records:** **1 record**
- **UI elements using this data:** The wide promotional banner between festive picks and gifting corner

### Data Group 3: `gifting_corner`

| Field | Type | Example Value | Notes |
|---|---|---|---|
| `section_id` | String | `"gifting_corner"` | Section identifier |
| `section_title` | String | `"Gifting Corner"` | Section heading |
| `gift_categories[]` | Array of 3 | See below | Gift category cards |
| `gift_categories[].id` | String | `"chocolates_hampers"` | Category identifier |
| `gift_categories[].title` | String | `"Chocolates & Hampers"` | Card title |
| `gift_categories[].discount_label` | String | `"Up to 40% OFF"` | Discount badge text |
| `gift_categories[].image_url` | String | CDN URL | Composite product image |
| `gift_categories[].deep_link` | String | `"app://collection/gifting-chocolates"` | Navigation target |

- **Number of records:** 1 section header + 3 gift category items = **4 records**
- **UI elements using this data:** "Gifting Corner" header, 3 gifting category cards

---

## 4. Static Design Data vs. Dynamic Backend Data

### A. Static Design Data (from Figma, hardcoded in Flutter)

| Data | Source | Value |
|---|---|---|
| Parent container background color | Figma node `3:2453` fill | `#FFF4D9` (solid) |
| Frame layout direction | Figma property | Column (vertical stack) |
| Grand Diwali Sale frame dimensions | Figma node `3:2454` | 400 × 350 px |
| Gifting Corner frame dimensions | Figma node `3:2456` | 400 × 192 px |
| Clip behavior | Figma property | `clip: true` on both frames |
| Section ordering | Figma child order | Grand Diwali Sale → Gifting Corner |

### B. Dynamic Backend Data (must come from API)

| Data | Reason |
|---|---|
| Category names & titles | Content changes per campaign/season |
| Price labels (₹69, ₹149, etc.) | Prices are dynamic, linked to inventory |
| Discount percentages (40%, 50%, 70%, 80%, 85%) | Promotions change frequently |
| Original/MRP prices (₹599 strikethrough) | Dynamic pricing |
| Product/category thumbnail images | CDN-hosted, change per campaign |
| Banner images | Campaign-specific creative assets |
| Deep-link navigation targets | Routing to category/collection screens |
| Section visibility/ordering | CMS-controlled feature flags |

### C. Ambiguous / Architectural Decision Items

| Data | Issue |
|---|---|
| Festive decorative elements (diyas, sparkles, lights) | Could be static Flutter assets OR part of dynamic banner images. Design intent unclear from Figma. |
| Card background styling (rounded corners, gradients) | Partially visible in artwork but actual card styling would be Flutter-side. NOT VERIFIED whether gradient backgrounds exist as separate design tokens. |
| Section header typography | Baked into artwork. Font family, weight, and size are NOT VERIFIED — no text nodes exist in Figma. |

---

## 5. Artwork Image Architecture — Verified

### Confirmed: ONE Single Shared Image

| Property | Value | Verification |
|---|---|---|
| Image hash | `9712dc87d77d3d2ca14107fa2ee5cf1617a9fd12` | Script-verified via `node.fills[0].imageHash` |
| Total dimensions | 400 × 2400 px | Script-verified via node dimensions |
| Scale mode | FILL | Script-verified |
| Image transform | Identity matrix `[[1,0,0],[0,1,0]]` | Script-verified — no rotation, scaling, or skewing |
| Shared across nodes | `3:2455`, `3:2457`, `3:2459`, `3:2461` | All 4 nodes return identical `imageHash` |
| Clipping method | Parent frame clips; child RECTANGLE positioned at negative Y offset | Verified |

### Clip Region Map

| Frame | Y-Offset | Visible Region (pixels) | Height |
|---|---|---|---|
| Grand Diwali Sale (`3:2454`) | y: -224 | Row 224 → 574 | 350 px |
| Gifting Corner (`3:2456`) | y: -574 | Row 574 → 766 | 192 px |
| Zomato Voucher (`3:2458`) | y: -766 | Row 766 → 811 | 45 px |
| Weekend Party Deals (`3:2460`) | y: -811 | Row 811 → 909 | 98 px |

**The artwork above row 224 and below row 909 is clipped away and not visible in the current design.**

---

## 6. Final Verified Count

| Metric | Count | Verification Status |
|---|---|---|
| **Sections (in scope)** | **2** (Grand Diwali Sale, Gifting Corner) | VERIFIED — direct siblings in Figma, node IDs `3:2454` and `3:2456` |
| **Intermediate sections** | **0** | VERIFIED — no nodes between them in the parent's children array |
| **Cards (category tiles)** | **8** (5 festive picks + 3 gifting cards) | VERIFIED — visually confirmed from 4× scale screenshots |
| **Banners** | **1** (Bedsheets, Decor & Dining) | VERIFIED — visible in Grand Diwali Sale artwork |
| **Figma image assets** | **1** (single 400×2400 master artwork) | VERIFIED — identical `imageHash` across all 4 nodes |
| **Estimated Flutter image assets** | **10** (if built dynamically) | ESTIMATED — these would be extracted/replaced individual assets |
| **Figma clickable controls** | **0** | VERIFIED — `reactions` and `hyperlink` are empty/null on all nodes |
| **Visually implied controls** | **9** (8 cards + 1 banner) | ESTIMATED — based on visual card/banner pattern |
| **Figma text nodes** | **0** | VERIFIED — all text is rasterized in the artwork |
| **API data groups** | **3** | ESTIMATED — `festive_hero_and_picks`, `campaign_banner`, `gifting_corner` |
| **Total data records** | **11** (6 + 1 + 4) | ESTIMATED |

---

### Confidence Notes

| Item | Confidence | Reason |
|---|---|---|
| Section count and ordering | HIGH | Directly from Figma node tree |
| Single shared artwork image | HIGH | Programmatically verified via imageHash comparison |
| Zero Figma interactions | HIGH | Programmatically verified via reactions/hyperlink inspection |
| Card count (8) | HIGH | Visually confirmed at 4× resolution |
| Banner count (1) | HIGH | Visually confirmed |
| Individual image asset count (10) | MEDIUM | Estimated for dynamic implementation; some cards may share assets or need additional sub-images |
| API data groups (3) | LOW | Architectural estimate; actual backend may combine or split differently |
| Control purposes / deep-links | LOW | No Figma prototype data; purposes assumed from visual context |
| Font families and text styles | NOT VERIFIED | No text nodes; all typography is rasterized |
| Card dimensions and spacing | NOT VERIFIED | Cannot measure individual cards within rasterized artwork |

---

*End of Data Inventory Verification. Stopped per instructions. Awaiting approval before any implementation work.*
