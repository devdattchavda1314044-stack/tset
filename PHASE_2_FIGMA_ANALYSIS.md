# PHASE 2 — FIGMA ANALYSIS & COMPLETE UI MAPPING REPORT

**Project:** `D:\projects\master\main-user-app`  
**Figma File:** `Untitled`  
**Figma Page:** `Page 1` (Node ID: `0:1`)  
**Target Frame:** `Blinkit festive home` (Node ID: `3:2382`)  
**Analysis Date:** 2026-11-02  
**Analyst:** Senior UI Reverse Engineer & Flutter Architecture Analyst  

---

## 1. Frame Information

| Property | Value |
|---|---|
| **Frame Name** | `Blinkit festive home` |
| **Node ID** | `3:2382` |
| **Canvas Coordinates** | X: `532`, Y: `-298` |
| **Dimensions** | Width: `400 px`, Height: `2400 px` |
| **Layout Mode** | `VERTICAL` (Column auto-layout) |
| **Clips Content** | `true` |
| **Item Spacing** | `0 px` |
| **Padding** | Top: `0 px`, Right: `0 px`, Bottom: `0 px`, Left: `0 px` |
| **Background Fill** | Solid `#FFFFFF` (`rgba(255, 255, 255, 1.0)`) |
| **Total Child Sections** | 5 primary sections |
| **Height Verification** | 224 + 685 + 563 + 672 + 256 = **2400 px** (exact match) |

---

## 2. Complete Section Hierarchy

```
Blinkit festive home [FRAME 3:2382] (400×2400)
├── 1. Delivery and navigation [FRAME 3:2383] (400×224)
│   ├── Festive light strand [VECTOR 3:2384] (330×55)
│   ├── Festive light 1..20 [ELLIPSE 3:2385..3:2404] (3×4 each)
│   ├── Status bar [FRAME 3:2405] (400×26)
│   │   ├── Time [TEXT 3:2406] "2:19"
│   │   └── Device status [FRAME 3:2407] (84×13)
│   │       ├── map-pin [FRAME 3:2666] -> Vector [3:2667]
│   │       ├── headphones [FRAME 3:2669] -> Vector [3:2670]
│   │       ├── Network [TEXT 3:2410] "LTE"
│   │       ├── signal [FRAME 3:2672] -> Vector [3:2673]
│   │       └── Battery [FRAME 3:2412] -> Charge [TEXT 3:2413] "78"
│   ├── Delivery summary [FRAME 3:2414] (400×70)
│   │   ├── Delivery address [FRAME 3:2415] (231×60)
│   │   │   ├── Brand [TEXT 3:2416] "Blinkit in"
│   │   │   ├── Delivery time [TEXT 3:2417] "8 minutes"
│   │   │   └── Address [TEXT 3:2418] "HOME - B/h nature park, 130 manas ⌄"
│   │   └── Account actions [FRAME 3:2419] (36×36)
│   │       └── Profile [FRAME 3:2426] -> Person [VECTOR 3:2427]
│   ├── Search field [FRAME 3:2428] (374×50) [ABSOLUTE @ 13, 103]
│   │   ├── search [FRAME 3:2675] -> Vector [3:2676]
│   │   ├── Search placeholder [TEXT 3:2430] "Search \"healthy snacks\""
│   │   ├── Divider [RECTANGLE 3:2431] (1×19)
│   │   └── mic [FRAME 3:2678] -> Vector [3:2679]
│   └── Shopping categories [FRAME 3:2433] (390×48) [ABSOLUTE @ 5, 169]
│       ├── Category "All" [FRAME 3:2434] (46×48) [shopping-bag 3:2681, label 3:2436, indicator 3:2437]
│       ├── Category "Party" [FRAME 3:2438] (46×48) [spade 3:2684, label 3:2440]
│       ├── Category "Electronics" [FRAME 3:2441] (46×48) [headphones 3:2687, label 3:2443]
│       ├── Category "Beauty" [FRAME 3:2444] (46×48) [Beauty icon 3:2445, label 3:2446]
│       ├── Category "Gifting" [FRAME 3:2447] (46×48) [gift 3:2690, label 3:2449]
│       └── Category "Decor" [FRAME 3:2450] (46×48) [lamp 3:2693, label 3:2452]
│
├── 2. Festive offers [FRAME 3:2453] (400×685)
│   ├── Grand Diwali sale artwork [FRAME 3:2454] (400×350)
│   │   └── Original artwork [RECTANGLE 3:2455] (400×2400 @ 0,-224)
│   ├── Gifting corner offers [FRAME 3:2456] (400×192)
│   │   └── Original artwork [RECTANGLE 3:2457] (400×2400 @ 0,-574)
│   ├── Zomato voucher offers [FRAME 3:2458] (400×45)
│   │   └── Original artwork [RECTANGLE 3:2459] (400×2400 @ 0,-766)
│   └── Weekend party deals artwork [FRAME 3:2460] (400×98)
│       └── Original artwork [RECTANGLE 3:2461] (400×2400 @ 0,-811)
│
├── 3. Weekend party shopping [FRAME 3:2462] (400×563)
│   ├── Party collections [FRAME 3:2463] (400×82)
│   │   ├── Collection tab 1 (Halloween Specials) [FRAME 3:2464] (136×78) [active]
│   │   ├── Collection tab 2 (Candy Corner) [FRAME 3:2470] (112×74)
│   │   └── Collection tab 3 (Card Party & Poker Sets) [FRAME 3:2476] (136×74)
│   ├── Party product carousel [FRAME 3:2482] (400×355)
│   │   ├── Product 1: "Fake Blood (Red) - Toyshine" [FRAME 3:2483] (112×342)
│   │   ├── Product 2: "Picfest Fake Currency For Game Set" [FRAME 3:2505] (112×342)
│   │   ├── Product 3: "Parax Halloween Skeleton Costume (Large)" [FRAME 3:2529] (112×342)
│   │   └── Product 4: "Yellow Pumpkin Jack O Lantern LED" [FRAME 3:2554] (112×342)
│   ├── Browse party products [FRAME 3:2577] (400×90)
│   │   └── See all products button [FRAME 3:2578] (376×46)
│   └── Exclusive payment offers [FRAME 3:2583] (400×36)
│       └── Original artwork [RECTANGLE 3:2584] (400×2400 @ 0,-1436)
│
├── 4. Recommended and featured collections [FRAME 3:2585] (400×672)
│   ├── Frequently bought [FRAME 3:2586] (400×233)
│   │   ├── Section heading [TEXT 3:2587] "Frequently bought"
│   │   ├── Frequently bought categories [FRAME 3:2588] (376×94)
│   │   │   ├── Category card "Chocolates & Candies" [FRAME 3:2589] (182×94)
│   │   │   └── Category card "Oil, Ghee & Masala" [FRAME 3:2593] (182×94)
│   │   └── Browse frequent purchases [FRAME 3:2597] (376×47)
│   │       └── See all products button [FRAME 3:2598] (376×46)
│   ├── Featured this week [FRAME 3:2603] (400×210)
│   │   ├── Section heading [TEXT 3:2604] "Featured this week"
│   │   └── Featured brand carousel [FRAME 3:2605] (392×138)
│   │       ├── Lifelong brand in focus [FRAME 3:2606] (116×138)
│   │       ├── Google Play E-Card [FRAME 3:2609] (116×138)
│   │       ├── Portronics brand in focus [FRAME 3:2612] (116×138)
│   │       └── Featured promotion [FRAME 3:2615] (116×138)
│   └── Festive season essentials campaign [FRAME 3:2618] (400×229)
│       └── Original artwork [RECTANGLE 3:2619] (400×2400 @ 0,-1915)
│
└── 5. Grocery and kitchen [FRAME 3:2620] (400×256)
    ├── Section heading [TEXT 3:2621] "Grocery & Kitchen"
    └── Grocery category grid [FRAME 3:2622] (376×262)
        ├── Category row 1 [FRAME 3:2623] (376×126)
        │   ├── Vegetables & Fruits [FRAME 3:2624] (88×126)
        │   ├── Atta, Rice & Dal [FRAME 3:2629] (88×126)
        │   ├── Oil, Ghee & Masala [FRAME 3:2634] (88×126)
        │   └── Dairy, Bread & Eggs [FRAME 3:2639] (88×126)
        └── Category row 2 [FRAME 3:2644] (376×126)
            ├── Bakery & Biscuits [FRAME 3:2645] (88×126)
            ├── Breakfast & Cereals [FRAME 3:2650] (88×126)
            ├── Sauces & Spreads [FRAME 3:2655] (88×126)
            └── Kitchen Appliances [FRAME 3:2660] (88×126)
```

---

## 3. Section-by-Section Measurements

### Section 1: Delivery and Navigation (`3:2383`)
- **Dimensions:** Width `400 px`, Height `224 px`
- **Background Fill:** Linear Gradient (`GRADIENT_LINEAR`)
  - 0%: `#F63664`
  - 60%: `#AD0A40`
  - 100%: `#9E0041`
- **Layout Direction:** Vertical Auto-layout (`itemSpacing: 0`)
- **Padding:** Top `0`, Right `0`, Bottom `0`, Left `0`
- **Clip Content:** `true`

#### Nested Sub-elements:
1. **Festive Light Strand (`3:2384`):**
   - Type: `VECTOR`, Width: `330 px`, Height: `55 px`, X: `36`, Y: `0`
   - Stroke: `#F9D48E` at `0.6 px` weight.
2. **20 Festive Bulbs (`3:2385` – `3:2404`):**
   - Type: `ELLIPSE`, Size: `3 × 4 px` each
   - Fill: `#FFF1AA`
   - Drop Shadow Effect: Color `#FFD28C`, Radius `5 px`, Offset `(0, 0)`, Spread `0`
   - Positions trace parabolic curve across Y: `5 px` to `44.86 px` to `5 px`.
3. **Status Bar (`3:2405`):**
   - Dimensions: `400 × 26 px`, Layout: Horizontal (`SPACE_BETWEEN`), Padding: Left `26`, Right `26`
   - Time (`3:2406`): "2:19", Inter Medium 12px, Color `#21141D`
   - Device Status (`3:2407`): Width `84 px`, Height `13 px`, Horizontal gap `4 px`
     - Map Pin (`3:2666`): `11 × 11 px`, Vector stroke `#26131D` (1.7px)
     - Headphones (`3:2669`): `12 × 12 px`, Vector stroke `#26131D` (1.7px)
     - Network (`3:2410`): "LTE", Inter Regular 8px, Color `#26131D`
     - Signal (`3:2672`): `13 × 13 px`, Vector stroke `#26131D` (1.7px)
     - Battery Badge (`3:2412`): `18 × 12 px`, Radius `5 px`, Fill `#4A102A`, Padding `0, 3, 0, 3`
     - Battery Text (`3:2413`): "78", Inter Regular 10px, Color `#F67B95`
4. **Delivery Summary (`3:2414`):**
   - Dimensions: `400 × 70 px`, Layout: Horizontal (`SPACE_BETWEEN`), Padding: Left `13`, Right `13`
   - Delivery Address Column (`3:2415`): Width `231 px`, Height `60 px`, Gap `3 px`
     - Brand (`3:2416`): "Blinkit in", Inter Bold 11px, Color `#FFFFFF`
     - Delivery Time (`3:2417`): "8 minutes", Inter Extra Bold 25px, Line-height `100%`, Color `#FFFFFF`
     - Address (`3:2418`): "HOME - B/h nature park, 130 manas ⌄", Inter Regular 13px, Color `#FFFFFF`
   - Account Actions (`3:2419`): `36 × 36 px`
     - Profile Circle (`3:2426`): `36 × 36 px`, Radius `100 px` (circle), Fill `#273037`
     - Person Icon (`3:2427`): Vector `22 × 26 px`, Fill `#FFFFFF`
5. **Search Field (`3:2428`):**
   - Positioning: `ABSOLUTE` @ X: `13`, Y: `103`
   - Dimensions: `374 × 50 px`, Radius `12 px`, Fill Solid `#FFFFFF`
   - Layout: Horizontal, Padding: Left `12`, Right `12`, Gap `11 px`, Align: Center
   - Search Icon (`3:2675`): `21 × 21 px`, Vector stroke `#36363D` (1.7px)
   - Search Placeholder (`3:2430`): "Search \"healthy snacks\"", Inter Regular 13px, Color `#333333`
   - Divider (`3:2431`): `1 × 19 px`, Fill Solid `#F1F1F3`
   - Mic Icon (`3:2678`): `17 × 17 px`, Vector stroke `#36363D` (1.7px)
6. **Shopping Categories Tabs (`3:2433`):**
   - Positioning: `ABSOLUTE` @ X: `5`, Y: `169`
   - Dimensions: `390 × 48 px`, Layout: Horizontal (`SPACE_BETWEEN`), 6 Category items
   - Category Item Dimensions: `46 × 48 px`, Gap `3 px`, Align: Center
   - Items:
     - 1. All (`3:2434`): Icon `shopping-bag` (`3:2681`, 23×23, stroke #FFFFFF 1.7px), Text "All" (Inter Bold 10px #FFFFFF), Underline indicator (`3:2437`: 37×3px, radius 2px, fill #FFFFFF)
     - 2. Party (`3:2438`): Icon `spade` (`3:2684`, 23×23, stroke #FFFFFF 1.7px), Text "Party" (Inter Regular 10px #FFFFFF)
     - 3. Electronics (`3:2441`): Icon `headphones` (`3:2687`, 23×23, stroke #FFFFFF 1.7px), Text "Electronics" (Inter Regular 10px #FFFFFF)
     - 4. Beauty (`3:2444`): Icon `Beauty icon` (`3:2445`, 23×23, stroke #FFFFFF 1.2px), Text "Beauty" (Inter Regular 10px #FFFFFF)
     - 5. Gifting (`3:2447`): Icon `gift` (`3:2690`, 23×23, stroke #FFFFFF 1.7px), Text "Gifting" (Inter Regular 10px #FFFFFF)
     - 6. Decor (`3:2450`): Icon `lamp` (`3:2693`, 23×23, stroke #FFFFFF 1.7px), Text "Decor" (Inter Regular 10px #FFFFFF)

---

### Section 2: Festive Offers (`3:2453`)
- **Dimensions:** Width `400 px`, Height `685 px`, Y: `224`
- **Background Fill:** Solid `#FFF4D9`
- **Layout Direction:** Vertical Auto-layout (`itemSpacing: 0`)
- **Padding:** Top `0`, Right `0`, Bottom `0`, Left `0`
- **Clip Content:** `true`

#### Nested Sub-elements:
1. **Grand Diwali Sale Artwork (`3:2454`):**
   - Dimensions: `400 × 350 px`, Clips Content: `true`
   - Artwork Rectangle (`3:2455`): `400 × 2400 px` @ (0, -224)
   - Image Hash: `9712dc87d77d3d2ca14107fa2ee5cf1617a9fd12`
2. **Gifting Corner Offers (`3:2456`):**
   - Dimensions: `400 × 192 px`, Clips Content: `true`
   - Artwork Rectangle (`3:2457`): `400 × 2400 px` @ (0, -574)
   - Image Hash: `9712dc87d77d3d2ca14107fa2ee5cf1617a9fd12`
3. **Zomato Voucher Offers (`3:2458`):**
   - Dimensions: `400 × 45 px`, Clips Content: `true`
   - Artwork Rectangle (`3:2459`): `400 × 2400 px` @ (0, -766)
   - Image Hash: `9712dc87d77d3d2ca14107fa2ee5cf1617a9fd12`
4. **Weekend Party Deals Artwork (`3:2460`):**
   - Dimensions: `400 × 98 px`, Clips Content: `true`
   - Artwork Rectangle (`3:2461`): `400 × 2400 px` @ (0, -811)
   - Image Hash: `9712dc87d77d3d2ca14107fa2ee5cf1617a9fd12`

---

### Section 3: Weekend Party Shopping (`3:2462`)
- **Dimensions:** Width `400 px`, Height `563 px`, Y: `909`
- **Background Fill:** Solid `#FFFFFF`
- **Layout Direction:** Vertical Auto-layout (`itemSpacing: 0`)
- **Clip Content:** `true`

#### Nested Sub-elements:
1. **Party Collections Tabs (`3:2463`):**
   - Dimensions: `400 × 82 px`, Layout: Horizontal, Padding: `4, 8, 0, 8`, Background: `#FFF1D0`, Align: End
   - **Tab 1 — Active ("Halloween Specials") (`3:2464`):**
     - Dimensions: `136 × 78 px`, Radii: `[23, 23, 0, 0]`, Background: `#850C30`, Padding: `3, 0, 0, 0`, Gap: `5 px`
     - Price Badge (`3:2465`): "Starting at ₹39", Inter Semi Bold 8px, Color `#FFFFFF`, Align Center
     - Label Card (`3:2466`): `136 × 60 px`, Radii: `[22, 22, 0, 0]`, Background `#FFFFFF`, Padding: `0, 7, 0, 7`, Gap `7 px`
     - Thumbnail (`3:2467`): `37 × 45 px`, Artwork @ (-24, -942)
     - Text (`3:2469`): "Halloween\nSpecials", Inter Bold 10px, Line-height `14px`, Color `#950738`
   - **Tab 2 — Inactive ("Candy Corner") (`3:2470`):**
     - Dimensions: `112 × 74 px`, Radii: `[23, 23, 0, 0]`, Background: `#C8A364`, Padding: `3, 0, 0, 0`, Gap: `5 px`
     - Price Badge (`3:2471`): "Starting at ₹19", Inter Semi Bold 8px, Color `#FFFFFF`, Align Center
     - Label Card (`3:2472`): `112 × 56 px`, Radii: `[22, 22, 0, 0]`, Background `#FFF7DE`, Padding: `0, 7, 0, 7`, Gap `7 px`
     - Thumbnail (`3:2473`): `37 × 45 px`, Artwork @ (-168, -942)
     - Text (`3:2475`): "Candy\nCorner", Inter Regular 10px, Line-height `14px`, Color `#36363D`
   - **Tab 3 — Inactive ("Card Party & Poker Sets") (`3:2476`):**
     - Dimensions: `136 × 74 px`, Radii: `[23, 23, 0, 0]`, Background: `#C8A364`, Padding: `3, 0, 0, 0`, Gap: `5 px`
     - Price Badge (`3:2477`): "Starting at ₹49", Inter Semi Bold 8px, Color `#FFFFFF`, Align Center
     - Label Card (`3:2478`): `136 × 56 px`, Radii: `[22, 22, 0, 0]`, Background `#FFF7DE`, Padding: `0, 7, 0, 7`, Gap `7 px`
     - Thumbnail (`3:2479`): `37 × 45 px`, Artwork @ (-289, -942)
     - Text (`3:2481`): "Card Party\n& Poker Sets", Inter Regular 10px, Line-height `14px`, Color `#36363D`

2. **Party Product Carousel (`3:2482`):**
   - Dimensions: `400 × 355 px`, Layout: Horizontal, Padding: `13, 0, 0, 8`, Item Spacing: `12 px`
   - **Product 1 (`3:2483`):** Width `112 px`, Height `342 px`
     - Purchase Box (`3:2484`): `112 × 166 px`, Fill `#F7F8FD`, Stroke `#E3E5ED` (0.7px), Radius `8 px`
       - Photo (`3:2485`): `112 × 129 px`, Artwork @ (-8, -1004)
       - Footer (`3:2487`): `112 × 37 px`, Padding Left `8 px`
       - Pack size: "50 ml", Inter Semi Bold 10px, Color `#36363D`
       - Add Button (`3:2489`): `56 × 37 px`, Radius `8 px`, Fill `#FFFFFF`, Stroke `#27870D` (1px), Text "ADD" (Inter Bold 12px `#27870D`)
     - Price Row (`3:2491`): Gap `3 px`, Height `28 px`
       - Price Tag (`3:2492`): Fill `#FFDA67`, Text "₹49", Inter Bold 18px `#36363D`
       - Original Price (`3:2494`): "₹299", Inter Regular 9px `#6C7385`
     - Savings (`3:2495`): "₹250 OFF", Inter Bold 10px `#3478FF`
     - Name (`3:2496`): "Fake Blood (Red) - Toyshine", Inter Medium 12px `#36363D`, Line-height `15px`
     - Attribute Badge (`3:2498`): Fill `#FBF6E6`, Stroke `#E5DDB9` (0.5px), Radius `3 px`, Padding `3, 3, 3, 3`, Text "1.18\" x 1.18\" x 3.20\"" (Inter Semi Bold 9px `#685310`)
     - Availability Row (`3:2500`): Delivery "◉ 8 mins" (8px `#6C7385`), Stock "▣ 1 left" (8px `#6C7385`)
     - Related Pill (`3:2503`): Fill `#EFFFF0`, Stroke `#91D69B` (0.5px), Radius `3 px`, Text "See more like this ›" (8px `#384C54`)
   - **Product 2 (`3:2505`):** Width `112 px`, Height `342 px`
     - Purchase Box (`3:2506`): Photo @ (-132, -1004), Pack size "1 pack" (10px), Add Button (56×37)
     - Price: Current "₹99" (Fill `#FFFFFF`, 18px `#36363D`), Original "₹450" (9px `#6C7385`)
     - Name: "Picfest Fake Currency For Game Set", Inter Medium 12px `#36363D`
     - Attribute: "Paper" (9px `#685310` in `#FBF6E6` badge)
     - Rating (`3:2521`): Stars "★★★★☆" (14px `#F8C537`), Count "4,009" (8px `#6C7385`)
     - Availability: "◉ 8 mins", "▣ 3 left"
     - Related Pill: "See more like this ›"
   - **Product 3 (`3:2529`):** Width `112 px`, Height `342 px`
     - Purchase Box (`3:2530`): Photo @ (-257, -1004), Pack size "1 pc" (10px), Add Button (56×37)
     - Price: Current "₹229" (Fill `#FFDA67`, 18px `#36363D`), Original "₹749" (9px `#6C7385`)
     - Savings: "₹520 OFF" (10px `#3478FF`)
     - Name: "Parax Halloween Skeleton Costume (Large)", Inter Medium 12px `#36363D`
     - Attributes: 2 badges: "Fleece" and "16 years" (9px `#685310`)
     - Recent Sales: "🔵 1k+ sold last week" (10px `#6C7385`)
     - Availability: "◉ 8 mins", "▣ 1 left"
     - Related Pill: "All Kid’s Costumes ›"
   - **Product 4 (`3:2554`):** Width `112 px`, Height `342 px`
     - Purchase Box (`3:2555`): Photo @ (-382, -1004), Pack size "1 pc" (10px), Add Button (56×37)
     - Price: Current "₹149" (Fill `#FFDA67`, 18px `#36363D`), Original "₹299" (9px `#6C7385`)
     - Savings: "₹140 OFF" (10px `#3478FF`)
     - Name: "Yellow Pumpkin Jack O Lantern LED", Inter Medium 12px `#36363D`
     - Attribute: "Burnt Orange" (9px `#685310`)
     - Recent Sales: "🔵 1k+ sold last week" (10px `#6C7385`)
     - Availability: "◉ 8 mins", "▣ 2 left"
     - Related Pill: "See more like this ›"

3. **Browse Party Products (`3:2577`):**
   - Dimensions: `400 × 90 px`, Padding: `22, 12, 0, 12`
   - See All Products Button (`3:2578`): `376 × 46 px`, Fill `#FFFFFF`, Stroke `#E3E5ED` (0.6px), Radius `8 px`
     - Thumbnail (`3:2579`): `66 × 38 px`, Artwork @ (-108, -1370)
     - Label (`3:2581`): "See all products", Inter Semi Bold 12px `#3E4C87`
     - Forward Chevron (`3:2582`): Vector `5 × 8 px`, Fill `#3E4C87`

4. **Exclusive Payment Offers (`3:2583`):**
   - Dimensions: `400 × 36 px`, Y: `527`
   - Artwork Rectangle (`3:2584`): `400 × 2400 px` @ (0, -1436)

---

### Section 4: Recommended and Featured Collections (`3:2585`)
- **Dimensions:** Width `400 px`, Height `672 px`, Y: `1472`
- **Layout Direction:** Vertical Auto-layout (`itemSpacing: 0`)
- **Clip Content:** `true`

#### Nested Sub-elements:
1. **Frequently Bought (`3:2586`):**
   - Dimensions: `400 × 233 px`, Padding: `16, 12, 0, 12`, Gap `15 px`
   - Section Heading (`3:2587`): "Frequently bought", Inter Bold 15px `#36363D`
   - Frequently Bought Row (`3:2588`): Width `376 px`, Height `94 px`, Gap `12 px`
     - **Card 1 (`3:2589`):** `182 × 94 px`, Radius `12 px`, Fill `#E5F3F3`
       - Assortment Thumbnail (`3:2590`): `182 × 67 px`, Artwork @ (-12, -1523)
       - Category Name (`3:2592`): "Chocolates & Candies", Inter Regular 10px `#36363D`, Height `27 px`, Center aligned
     - **Card 2 (`3:2593`):** `182 × 94 px`, Radius `12 px`, Fill `#E5F3F3`
       - Assortment Thumbnail (`3:2594`): `182 × 67 px`, Artwork @ (-206, -1523)
       - Category Name (`3:2596`): "Oil, Ghee & Masala", Inter Regular 10px `#36363D`, Height `27 px`, Center aligned
   - Browse Frequent Purchases Button Container (`3:2597`): `376 × 47 px` [ABSOLUTE @ 12, 161]
     - Button (`3:2598`): `376 × 46 px`, Fill `#E5F3F3`, Stroke `#E5F3F3` (0.6px), Radius `8 px`
     - Thumbnail (`3:2599`): `66 × 38 px`, Artwork @ (-108, -1636)
     - Label (`3:2601`): "See all products", Inter Semi Bold 12px `#3E4C87`
     - Chevron (`3:2602`): Vector `5 × 8 px`, Fill `#3E4C87`

2. **Featured This Week (`3:2603`):**
   - Dimensions: `400 × 210 px`, Gap `16 px`
   - Section Heading (`3:2604`): "Featured this week", Inter Bold 15px `#36363D`, Padding Left `12 px`
   - Brand Carousel (`3:2605`): `392 × 138 px` [ABSOLUTE @ 8, 36], Horizontal layout, Gap `8 px`
     - **Card 1 ("Lifelong brand in focus") (`3:2606`):** `116 × 138 px`, Radius `13 px`, Stroke `#3478FF` (2.5px), Artwork @ (-8, -1741)
     - **Card 2 ("Google Play E-Card") (`3:2609`):** `116 × 138 px`, Radius `13 px`, Stroke `#3478FF` (2.5px), Artwork @ (-132, -1741)
     - **Card 3 ("Portronics brand in focus") (`3:2612`):** `116 × 138 px`, Radius `13 px`, Stroke `#3478FF` (2.5px), Artwork @ (-257, -1741)
     - **Card 4 ("Featured promotion") (`3:2615`):** `116 × 138 px`, Radius `13 px`, Stroke `#3478FF` (2.5px), Artwork @ (-382, -1741)

3. **Festive Season Essentials Campaign (`3:2618`):**
   - Dimensions: `400 × 229 px`, Y: `443`
   - Artwork Rectangle (`3:2619`): `400 × 2400 px` @ (0, -1915)

---

### Section 5: Grocery and Kitchen (`3:2620`)
- **Dimensions:** Width `400 px`, Height `256 px`, Y: `2144`
- **Background Fill:** Solid `#FFFFFF`
- **Layout Direction:** Vertical Auto-layout, Padding: `14, 12, 0, 12`, Gap `11 px`
- **Clip Content:** `true`

#### Nested Sub-elements:
1. **Section Heading (`3:2621`):**
   - Dimensions: `376 × 20 px`, Text: "Grocery & Kitchen", Inter Bold 15px, Color `#36363D`
2. **Grocery Category Grid (`3:2622`):**
   - Dimensions: `376 × 262 px`, Layout: Vertical, Gap `10 px`
   - **Row 1 (`3:2623`):** `376 × 126 px`, Horizontal layout, Gap `8 px`
     - Item 1 (`3:2624`): `88 × 126 px`, Gap `4 px`
       - Image Box (`3:2625`): `88 × 94 px`, Radius `12 px`, Fill `#E5F3F3`, Artwork @ (-12, -2189)
       - Label (`3:2628`): "Vegetables &\nFruits", Inter Regular 11px `#36363D`, Center aligned, Line-height `14px`
     - Item 2 (`3:2629`): `88 × 126 px`, Gap `4 px`
       - Image Box (`3:2630`): `88 × 94 px`, Radius `12 px`, Fill `#E5F3F3`, Artwork @ (-108, -2189)
       - Label (`3:2633`): "Atta, Rice &\nDal", Inter Regular 11px `#36363D`, Center aligned, Line-height `14px`
     - Item 3 (`3:2634`): `88 × 126 px`, Gap `4 px`
       - Image Box (`3:2635`): `88 × 94 px`, Radius `12 px`, Fill `#E5F3F3`, Artwork @ (-204, -2189)
       - Label (`3:2638`): "Oil, Ghee &\nMasala", Inter Regular 11px `#36363D`, Center aligned, Line-height `14px`
     - Item 4 (`3:2639`): `88 × 126 px`, Gap `4 px`
       - Image Box (`3:2640`): `88 × 94 px`, Radius `12 px`, Fill `#E5F3F3`, Artwork @ (-300, -2189)
       - Label (`3:2643`): "Dairy, Bread &\nEggs", Inter Regular 11px `#36363D`, Center aligned, Line-height `14px`
   - **Row 2 (`3:2644`):** `376 × 126 px`, Horizontal layout, Gap `8 px`
     - Item 5 (`3:2645`): `88 × 126 px`, Gap `4 px`
       - Image Box (`3:2646`): `88 × 94 px`, Radius `12 px`, Fill `#E5F3F3`, Artwork @ (-12, -2325)
       - Label (`3:2649`): "Bakery & Biscuits", Inter Regular 11px `#36363D`, Center aligned, Line-height `14px`
     - Item 6 (`3:2650`): `88 × 126 px`, Gap `4 px`
       - Image Box (`3:2651`): `88 × 94 px`, Radius `12 px`, Fill `#E5F3F3`, Artwork @ (-108, -2325)
       - Label (`3:2654`): "Breakfast & Cereals", Inter Regular 11px `#36363D`, Center aligned, Line-height `14px`
     - Item 7 (`3:2655`): `88 × 126 px`, Gap `4 px`
       - Image Box (`3:2656`): `88 × 94 px`, Radius `12 px`, Fill `#E5F3F3`, Artwork @ (-204, -2325)
       - Label (`3:2659`): "Sauces & Spreads", Inter Regular 11px `#36363D`, Center aligned, Line-height `14px`
     - Item 8 (`3:2660`): `88 × 126 px`, Gap `4 px`
       - Image Box (`3:2661`): `88 × 94 px`, Radius `12 px`, Fill `#E5F3F3`, Artwork @ (-300, -2325)
       - Label (`3:2664`): "Kitchen Appliances", Inter Regular 11px `#36363D`, Center aligned, Line-height `14px`

---

## 4. Typography Specifications

All text nodes in this frame exclusively use the **Inter** font family across 5 distinct weights.

| Font Family | Weight | Weight Value | Sizes Used | Component Examples |
|---|---|---|---|---|
| Inter | Regular | `400` | 8px, 9px, 10px, 11px, 13px, 14px | Network badge (8px), Original price (9px), Delivery/stock info (8px), Category tabs (10px), Address & Search (13px), Star glyphs (14px), Grocery categories (11px) |
| Inter | Medium | `500` | 12px | Clock "2:19", Product card titles (12px) |
| Inter | Semi Bold | `600` | 8px, 9px, 10px, 12px | Tab starting price (8px), Attribute badge (9px), Pack size (10px), "See all products" button label (12px) |
| Inter | Bold | `700` | 10px, 11px, 12px, 15px, 18px | Active category tab (10px), "Blinkit in" (11px), Savings "₹250 OFF" (10px), "ADD" button (12px), Section headings (15px), Current price amount (18px) |
| Inter | Extra Bold | `800` | 25px | Delivery arrival estimate "8 minutes" (25px) |

### Detailed Typography Style Usage Table

| Text Content / Role | Node ID | Size | Weight | Line Height | Letter Spacing | Color Hex | Text Align |
|---|---|---|---|---|---|---|---|
| Status Time ("2:19") | `3:2406` | 12px | Medium (500) | Auto | 0% | `#21141D` | Left |
| Status Network ("LTE") | `3:2410` | 8px | Regular (400) | Auto | 0% | `#26131D` | Left |
| Status Battery ("78") | `3:2413` | 10px | Regular (400) | Auto | 0% | `#F67B95` | Left |
| Brand Prefix ("Blinkit in") | `3:2416` | 11px | Bold (700) | Auto | 0% | `#FFFFFF` | Left |
| Delivery Time ("8 minutes") | `3:2417` | 25px | Extra Bold (800) | 100% | 0% | `#FFFFFF` | Left |
| Address String | `3:2418` | 13px | Regular (400) | Auto | 0% | `#FFFFFF` | Left |
| Search Placeholder | `3:2430` | 13px | Regular (400) | Auto | 0% | `#333333` | Left |
| Active Category Tab ("All") | `3:2436` | 10px | Bold (700) | Auto | 0% | `#FFFFFF` | Left |
| Inactive Category Tabs | `3:2440..52` | 10px | Regular (400) | Auto | 0% | `#FFFFFF` | Left |
| Tab Starting Price | `3:2465/71/77`| 8px | Semi Bold (600) | Auto | 0% | `#FFFFFF` | Center |
| Active Collection Label | `3:2469` | 10px | Bold (700) | 14px | 0% | `#950738` | Left |
| Inactive Collection Label | `3:2475/81` | 10px | Regular (400) | 14px | 0% | `#36363D` | Left |
| Product Pack Size | `3:2488..59` | 10px | Semi Bold (600) | Auto | 0% | `#36363D` | Left |
| "ADD" Action Button | `3:2490..61` | 12px | Bold (700) | Auto | 0% | `#27870D` | Left |
| Product Price Current | `3:2493..64` | 18px | Bold (700) | Auto | 0% | `#36363D` | Left |
| Product Price Strikethrough | `3:2494..65` | 9px | Regular (400) | Auto | 0% | `#6C7385` | Left |
| Discount Tag ("₹250 OFF") | `3:2495..66` | 10px | Bold (700) | 13px | 0% | `#3478FF` | Left |
| Product Title | `3:2496..67` | 12px | Medium (500) | 15px | 0% | `#36363D` | Left |
| Product Attribute Tag | `3:2499..70` | 9px | Semi Bold (600) | Auto | 0% | `#685310` | Left |
| Delivery / Stock Info | `3:2501..74` | 8px | Regular (400) | Auto | 0% | `#6C7385` | Left |
| Product Related Pill | `3:2504..76` | 8px | Regular (400) | Auto | 0% | `#384C54` | Left |
| Star Glyphs ("★★★★☆") | `3:2522` | 14px | Regular (400) | Auto | 0% | `#F8C537` | Left |
| Star Reviews Count ("4,009")| `3:2523` | 8px | Regular (400) | Auto | 0% | `#6C7385` | Left |
| Recent Sales ("1k+ sold...")| `3:2548/71` | 10px | Regular (400) | Auto | 0% | `#6C7385` | Left |
| "See all products" Label | `3:2581/2601`| 12px | Semi Bold (600) | Auto | 0% | `#3E4C87` | Left |
| Section Headings | `3:2587/2604/21`| 15px| Bold (700) | Auto | 0% | `#36363D` | Left |
| Frequent Categories Label | `3:2592/96` | 10px | Regular (400) | Auto | 0% | `#36363D` | Left |
| Grocery Grid Category Labels| `3:2628..64` | 11px | Regular (400) | 14px | 0% | `#36363D` | Center |

---

## 5. Color and Gradient Specifications

### Primary Palette & Roles

| Color Role | Hex Code | Opacity | Component Usages |
|---|---|---|---|
| **Header Gradient Start** | `#F63664` | 1.0 | Navigation top background |
| **Header Gradient Mid** | `#AD0A40` | 1.0 | Navigation middle background |
| **Header Gradient End** | `#9E0041` | 1.0 | Navigation bottom background |
| **Active Tab Primary** | `#850C30` | 1.0 | Active party collection tab background |
| **Active Tab Text** | `#950738` | 1.0 | Active collection label text |
| **Inactive Tab Gold** | `#C8A364` | 1.0 | Inactive party collection tab background |
| **Inactive Tab Cream** | `#FFF7DE` | 1.0 | Inactive party collection label container |
| **Festive Section Tint** | `#FFF4D9` | 1.0 | Festive offers section background |
| **Party Collections Bar** | `#FFF1D0` | 1.0 | Tab strip container background |
| **Primary Text Dark** | `#36363D` | 1.0 | Headings, titles, current price, category labels |
| **Muted Text / Secondary**| `#6C7385` | 1.0 | Strikethrough price, delivery/stock, review count |
| **Accent Action Green** | `#27870D` | 1.0 | ADD button border and text |
| **Discount Highlight Blue**| `#3478FF` | 1.0 | Savings badge, featured brand card borders |
| **CTA Link Navy Blue** | `#3E4C87` | 1.0 | "See all products" label and chevron vector |
| **Price Tag Gold Yellow** | `#FFDA67` | 1.0 | Highlighted price container fill |
| **Star Rating Gold** | `#F8C537` | 1.0 | Product rating stars fill |
| **Attribute Tag Background**| `#FBF6E6` | 1.0 | Specification badge fill |
| **Attribute Tag Border** | `#E5DDB9` | 1.0 | Specification badge border (0.5px) |
| **Attribute Tag Text** | `#685310` | 1.0 | Specification badge text |
| **Related Tag Background** | `#EFFFF0` | 1.0 | "See more like this" badge fill |
| **Related Tag Border** | `#91D69B` | 1.0 | "See more like this" badge border (0.5px) |
| **Related Tag Text** | `#384C54` | 1.0 | "See more like this" badge text |
| **Card Surface Soft Blue**| `#E5F3F3` | 1.0 | Category thumbnail boxes, frequent category cards |
| **Card Container Light** | `#F7F8FD` | 1.0 | Product photograph card background |
| **Divider / Subtle Border**| `#E3E5ED` | 1.0 | Card border (0.7px), See all button border (0.6px)|
| **Search Divider** | `#F1F1F3` | 1.0 | Search bar vertical separator |
| **Status Bar Icon Tint** | `#26131D` | 1.0 | Map pin, headphones, signal stroke |
| **Battery Level Text** | `#F67B95` | 1.0 | Battery percentage text |
| **Battery Capsule Fill** | `#4A102A` | 1.0 | Battery background fill |
| **Festive Light Wire** | `#F9D48E` | 1.0 | Strand vector stroke (0.6px) |
| **Festive Light Bulb** | `#FFF1AA` | 1.0 | Bulb ellipse fill |
| **Festive Light Glow** | `#FFD28C` | 1.0 | Bulb drop shadow glow (radius 5px) |

---

## 6. Image and Icon Inventory

### A. Raster Images & Master Artwork Discovery

> [!IMPORTANT]
> **CRITICAL ARCHITECTURAL FINDING:**  
> In the Figma file, all **28 image layers** share the **identical image hash**:  
> `9712dc87d77d3d2ca14107fa2ee5cf1617a9fd12`.  
> Each layer is a `400 × 2400 px` RECTANGLE placed with specific negative offsets `(X, Y)` inside clipped container frames. They represent sliced viewports into a single master raster screen canvas.

#### Image Layers Breakdown (All 28 Layers):

| Section | Container Frame | Container Node ID | Container Size | Artwork Node ID | Offset (X, Y) | Target Visual |
|---|---|---|---|---|---|---|
| 2. Festive offers | Grand Diwali sale artwork | `3:2454` | 400 × 350 | `3:2455` | `(0, -224)` | Grand Diwali Sale hero banner |
| 2. Festive offers | Gifting corner offers | `3:2456` | 400 × 192 | `3:2457` | `(0, -574)` | Gifting corner promotional banner |
| 2. Festive offers | Zomato voucher offers | `3:2458` | 400 × 45 | `3:2459` | `(0, -766)` | Zomato gold voucher ribbon |
| 2. Festive offers | Weekend party deals artwork | `3:2460` | 400 × 98 | `3:2461` | `(0, -811)` | Weekend party deals banner |
| 3. Weekend party | Collection thumbnail 1 | `3:2467` | 37 × 45 | `3:2468` | `(-24, -942)` | Halloween Specials icon thumbnail |
| 3. Weekend party | Collection thumbnail 2 | `3:2473` | 37 × 45 | `3:2474` | `(-168, -942)`| Candy Corner icon thumbnail |
| 3. Weekend party | Collection thumbnail 3 | `3:2479` | 37 × 45 | `3:2480` | `(-289, -942)`| Card Party icon thumbnail |
| 3. Weekend party | Product photograph 1 | `3:2485` | 112 × 129 | `3:2486` | `(-8, -1004)` | Fake Blood product photo |
| 3. Weekend party | Product photograph 2 | `3:2507` | 112 × 129 | `3:2508` | `(-132, -1004)`| Fake Currency product photo |
| 3. Weekend party | Product photograph 3 | `3:2531` | 112 × 129 | `3:2532` | `(-257, -1004)`| Skeleton Costume product photo |
| 3. Weekend party | Product photograph 4 | `3:2556` | 112 × 129 | `3:2557` | `(-382, -1004)`| Pumpkin LED product photo |
| 3. Weekend party | Product assortment (Browse) | `3:2579` | 66 × 38 | `3:2580` | `(-108, -1370)`| Party products mini preview |
| 3. Weekend party | Exclusive payment offers | `3:2583` | 400 × 36 | `3:2584` | `(0, -1436)` | Payment bank offers ribbon |
| 4. Recommended | Category assortment 1 | `3:2590` | 182 × 67 | `3:2591` | `(-12, -1523)` | Chocolates & Candies illustration |
| 4. Recommended | Category assortment 2 | `3:2594` | 182 × 67 | `3:2595` | `(-206, -1523)`| Oil, Ghee & Masala illustration |
| 4. Recommended | Product assortment (Browse) | `3:2599` | 66 × 38 | `3:2600` | `(-108, -1636)`| Frequent purchases mini preview |
| 4. Recommended | Brand artwork 1 (Lifelong) | `3:2607` | 116 × 138 | `3:2608` | `(-8, -1741)` | Lifelong brand promo card |
| 4. Recommended | Brand artwork 2 (Google Play)| `3:2610` | 116 × 138 | `3:2611` | `(-132, -1741)`| Google Play E-Card promo card |
| 4. Recommended | Brand artwork 3 (Portronics) | `3:2613` | 116 × 138 | `3:2614` | `(-257, -1741)`| Portronics brand promo card |
| 4. Recommended | Brand artwork 4 (Promotion) | `3:2616` | 116 × 138 | `3:2617` | `(-382, -1741)`| Special brand promo card |
| 4. Recommended | Festive season essentials | `3:2618` | 400 × 229 | `3:2619` | `(0, -1915)` | Festive essentials campaign banner|
| 5. Grocery | Grocery assortment 1 | `3:2626` | 88 × 94 | `3:2627` | `(-12, -2189)` | Vegetables & Fruits artwork |
| 5. Grocery | Grocery assortment 2 | `3:2631` | 88 × 94 | `3:2632` | `(-108, -2189)`| Atta, Rice & Dal artwork |
| 5. Grocery | Grocery assortment 3 | `3:2636` | 88 × 94 | `3:2637` | `(-204, -2189)`| Oil, Ghee & Masala artwork |
| 5. Grocery | Grocery assortment 4 | `3:2641` | 88 × 94 | `3:2642` | `(-300, -2189)`| Dairy, Bread & Eggs artwork |
| 5. Grocery | Grocery assortment 5 | `3:2647` | 88 × 94 | `3:2648` | `(-12, -2325)` | Bakery & Biscuits artwork |
| 5. Grocery | Grocery assortment 6 | `3:2652` | 88 × 94 | `3:2653` | `(-108, -2325)`| Breakfast & Cereals artwork |
| 5. Grocery | Grocery assortment 7 | `3:2657` | 88 × 94 | `3:2658` | `(-204, -2325)`| Sauces & Spreads artwork |
| 5. Grocery | Grocery assortment 8 | `3:2662` | 88 × 94 | `3:2663` | `(-300, -2325)`| Kitchen Appliances artwork |

### B. Vector & Icon Nodes

| Icon / Name | Figma Node ID | Bounding Size | Path Stroke / Fill | Color | Component Association |
|---|---|---|---|---|---|
| `Festive light strand` | `3:2384` | 330 × 55 px | Stroke `0.6 px` | `#F9D48E` | Decorative header garland wire |
| `map-pin` (Vector) | `3:2667` | 7.3 × 9.2 px | Stroke `1.7 px` | `#26131D` | Status bar location icon |
| `headphones` (Vector) | `3:2670` | 9.0 × 9.0 px | Stroke `1.7 px` | `#26131D` | Status bar audio device icon |
| `signal` (Vector) | `3:2673` | 10.8 × 8.7 px| Stroke `1.7 px` | `#26131D` | Status bar cellular signal icon |
| `Person` (Vector) | `3:2427` | 22.0 × 26.0 px| Fill Solid | `#FFFFFF` | Header profile avatar icon |
| `search` (Vector) | `3:2676` | 15.8 × 15.8 px| Stroke `1.7 px` | `#36363D` | Search bar leading icon |
| `mic` (Vector) | `3:2679` | 9.9 × 14.2 px | Stroke `1.7 px` | `#36363D` | Search bar trailing voice search |
| `shopping-bag` (Vector) | `3:2682` | 17.3 × 19.2 px| Stroke `1.7 px` | `#FFFFFF` | Category "All" icon |
| `spade` (Vector) | `3:2685` | 19.2 × 18.2 px| Stroke `1.7 px` | `#FFFFFF` | Category "Party" icon |
| `headphones` (Vector) | `3:2688` | 17.3 × 17.3 px| Stroke `1.7 px` | `#FFFFFF` | Category "Electronics" icon |
| `Beauty icon` (Vector) | `3:2445` | 23.0 × 23.0 px| Stroke `1.2 px` | `#FFFFFF` | Category "Beauty" icon |
| `gift` (Vector) | `3:2691` | 17.3 × 18.2 px| Stroke `1.7 px` | `#FFFFFF` | Category "Gifting" icon |
| `lamp` (Vector) | `3:2694` | 15.3 × 19.2 px| Stroke `1.7 px` | `#FFFFFF` | Category "Decor" icon |
| `Forward` (Vector) | `3:2582` | 5.0 × 8.0 px | Fill Solid | `#3E4C87` | Party "See all" chevron |
| `Forward` (Vector) | `3:2602` | 5.0 × 8.0 px | Fill Solid | `#3E4C87` | Frequently bought "See all" chevron |

---

## 7. Asset Mapping

Following the project architecture, assets will be placed strictly in `lib/Shop/import_files/`:

### 1. Images (`lib/Shop/import_files/images/`)
- `blinkit_festive_master_artwork.png` (Source master hash: `9712dc87d77d3d2ca14107fa2ee5cf1617a9fd12`)
- Or exported individual high-resolution cropped PNG slices:
  - `diwali_sale_hero.png` (`3:2454`)
  - `gifting_corner_banner.png` (`3:2456`)
  - `zomato_voucher_ribbon.png` (`3:2458`)
  - `party_deals_banner.png` (`3:2460`)
  - `payment_offers_ribbon.png` (`3:2583`)
  - `festive_essentials_banner.png` (`3:2618`)
  - `product_fake_blood.png` (`3:2485`)
  - `product_fake_currency.png` (`3:2507`)
  - `product_skeleton_costume.png` (`3:2531`)
  - `product_pumpkin_led.png` (`3:2556`)
  - `brand_lifelong.png` (`3:2607`)
  - `brand_google_play.png` (`3:2610`)
  - `brand_portronics.png` (`3:2613`)
  - `brand_promotion.png` (`3:2616`)
  - `grocery_veg_fruits.png` (`3:2626`)
  - `grocery_atta_rice.png` (`3:2631`)
  - `grocery_oil_masala.png` (`3:2636`)
  - `grocery_dairy_bread.png` (`3:2641`)
  - `grocery_bakery_biscuits.png` (`3:2647`)
  - `grocery_breakfast_cereals.png` (`3:2652`)
  - `grocery_sauces_spreads.png` (`3:2657`)
  - `grocery_appliances.png` (`3:2662`)

### 2. Icons (`lib/Shop/import_files/icons/`)
- SVG files or custom painter / IconData definitions:
  - `icon_map_pin.svg` (`3:2667`)
  - `icon_headphones.svg` (`3:2670`, `3:2688`)
  - `icon_signal.svg` (`3:2673`)
  - `icon_profile_person.svg` (`3:2427`)
  - `icon_search.svg` (`3:2676`)
  - `icon_mic.svg` (`3:2679`)
  - `icon_shopping_bag.svg` (`3:2682`)
  - `icon_spade.svg` (`3:2685`)
  - `icon_beauty.svg` (`3:2445`)
  - `icon_gift.svg` (`3:2691`)
  - `icon_diwali_lamp.svg` (`3:2694`)
  - `icon_chevron_forward.svg` (`3:2582`, `3:2602`)

### 3. Fonts (`lib/Shop/import_files/fonts/`)
- `Inter` font family (weights: 400, 500, 600, 700, 800)

---

## 8. Scrolling and Layout Behavior

1. **Overall Screen Container:**
   - Single vertical scroll viewport (`CustomScrollView` or `SingleChildScrollView`).
   - Sticky Header: `Delivery and navigation` (`3:2383`) can function as a `SliverPersistentHeader` or pinned header if sticky behavior is desired.
2. **Horizontal Scrolling Elements:**
   - **Shopping Categories (`3:2433`):** Currently 390px wide on 400px screen; can be a fixed spaced row or horizontal scroll on smaller viewports.
   - **Party Product Carousel (`3:2482`):** Horizontal `ListView.builder` / `SingleChildScrollView` with 4 product cards (width 112px each, gap 12px, total content width = 112*4 + 12*3 + padding = 492px > 400px viewport, requiring horizontal scroll).
   - **Featured Brand Carousel (`3:2605`):** Horizontal `ListView` with 4 brand cards (width 116px each, gap 8px, total content width = 116*4 + 8*3 = 488px > 400px viewport, requiring horizontal scroll).
3. **Vertical Grids & Static Rows:**
   - **Frequently Bought Categories (`3:2588`):** 2 cards side-by-side (182px each, gap 12px, total 376px fitting within 400px frame).
   - **Grocery & Kitchen Category Grid (`3:2622`):** 2 rows × 4 columns grid (88px each item, gap 8px, total row width = 88*4 + 8*3 = 376px fitting within 400px frame).
4. **Special Clipping & Positioning:**
   - Collection tabs in Section 3 have `radii: [23, 23, 0, 0]` with bottom align to sit snugly on top of the carousel container.
   - Search field (`3:2428`) and category bar (`3:2433`) use absolute positioning within the header frame.
   - Bulbs along the festive strand follow explicit offsets calculated from a parabolic curve.

---

## 9. Proposed Dart File Mapping

| Figma Section | Node ID | Proposed Dart File | Reusable Widgets |
|---|---|---|---|
| **Delivery and navigation** | `3:2383` | `lib/Shop/import_files/sections/delivery_and_navigation_section.dart` | `StatusBarWidget`, `DeliveryAddressWidget`, `SearchBarWidget`, `CategoryTabsWidget`, `FestiveLightsPainter` |
| **Festive offers** | `3:2453` | `lib/Shop/import_files/sections/festive_offers_section.dart` | `PromoBannerCard`, `VoucherRibbonWidget` |
| **Weekend party shopping** | `3:2462` | `lib/Shop/import_files/sections/weekend_party_shopping_section.dart` | `CollectionTabWidget`, `PartyProductCard`, `SeeAllButtonWidget` |
| **Recommended and featured collections** | `3:2585` | `lib/Shop/import_files/sections/recommended_and_featured_section.dart` | `FrequentCategoryCard`, `FeaturedBrandCard`, `EssentialsBannerWidget` |
| **Grocery and kitchen** | `3:2620` | `lib/Shop/import_files/sections/grocery_and_kitchen_section.dart` | `GroceryCategoryTile` |

### Proposed Reusable Widgets (`lib/Shop/import_files/widgets/`):
- `product_card.dart`: Reusable product card supporting image, pack size, ADD button, price badge, savings tag, title, attribute pills, delivery/stock indicators, and rating/recent sales indicators.
- `see_all_button.dart`: Pill button containing leading thumbnail cluster, label ("See all products"), and trailing chevron.
- `festive_light_strand.dart`: Custom painter rendering the wire curve and glowing bulb coordinates.
- `section_header.dart`: Standardized 15px Bold `#36363D` heading widget with padding.

---

## 10. Missing Information and Uncertainties

1. **Inline Token Definition:**  
   The Figma document contains 0 defined variables, 0 color styles, 0 text styles, and 0 component definitions. All visual styles are embedded inline. Phase 3 will formalize these into design constants.
2. **Master Artwork vs Individual Assets:**  
   Because all 28 image layers reference a single 400×2400 raster image (`9712dc87d77d3d2ca14107fa2ee5cf1617a9fd12`), Phase 3 can either export the master image and render cropped viewports or export pre-cropped high-resolution PNGs for each container frame.
3. **Underline Width of Category Tab:**  
   The active "All" category tab has a 37px wide indicator bar (`3:2437`), while the tab frame itself is 46px.
4. **Services Screen Figma Reference:**  
   Services UI Figma reference has not yet been designated; this report is strictly confined to `Shop` (`Blinkit festive home`).

---

## 11. Screenshot Capture Status

All visual reference screenshots have been captured and verified via `FigmaBridge_screenshot`:

| Scope | Target Node ID | Dimensions | Local Temp Screenshot Path | Status |
|---|---|---|---|---|
| **Full Screen** | `3:2382` | 400 × 2400 px | `C:\Users\Admin\AppData\Local\Temp\figma-bridge\Blinkit_festive_home-3_2382-1793638865022.png` | **SUCCESS** (827 KB) |
| **Section 1: Delivery and navigation** | `3:2383` | 400 × 224 px | `C:\Users\Admin\AppData\Local\Temp\figma-bridge\Delivery_and_navigation-3_2383-1793638871023.png` | **SUCCESS** (58.5 KB) |
| **Section 2: Festive offers** | `3:2453` | 400 × 685 px | `C:\Users\Admin\AppData\Local\Temp\figma-bridge\Festive_offers-3_2453-1793638875266.png` | **SUCCESS** (359 KB) |
| **Section 3: Weekend party shopping** | `3:2462` | 400 × 563 px | `C:\Users\Admin\AppData\Local\Temp\figma-bridge\Weekend_party_shopping-3_2462-1793638879631.png` | **SUCCESS** (108 KB) |
| **Section 4: Recommended and featured** | `3:2585` | 400 × 672 px | `C:\Users\Admin\AppData\Local\Temp\figma-bridge\Recommended_and_featured_collections-3_2585-1793638884017.png` | **SUCCESS** (209 KB) |
| **Section 5: Grocery and kitchen** | `3:2620` | 400 × 256 px | `C:\Users\Admin\AppData\Local\Temp\figma-bridge\Grocery_and_kitchen-3_2620-1793638889126.png` | **SUCCESS** (91.1 KB) |

---

## 12. Issues and Discrepancies

1. **Figma Audit Findings:**
   - **Contrast Warning:** WCAG AA contrast ratio is low on Tab starting price texts (`3:2471`, `3:2477` at 2.37:1 `#FFFFFF` on `#C8A364`) and Star rating glyphs (`3:2522` at 1.61:1 `#F8C537` on `#FFFFFF`).
   - **Tiny Text Warnings:** 26 instances of text smaller than 10px (8px and 9px used for network, starting prices, original prices, delivery/stock, review counts, and attribute badges).
   - **Off-Grid Spacing:** Several paddings are intentionally off the standard 4px grid (e.g. status bar padding 26px, header padding 13px, search margin 11px, grocery padding 14px). These exact values must be preserved to match Figma 1:1.
2. **Asset Count Discrepancy Resolved:**
   - Previously reported counts varied due to counting sliced image viewports vs actual image assets.
   - There are **28 visual image layers** in Figma, but they all reference **1 single raster sprite/artwork asset** (`9712dc87d77d3d2ca14107fa2ee5cf1617a9fd12`).
   - There are **15 vector/icon layers**.

---

## Final Verification Checklist

- [x] No Flutter UI code was written.
- [x] No project files (`main.dart`, `pubspec.yaml`, `.kilo`, etc.) were modified.
- [x] No assets were exported to disk yet.
- [x] Full frame and all 5 individual section screenshots were captured and verified.
- [x] Report is complete, comprehensive, and saved to `PHASE_2_FIGMA_ANALYSIS.md`.
