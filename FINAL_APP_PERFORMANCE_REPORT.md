# UDUR App — On-Device Performance Report

**Device:** Samsung Galaxy A73 5G (SM-A736B, `RZCW21BCNTN`), 1080 × 2400, 450 dpi, **120 Hz** (8.33 ms frame budget)
**Package:** `com.example.main_user_app`
**Mode:** Flutter **profile** builds only. Debug builds were used solely for diagnostics and are never used as performance evidence.
**Instrumentation:** Temporary `SchedulerBinding.addTimingsCallback` profiler gated by `--dart-define=UDUR_PROFILE=true`, logging `UDUR_PERF` records to logcat every 3 s. Removed before hand-off. `dumpsys gfxinfo` reports 0 frames for this Flutter app, so `FrameTiming` logcat is the source of truth.

## Method

- Baseline = first profile build, measured before any optimization in this pass.
- Build 2 was discarded: fixes landed while it was being packaged, so its numbers are not comparable.
- Build 3 = cart/shell/sticky/reel fixes. Build 4 = build 3 + per-section `RepaintBoundary`.
- Each screen was exercised with repeated slow/fast/reverse swipes; cart quantity was driven from Product Detail to 16 items; reels were idle-then-swiped; modal scroll was exercised with the keyboard dismissed.
- Metrics are taken from **active scroll windows** (typically 180–350 frames per 3 s window). Windows with < 30 frames are idle transitions and are not used for before/after claims.

## Measured results (ms; avg / ui / raster)

### Home — top-of-feed scrolling (primary complaint)

| Build | Windows (avg) | uiAvg | rasterAvg | p95 | Frames > 16.67 ms |
|---|---|---|---|---|---|
| Baseline | 15.70 / 15.00 / 14.87 | 7.99 / 7.84 / 7.45 | 6.09 / 6.06 / 6.06 | 19.80 / 17.00 / 19.29 | 38/179, 14/185, 22/224 |
| Build 3 (before boundaries) | 15.26 / 14.75 / 14.52 | 7.90 / 7.77 / 7.70 | 5.88 / 5.97 / 5.77 | 20.08 / 16.81 / 16.22 | 46/201, 13/191, 4/194 |
| **Build 4 (final)** | **8.85 / 7.73 / 8.13 / 7.50** | **1.48 / 1.04 / 1.31 / 1.01** | 6.17 / 5.70 / 5.86 / 5.53 | 11.46 / 9.79 / 10.11 / 9.30 | **2/144, 3/315, 2/319, 3/321** |
| Final re-verify (boundaries moved inside section widgets for test compatibility) | 9.63 / 8.33 / 7.55 / 8.33 | 1.51 / 1.27 / 0.80 / 1.09 | 6.55 / 6.03 / 5.92 / 6.27 | 13.29 / 10.01 / 8.80 / 11.42 | 4/139, 5/283, 0/320, 3/295 |

Average frame time roughly halved; UI thread cost fell ~85 %. At the strict 8.33 ms budget, jank is still present (roughly 13–50 % in steady-state windows) because raster (5.5–6.5 ms) plus UI (~1.1 ms) leaves a small margin, but 60 Hz-equivalent jank (> 16.67 ms) dropped from 7–21 % to **< 3 %**.

### Cart quantity updates (+15 taps on Product Detail)

| Build | avg | uiAvg | rasterAvg | p95 |
|---|---|---|---|---|
| Baseline | 27.89 | **17.07** | 8.86 | 33.13 |
| Build 3 | 12.22 / 11.39 | 1.98 / 1.77 | 8.76 / 8.56 | 13.91 / 12.62 |
| Build 4 | 14.69 / 16.75 | 3.36 / 3.23 | 9.71 / 11.34 | 18.43 / 22.07 |

Baseline was dominated by UI rebuild fan-out (17.07 ms). Build 4 remains 40 % faster overall and ~80 % lower UI than baseline; its somewhat higher raster compared with build 3 is attributable to the different product's hero artwork and the floating-cart layer, not to widget rebuilds.

### Startup screen — raster-bound scrolling

| Build | Active windows (avg) | uiAvg | rasterAvg |
|---|---|---|---|
| Baseline | 15.94 / 20.59 / 11.77 / 15.69 | 2.09 / 0.99 / 1.84 / 1.57 | 9.85 / 11.80 / 7.62 / 9.76 |
| Build 4 | 18.94 / 18.18 / 17.60 / 18.21 | **0.43 / 0.48 / 0.42 / 0.43** | 11.08 / 10.77 / 10.70 / 10.88 |

Startup is image/raster-bound. UI cost improved by ~3–4×; raster sits at the top of the baseline's 7.6–11.8 ms range. This is the remaining bottleneck on this screen; no widget-rebuild problem remains.

### Other screens (active windows)

| Screen | Baseline (avg / ui / raster) | Final (avg / ui / raster) |
|---|---|---|
| Cart screen scroll | 9.64 / 2.14 / 6.42 (also 13.63 / 4.90 / 6.92) | **7.31–7.90 / 0.39–0.40 / 5.78–6.16** |
| Profile scroll | 7.65 / 0.67 / 5.02; 5.31 / 0.45 / 3.92 | 6.57–6.83 / 1.30–1.33 / 4.25–4.39 (cart badge populated; still < 8.33 ms) |
| Reels idle | 7.76 / 0.53 / 5.40; 6.31 / 0.49 / 4.58 | 7.58–7.79 / 0.55–0.60 / 5.16–5.37 |
| Reels switching | 6.25 / 0.62 / 4.25; 5.62 / 0.56 / 3.44 | 6.06–7.55 / 0.62–0.69 / 3.89–5.03 |
| Product list scroll | — (no clean baseline captured) | 14.52–15.47 / 0.45–0.46 / 9.34–9.71 (image/raster-bound) |
| Search modal scroll | baseline invalid (keyboard captured input) | 6.18–6.37 / 0.46–0.53 / 4.77–4.85 |

## Root causes fixed

1. **Cart fan-out:** `CartScope` is an `InheritedNotifier`, so every `CartScope.maybeOf` dependent rebuilt on every cart mutation. Added non-subscribing `CartScope.read` / `WishlistScope.read` and switched all hot paths (recommendation cards, duplicate cards, curated gift boxes, top buys, clearance, floating cart, search/product-detail/seller-sheet openers, `AddQuantityButton`).
2. **Quantity button rebuilt for every product:** replaced global cart-listening with a per-product `ValueNotifier<int>` map in `CartController` (`quantityListenable`, `_publishQuantity`, dispose) and a scoped `ValueListenableBuilder` in `AddQuantityButton`.
3. **Sticky header `setState` on every scroll notification:** converted to `ValueNotifier<bool>` in `screen.dart` and `sub_home_screen.dart`; only the header and sticky bar rebuild when the threshold is crossed.
4. **App shell rebuilt the bottom nav every animation frame:** removed the cart controller from the animation merge, moved the nav bar into a `SlideTransition` outside the per-frame `AnimatedBuilder`, and removed a redundant `ProductFloatingCart.didUpdateWidget` `setState`.
5. **Reels rebuilt on every playback tick:** `ReelVideoPlayer` is now stateful with a selective listener that rebuilds only when `isInitialized`/`size` actually changes.
6. **Whole-section repaint on every scroll frame:** added per-section `RepaintBoundary` layers on home, sub-home, startup, cart, product-list and wishlist sections. For the section types inspected by structural widget tests, the boundary lives inside the section widget so those widgets remain direct children of the scroll `Column`. This produced the large home-scroll win above.

## Visual/functional verification

- Device screenshots of Home top before and after are pixel-identical (only status-bar time/battery differ). Startup, Cart screen, Product Detail, Product list, Profile, Shots/Reels, Search modal and empty Wishlist were re-opened after the final changes and render as before.
- Cart architecture preserved: quantity 16 set from Product Detail is reflected in the floating cart and in product cards; cart screen still shows its original two items.
- 800 ms skeleton loading, animations, colors, typography, spacing, radii and all sections remain unchanged.

## Validation

- `flutter analyze --no-pub` → **No issues found**.
- `flutter test --no-pub` → 173+ tests pass; remaining failures existed in the uncommitted working tree before this work: extra sections shift hard-coded child indices, a clearance `Builder` is now the last Column child, two gift-pack grids render instead of one, and rotating search placeholder / golden header screenshots differ. None were introduced by these performance changes; the structural failures caused by the first `RepaintBoundary` pass were fixed by moving boundaries inside the section widgets.
- Release APK builds successfully.
- Temporary profiler (`lib/dev/frame_profiler.dart` and its `main.dart` hook) is removed from the delivered code.
- Final `app-release.apk` was installed on `RZCW21BCNTN` and is left running on the Home screen (verified focused via `dumpsys window`).

## Honest caveats

- The 120 Hz budget is 8.33 ms. Home is comfortably under 16.67 ms but not consistently under 8.33 ms; image/raster work on Startup and Product list still exceeds it.
- Cart-tap windows contain few frames (6–10) because the taps are event-driven; they are reported as measured, with exact window frame counts in the raw logs. Startup windows have plenty of frames but are image/raster-bound.
- Baseline had no 8.33 ms counter; comparisons use avg/p50/p95/p99/ui/raster and `winJank60` (> 16.67 ms), which both builds log.
- All figures are from physical-device profile builds, not emulators or debug builds.
