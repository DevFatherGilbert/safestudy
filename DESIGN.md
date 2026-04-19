# StudyMarket — Design System & UI Guidelines
**Flutter Application · Material Design 3 · v1.0**
*Local Educational Marketplace for Students, Parents, Teachers & Vendors*

---

## 1. Visual Theme & Product Identity

StudyMarket is designed as a **trust-first educational marketplace**. Its visual language draws from the credibility of academic institutions — structured, clean, and purposeful — while remaining approachable for students navigating a peer-to-peer buying and selling experience. The colour palette anchors the product in reliability through Academic Blue, with Verified Green reinforcing safe transaction signals wherever trust cues are needed.

The UI prioritises browsability over decoration. Product cards are the primary unit of information, designed to deliver price, condition, subject, and seller reputation at a glance without requiring the user to open a listing. This reduces cognitive load during marketplace browsing, which is critical for a student audience balancing limited time and tight budgets.

Layout and spacing follow Material Design 3 conventions mapped directly to Flutter `ThemeData`, ensuring the design is immediately implementable. The mobile-first grid system (16dp screen margins, 8dp baseline grid) is calibrated for one-handed use on standard 6-inch smartphone displays, reflecting the primary device context of the target user base.

Community trust signals — verified seller badges, star ratings, and transaction counts — are built into the design system as first-class components rather than afterthoughts. These elements appear consistently across listing cards, seller profiles, and checkout screens to continuously reinforce confidence throughout the user journey.

---

## 2. Color Palette

> All colours map directly to Flutter's `ColorScheme` — see the declaration below.

| Token | Name | Hex | Usage | Psychological Meaning |
|---|---|---|---|---|
| `primary` | Academic Blue | `#1A56A0` | App bar, primary buttons, active nav | Authority, trust, intellectual depth — familiar from university brand identities |
| `secondary` | Verified Green | `#059669` | Verified seller badges, success toasts, payment confirmations | Safety, approval, transaction success — reassures buyers in P2P transactions |
| `tertiary` | Campus Amber | `#F59E0B` | Featured listings, promotions, price highlights | Energy and urgency without aggression — draws attention to deals without feeling pushy |
| `background` | Off-White | `#F3F4F6` | Screen backgrounds, page scaffolds | Soft neutrality reduces eye fatigue during extended browsing sessions |
| `surface` | Pure White | `#FFFFFF` | Cards, bottom sheets, modals, containers | Cleanliness and focus — isolates product information for quick scanning |
| `onSurface` | Graphite | `#1F2937` | Headlines, body text, prices, titles | High contrast without harsh pure black — legible in outdoor campus environments |
| `onSurfaceVariant` | Slate | `#6B7280` | Descriptions, metadata, date stamps, labels | Hierarchy cue — de-emphasises secondary information to speed scanning |
| `error` | Alert Red | `#DC2626` | Form validation errors, failed payments, destructive actions | Universal danger signal — immediately communicates a problem requiring attention |
| `premium` | Prestige Purple | `#7C3AED` | Boosted listings, tutoring services, premium vendor profiles | Exclusivity and quality — differentiates paid features from standard listings |

### Flutter ColorScheme Declaration

```dart
const ColorScheme studyMarketColorScheme = ColorScheme(
  brightness:     Brightness.light,
  primary:        Color(0xFF1A56A0),  // Academic Blue
  onPrimary:      Color(0xFFFFFFFF),
  secondary:      Color(0xFF059669),  // Verified Green
  onSecondary:    Color(0xFFFFFFFF),
  tertiary:       Color(0xFFF59E0B),  // Campus Amber (accent)
  onTertiary:     Color(0xFFFFFFFF),
  error:          Color(0xFFDC2626),
  onError:        Color(0xFFFFFFFF),
  surface:        Color(0xFFFFFFFF),
  onSurface:      Color(0xFF1F2937),
  surfaceVariant: Color(0xFFF3F4F6),  // Background
  onSurfaceVariant: Color(0xFF6B7280),
);
```

---

## 3. Typography System

StudyMarket uses **Inter** as the primary typeface (with Roboto as a system fallback). Inter is designed specifically for screen readability across a wide range of pixel densities, making it well-suited for a marketplace where users scan prices, titles, and descriptions rapidly. Its open apertures and generous letter spacing maintain legibility at small sizes — critical for metadata labels and condition tags on compact product cards.

The type scale follows Material Design 3's `TypeScale` specification, mapping directly to Flutter's `TextTheme`. All weights are restricted to Regular (W400) and Medium/SemiBold (W500–W600) to maintain visual hierarchy without introducing typographic complexity on small screens.

| Style | Size | Weight | Usage |
|---|---|---|---|
| `displayLarge` | 57sp | W400 | Splash screen hero text only |
| `headlineLarge` | 32sp | W600 | Screen titles, section headers |
| `headlineMedium` | 28sp | W600 | Product/book titles on cards |
| `titleLarge` | 22sp | W500 | App bar title, dialog titles |
| `titleMedium` | 16sp | W500 | Section labels, form labels |
| `bodyLarge` | 16sp | W400 | Product descriptions, chat messages |
| `bodyMedium` | 14sp | W400 | Card metadata, condition labels |
| `labelLarge` | 14sp | W500 | Buttons (useUpperCase: false), badge text |
| `labelSmall` | 11sp | W400 | Timestamps, helper text, captions |

### Flutter TextTheme Declaration

```dart
final TextTheme studyMarketTextTheme = TextTheme(
  headlineLarge:  TextStyle(fontFamily: 'Inter', fontSize: 32, fontWeight: FontWeight.w600),
  headlineMedium: TextStyle(fontFamily: 'Inter', fontSize: 28, fontWeight: FontWeight.w600),
  titleLarge:     TextStyle(fontFamily: 'Inter', fontSize: 22, fontWeight: FontWeight.w500),
  titleMedium:    TextStyle(fontFamily: 'Inter', fontSize: 16, fontWeight: FontWeight.w500),
  bodyLarge:      TextStyle(fontFamily: 'Inter', fontSize: 16, fontWeight: FontWeight.w400),
  bodyMedium:     TextStyle(fontFamily: 'Inter', fontSize: 14, fontWeight: FontWeight.w400),
  labelLarge:     TextStyle(fontFamily: 'Inter', fontSize: 14, fontWeight: FontWeight.w500),
  labelSmall:     TextStyle(fontFamily: 'Inter', fontSize: 11, fontWeight: FontWeight.w400),
);
```

---

## 4. Component Design System

All components follow Material Design 3 specifications and are implemented using Flutter's built-in widget library with custom `ThemeData` overrides. No third-party component libraries are required for core UI.

| Component | Spec | Color Token | Flutter Implementation |
|---|---|---|---|
| Product Card | radius: 12dp, elevation: 2, padding: 16dp | `surface` / `#FFFFFF` | `Card(elevation: 2, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)))` |
| Primary Button | height: 48dp, radius: 10dp, full-width | `primary` / `#1A56A0` | `FilledButton` with `ButtonStyle(shape: RoundedRectangleBorder(radius: 10))` |
| Secondary Button | height: 48dp, radius: 10dp, outlined | `primary` / `#1A56A0` | `OutlinedButton` with `side: BorderSide(color: primary)` |
| Text Field | radius: 8dp, border: 1dp outline | outline / `#9CA3AF` | `TextField(InputDecoration(border: OutlineInputBorder(borderRadius: 8)))` |
| Verified Badge | 16×16dp icon + label, radius: 4dp | `secondary` / `#059669` | `Chip(label, avatar: Icon(Icons.verified), backgroundColor: secondary50)` |
| Condition Tag | radius: 16dp pill, padding: 4×12dp | accent or gray | `Chip(shape: StadiumBorder(), visualDensity: VisualDensity.compact)` |
| App Bar | height: 64dp, elevation: 0 (flat) | `primary` / `#1A56A0` | `AppBar(backgroundColor: primary, elevation: 0, centerTitle: true)` |
| Bottom Nav | height: 80dp, 4–5 items | `surface` + `primary` | `NavigationBar(indicatorColor: primary20, labelBehavior: alwaysShow)` |
| Search Bar | radius: 28dp, height: 56dp | `surface` / outline | `SearchBar(hintText: ..., trailing: [filterIcon], elevation: 1)` |

### 4.1 Corner Radius System

| Radius | Usage |
|---|---|
| `4dp` | Small interactive elements: chips, tags, inline badges |
| `8dp` | Text fields, secondary containers, compact cards |
| `10dp` | Primary and secondary buttons |
| `12dp` | Product cards, list tiles with imagery |
| `16dp` | Bottom sheets, dialogs, large surface containers |
| `28dp` | Search bars, floating action buttons (pill form) |
| `StadiumBorder` | Condition pills, verified seller chips (full radius) |

### 4.2 Elevation & Shadow System (Material Design 3 Tonal Elevation)

| Level | Usage |
|---|---|
| Level 0 | App bar (flat; colour defines the layer, not shadow) |
| Level 1 | Search bar, text fields on background |
| Level 2 | Product cards (slight surface tint, 1dp shadow) |
| Level 3 | FAB, active bottom nav indicator |
| Level 4 | Dialogs, expanded bottom sheets |
| Level 5 | Modals, critical confirmation overlays |

### 4.3 Product Card Anatomy

```
┌─────────────────────────────────┐
│  [Thumbnail image — 160dp tall] │  ← Hero animation source (tag: 'listing-{id}')
│                      [Condition]│  ← Top-right overlay chip: New/Good/Fair/Poor
├─────────────────────────────────┤
│  Title (headlineMedium)         │  ← 16dp horizontal padding
│  Subject tag · Edition          │  ← bodyMedium, slate colour
│  Seller name  ✓ Verified        │  ← labelLarge + verified chip
├─────────────────────────────────┤
│  $12.00          ★ 4.8 (23)  🔖 │  ← titleLarge price · labelSmall rating · bookmark
└─────────────────────────────────┘
```

---

## 5. Layout & Spacing Rules

> **Rule:** All spacing values are multiples of **8dp**. This ensures visual rhythm and prevents arbitrary pixel choices that accumulate into inconsistent layouts.

| Token | Value | Usage | Flutter Constant |
|---|---|---|---|
| `spacingXs` | 4dp | Icon-to-text gap, badge padding | `const double spacingXs = 4;` |
| `spacingSm` | 8dp | Internal card elements, inline items | `const double spacingSm = 8;` |
| `spacingMd` | 16dp | Screen horizontal margin, card padding | `const double spacingMd = 16;` |
| `spacingLg` | 24dp | Between card rows, section padding | `const double spacingLg = 24;` |
| `spacingXl` | 32dp | Above section headings, hero areas | `const double spacingXl = 32;` |
| `spacing2xl` | 48dp | Between major page sections | `const double spacing2xl = 48;` |

### 5.1 Screen Layout Specifications

- **Horizontal screen margin:** 16dp on standard screens; 24dp on product detail and checkout screens
- **Browse grid:** 2 columns — card width = `(screenWidth - 48dp) / 2`
- **List view:** 1 column — category pages, order history, search results
- **Card grid gap:** 16dp horizontal, 16dp vertical
- **Bottom navigation safe area:** 80dp height + system inset
- **App bar height:** 64dp standard; 128dp with search bar expanded

### 5.2 Section Spacing Conventions

- Between screen title and first content section: **24dp**
- Between content sections on a single screen: **32dp**
- Between a section heading and its first card: **16dp**
- Between filter chips in a horizontal scroll row: **8dp**
- Between rows in a form: **16dp**
- Internal card padding: **16dp all sides**

Spacing consistency directly improves marketplace usability by creating a predictable visual rhythm. When a user scans a grid of 20+ listings, consistent card sizing and gutters reduce the visual noise that would otherwise slow product comparison.

---

## 6. UI Behavior Guidelines

### 6.1 Product Card Interactions

- **Tap** → navigate to `ProductDetailScreen` with a `Hero` animation on the card thumbnail (`tag: 'listing-{id}'`)
- **Long press** → reveal contextual action sheet: Save, Share, Report Listing
- **Bookmark icon tap** → filled-icon state transition with a brief scale animation (120ms ease-out)
- **Swipe left (list view)** → reveal a "Save for Later" action

### 6.2 Form Validation Behaviour

- Validation fires **on field blur** (`onEditingComplete`), not on keystroke — avoids premature error states
- **Error state:** field border transitions `outline (#9CA3AF)` → `error red (#DC2626)`; helper text replaces hint in `labelSmall`
- **Success state:** on valid blur, border transitions to `secondary green (#059669)` with a checkmark trailing icon
- Price fields enforce a numeric keyboard and 2-decimal formatter; invalid formats are corrected silently on blur
- Image upload fields show a `CircularProgressIndicator` overlay during upload; error replaces it with a retry icon

### 6.3 Navigation Architecture

- **Bottom NavigationBar** with 5 tabs: Home, Search, Sell, Messages, Profile
- Tab state preserved via `AutomaticKeepAliveClientMixin` — returning to a tab does not reset scroll position
- **Push navigation:** right-to-left `MaterialPageRoute` for detail screens (product, seller profile, checkout)
- **Modal bottom sheets:** filters, condition selector, message composer
- **Full-screen dialogs:** camera/image picker, multi-step listing form
- **Deep links:** `studymarket://listing/{id}` and `studymarket://seller/{id}`

### 6.4 Trust Signal Display Rules

- **Verified Seller badge** (green chip, shield icon) appears on: product cards, seller profile headers, checkout confirmation
- **Rating display:** 5-star row + numeric average (1 decimal) + review count — shown only when ≥ 3 reviews exist
- **Transaction count:** `"X sales"` label below seller name; hidden if < 5 to avoid penalising new sellers
- **New Seller badge** (blue outlined chip): replaces transaction count for sellers with < 5 completed sales
- **ID Verified status** (optional/premium): blue shield icon + "ID Verified" label — shown only when explicitly verified
- **Listing age:** relative time (`"3 days ago"`) in `labelSmall`; listings > 30 days show `"Posted: [date]"`

---

## 7. Design Rationale

StudyMarket's design is purpose-built for the behavioural patterns of its core users: students and parents conducting relatively low-frequency, moderate-stakes transactions in an academic context. Unlike general-purpose marketplaces such as eBay or Facebook Marketplace, the platform targets a campus community where social proximity is a natural trust mechanism — and the design amplifies that trust through verified credentials, ratings, and consistent transparency signals rather than relying on anonymous reputation systems.

Trust is communicated through visual consistency rather than marketing language. Academic Blue is a globally recognised institutional colour that signals authority and reliability without aggression. Verified Green reinforces transactional safety at every stage of the purchase funnel — from browsing a card to confirming a checkout — using the same universally understood colour signal as bank confirmation screens. These choices are deliberate: in a P2P marketplace, confidence must be earned on every screen, not assumed from a brand name.

The minimalist card-first layout reduces clutter by surfacing only the information needed for a purchasing decision: title, price, condition, and seller trust score. Secondary metadata such as subject, edition, and description is progressively disclosed on the detail screen. This hierarchy reduces decision fatigue, which is particularly important for students who may be comparing 10–20 listings simultaneously during peak semester periods.

The design explicitly supports both buyer and seller workflows through role-aware UI states. Sellers see a simplified, step-by-step listing form with inline guidance on pricing for similar items. Buyers see trust signals and comparison-friendly card layouts. The bottom navigation structure places the "Sell" action at the third position — prominent but not dominant — reflecting that most users will be primarily buyers with occasional seller activity.

The choice of Flutter as the implementation target directly influenced several design decisions. Material Design 3's component set maps cleanly to Flutter's widget library, meaning the full design system can be implemented without custom renderers or third-party packages for core UI components. The `ThemeData` architecture allows the colour scheme, typography, and component styles to be defined in a single location and applied globally, ensuring consistency as the codebase grows. The 8dp spacing grid guarantees that layouts render correctly across the wide range of Android and iOS screen densities present in the target market without requiring device-specific layout overrides.

---

*StudyMarket DESIGN.md · v1.0 · Flutter / Material Design 3*
