# ReelGuard Design Tokens

Derived from `stitch_reelguard_android_app_ui/nocturne_focus/DESIGN.md`, screen mocks (`screen.png`), and HTML source (`code.html`).

## 1. Color System

### Primary Functional Palette (Dark Theme Default)
- **Background Void:** `#0A0E14` (OLED-friendly canvas base)
- **Surface:** `#111722` (Top/bottom bar containers, underlying sheets)
- **Surface Container / Card:** `#161E2B` (Standard module card background)
- **Surface Container High / Card Elevated:** `#1C2635` (Raised interactive cards, active pills, modal sheets)
- **Outline / Stroke:** `#263042` (Continuous 1dp structural hairline border)
- **Outline Variant:** `#3B4A42` (Ghost button strokes, secondary dividers)
- **Text Primary:** `#F1F5F9` (High legibility titles, numerical counters, primary labels)
- **Text Secondary / Subtext:** `#8B97A8` (Descriptions, metadata, passive keys)
- **Text Variant:** `#BACABF` (Micro-labels, status indicators)

### Chromatic Threshold & Progress Feedback Rules
Progress thresholds apply globally across gauges, rings, pills, and cards:
- **Optimal Zone (<70% consumed):** Primary Mint (`#2EE6A6` / `#80FFC7`). On-Primary container: `#003825`.
- **Threshold Zone (70%–99% consumed):** Warning Amber (`#FFB547` / `#FFC069`). On-Tertiary container: `#452B00`.
- **Limit Reached (100%+ consumed):** Danger Red (`#FF6B6B` / `#FFB4AB`). On-Error container: `#690005`.
- **Secondary Accent:** Sky Blue (`#38BDF8` / `#7BD0FF`). Reserved for telemetry insights, time intervals, and chat pass mode.

### Theme Mappings & Variations
- **Dark (Default):** Background `#0A0E14`, Surface `#111722`, Card `#161E2B`, CardElevated `#1C2635`.
- **Light:** Background `#F4F7FA`, Primary `#0E9F6E`, Surface `#FFFFFF`, Card `#F1F5F9`, Outline `#E2E8F0`, Text `#0F172A`, Subtext `#64748B`.
- **AMOLED:** Pure Black `#000000` background void, Card `#0D131C`, Outline `#1A2332`.
- **6 Accent Colors:**
  1. Mint (`#2EE6A6`) - Default
  2. Sky (`#38BDF8`)
  3. Violet (`#A855F7`)
  4. Amber (`#FFB547`)
  5. Rose (`#F43F5E`)
  6. Lime (`#84CC16`)

---

## 2. Typography & Fonts

### Typography Families
- **Numerics & Counter Displays:** **Space Grotesk** (`monospace` fallback). Used for large counter numbers (`display-lg`), tabular gauges, and telemetry key metrics.
- **Titles, Body & Controls:** **Hanken Grotesk** (`sans-serif` fallback). Balanced neutrality for body text, button labels, and descriptions.
- **Bengali Glyphs & Localization:** English digits (`0-9`) are strictly used everywhere for numbers. For Bengali strings (`bn`), Android's native `Noto Sans Bengali` system font renders Bengali characters. Text containers must use flexible height (`wrapContentHeight`) to prevent clipping Bengali ascenders and descenders.

### Typographic Scale
- **Display Large (`display-lg`):** Space Grotesk, 56sp / 64sp line-height, Bold (700), -0.03em letter spacing.
- **Headline Large (`headline-lg`):** Space Grotesk, 32sp / 40sp line-height, SemiBold (600), -0.02em letter spacing.
- **Headline Medium (`headline-md`):** Space Grotesk, 24sp / 32sp line-height, SemiBold (600), -0.01em letter spacing.
- **Headline Small (`headline-sm`):** Space Grotesk, 20sp / 28sp line-height, Medium (500).
- **Title Medium (`title-md`):** Hanken Grotesk, 18sp / 24sp line-height, SemiBold (600).
- **Body Large (`body-lg`):** Hanken Grotesk, 16sp / 24sp line-height, Normal (400).
- **Body Medium (`body-md`):** Hanken Grotesk, 14sp / 20sp line-height, Normal (400).
- **Body Small (`body-sm`):** Hanken Grotesk, 12sp / 16sp line-height, Normal (400).
- **Label Large (`label-lg`):** Hanken Grotesk, 14sp / 20sp line-height, SemiBold (600), 0.02em letter spacing.
- **Label Medium (`label-md`):** Hanken Grotesk, 12sp / 16sp line-height, Medium (500), 0.04em letter spacing.
- **Label Small (`label-sm`):** Hanken Grotesk, 11sp / 14sp line-height, Medium (500), 0.06em letter spacing.

---

## 3. Shapes & Radii

- **Module Cards & Container Sheets:** 20dp curvature (`1.25rem` / `RoundedCornerShape(20.dp)`). Signature tactile pebble aesthetic.
- **Pills, Badges & Chips:** Fully rounded capsule (`9999px` / `CircleShape`).
- **Inner Controls & Buttons:** 12dp corner radius (`0.75rem` / `RoundedCornerShape(12.dp)`).
- **Primary Hero Action Buttons:** Pill-shaped (`9999.dp`), minimum height 52dp to 54dp.

---

## 4. Spacing & Grid System

- **Screen Outer Margins:** 20dp (`1.25rem`) horizontal margin on 412dp viewport.
- **Card Gutters & Internal Padding:** 16dp (`1rem`) padding inside cards; 12dp to 16dp spacing between stacked cards.
- **Vertical Stack Gaps:** `space-lg` (20dp) and `space-xl` (28dp) distances between major visual sections.
- **Touch Target Minimum:** Strict minimum bounding target of 48×48dp for all interactive icons and buttons.

---

## 5. Elevation, Depth & Atmospheric Glow

- **Tonal Hierarchy:** Visual depth is created purely through surface color layering (`#0A0E14` base < `#111722` surface < `#161E2B` card < `#1C2635` elevated card).
- **Hairline Definition:** All cards are bounded by a continuous `1dp solid #263042` border. No heavy drop shadows.
- **Atmospheric Glow Effects:** For trigger alerts, gauge centers, or active states, a 12dp to 16dp radial atmospheric blur circle is rendered behind the element using the active state color (`#2EE6A6`, `#FFB547`, or `#FF6B6B`) at 12% to 15% opacity.

---

## 6. Animation Hints

- **Count Increment:** Spring animation (`spring(stiffness = Spring.StiffnessLow)`) on the floating pill counter number and progress ring sweep.
- **Glow Pulse:** Ambient infinite pulse animation (`tween(1400ms, easing = FastOutSlowInEasing)`, `repeatMode = Reverse`) on the block screen cooling ring and status dots.
- **State Switch Transitions:** Smooth color crossfade (`animateColorAsState` with 300ms tween) when switching progress states or theme accents.
