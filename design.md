# AddisEV Design System

This document captures the Material 3 design system configured in `lib/app/theme/`:
- [`app_theme.dart`](lib/app/theme/app_theme.dart) — Color schemes, typography, and component themes
- [`app_theme_constants.dart`](lib/app/theme/app_theme_constants.dart) — Design tokens (spacing, radius, borders, elevation, motion, measurements, breakpoints, type scale)
- [`theme_extensions.dart`](lib/app/theme/theme_extensions.dart) — `BuildContext` and `Widget` convenience extensions

All dimensional tokens scale responsively via `flutter_screenutil` (`.w`, `.h`, `.sp`).

---

## 1. Color System

`AppTheme` enables **Material 3** (`useMaterial3: true`) and provides 6 theme variants:
- `AppTheme.lightTheme` / `AppTheme.darkTheme`
- `AppTheme.lightMediumContrast` / `AppTheme.lightHighContrast`
- `AppTheme.darkMediumContrast` / `AppTheme.darkHighContrast`

### Core Palette (Light vs. Dark)

| Role | Light | Dark |
| --- | --- | --- |
| `primary` / `surfaceTint` | `#047857` | `#047857` |
| `onPrimary` | `#FFFFFF` | `#FFFFFF` |
| `primaryContainer` | `#D1FAE5` | `#065F46` |
| `onPrimaryContainer` | `#064E3B` | `#A7F3D0` |
| `secondary` | `#0F766E` | `#2DD4BF` |
| `onSecondary` | `#FFFFFF` | `#042F2E` |
| `secondaryContainer` | `#CCFBF1` | `#115E59` |
| `onSecondaryContainer` | `#115E59` | `#99F6E4` |
| `tertiary` | `#0284C7` | `#38BDF8` |
| `onTertiary` | `#FFFFFF` | `#082F49` |
| `tertiaryContainer` | `#E0F2FE` | `#075985` |
| `onTertiaryContainer` | `#0369A1` | `#BAE6FD` |
| `error` | `#DC2626` | `#F87171` |
| `onError` | `#FFFFFF` | `#450A0A` |
| `errorContainer` | `#FEE2E2` | `#991B1B` |
| `onErrorContainer` | `#991B1B` | `#FEE2E2` |

### Surfaces & Neutrals (Light vs. Dark)

| Role | Light | Dark |
| --- | --- | --- |
| `surface` (also `scaffoldBackgroundColor`, `canvasColor`) | `#F8FAFC` | `#0B0F17` |
| `onSurface` | `#0F172A` | `#F8FAFC` |
| `onSurfaceVariant` | `#475569` | `#94A3B8` |
| `outline` | `#94A3B8` | `#64748B` |
| `outlineVariant` | `#E2E8F0` | `#334155` |
| `surfaceDim` | `#E2E8F0` | `#0B0F17` |
| `surfaceBright` | `#FFFFFF` | `#242F40` |
| `surfaceContainerLowest` | `#FFFFFF` | `#06090E` |
| `surfaceContainerLow` | `#F1F5F9` | `#111827` |
| `surfaceContainer` | `#E8EEF5` | `#162031` |
| `surfaceContainerHigh` | `#DFE6F0` | `#1E293B` |
| `surfaceContainerHighest` | `#D5DFEC` | `#293548` |
| `inverseSurface` / `onInverseSurface` | `#1E293B` / `#F8FAFC` | `#F8FAFC` / `#0F172A` |
| `inversePrimary` | `#34D399` | `#047857` |

### Contrast Variant Overrides

| Variant | `primary` | `surface` | `outline` |
| --- | --- | --- | --- |
| `lightMediumContrast` | `#065625` | `#F1F5F9` | — |
| `lightHighContrast` | `#02441E` | `#FFFFFF` | `#000000` |
| `darkMediumContrast` | `#4ADE80` | `#0F172A` | — |
| `darkHighContrast` | `#86EFAC` | `#020617` | `#FFFFFF` |

### Semantic Brand Colors (`CustomColors` on `ColorScheme`)

| Getter | Hex | Usage |
| --- | --- | --- |
| `colorScheme.success` | `#2E7D32` | Positive actions and states |
| `colorScheme.warning` | `#F57C00` | Caution states |
| `colorScheme.info` | `#1976D2` | Informational states |

---

## 2. Typography

- **Font Family**: `Plus Jakarta Sans` (via `google_fonts`, with `Noto Sans Ethiopic` as `fontFamilyFallback` for Amharic)
- **Scale** (defined in `AppThemeConstants` and applied in `AppTheme._textTheme`):

| Style | Size | Weight | Letter Spacing | Line Height |
| --- | --- | --- | --- | --- |
| `displayLarge` | `54.sp` | `w400` | `-0.25` | `1.12` |
| `displayMedium` | `42.sp` | `w400` | `0` | `1.16` |
| `displaySmall` | `33.sp` | `w400` | `0` | `1.22` |
| `headlineLarge` | `29.sp` | `w400` | `0` | `1.25` |
| `headlineMedium` | `25.sp` | `w400` | `0` | `1.29` |
| `headlineSmall` | `21.sp` | `w400` | `0` | `1.33` |
| `titleLarge` | `19.sp` | `w400` | `0` | `1.27` |
| `titleMedium` | `13.sp` | `w500` | `0.15` | `1.50` |
| `titleSmall` | `12.sp` | `w500` | `0.1` | `1.43` |
| `labelLarge` | `13.sp` | `w500` | `0.1` | `1.43` |
| `labelMedium` | `12.sp` | `w500` | `0.5` | `1.33` |
| `labelSmall` | `12.sp` | `w500` | `0.5` | `1.45` |
| `bodyLarge` | `15.sp` | `w400` | `0.15` | `1.50` |
| `bodyMedium` | `13.sp` | `w400` | `0.25` | `1.43` |
| `bodySmall` | `12.sp` | `w400` | `0.4` | `1.33` |

---

## 3. Spacing, Radius, Borders & Elevation

### Spacing (`AppThemeConstants`)

| Token | Value | Typical Use |
| --- | --- | --- |
| `spacingXS` | `4.w` | Tight layouts, icon-text spacing |
| `spacingSM` | `8.w` | Compact elements, form fields |
| `spacingMD` | `16.w` | Cards, buttons, general content |
| `spacingLG` | `24.w` | Sections, major components |
| `spacingXL` | `32.w` | Screen sections, headers |
| `spacingXXL` | `48.w` | Major layout breaks |

### Border Radius (`AppThemeConstants`)

| Token | Value | Typical Use |
| --- | --- | --- |
| `radiusXS` | `4.w` | Checkboxes, subtle rounding |
| `radiusSM` | `8.w` | Chips, compact controls |
| `radiusMD` | `12.w` | Buttons, inputs, cards |
| `radiusLG` | `16.w` | Prominent cards, dialogs |
| `radiusXL` | `24.w` | Bottom sheets, hero containers |
| `radiusFull` | `9999.w` | Circular buttons, pills, avatars |

### Border Width & Elevation

- **Borders**: `borderWidthThin` (`1.0.w`), `borderWidthMedium` (`2.0.w`), `borderWidthThick` (`4.0.w`)
- **Elevation**: `elevationLevel0` (`0`), `elevationLevel1` (`1`), `elevationLevel2` (`3`), `elevationLevel3` (`6`), `elevationLevel4` (`8`), `elevationLevel5` (`12`)

---

## 4. Motion, Measurements & Breakpoints

### Animation Durations & Curves

- **Durations**: `durationFast` (`150ms`), `durationNormal` (`300ms`), `durationSlow` (`500ms`)
- **Curves**: `curveDefault` (`Curves.easeInOut`), `curveEmphasized` (`Curves.easeInOutCubicEmphasized`), `curveBounce` (`Curves.bounceOut`), `curveLinear` (`Curves.linear`)

### Standard Component Measurements

| Token | Value |
| --- | --- |
| `buttonHeightSmall` / `buttonHeight` / `buttonHeightLarge` | `40.h` / `48.h` / `56.h` |
| `textFieldHeight` / `appBarHeight` | `56.h` |
| `tabBarHeight` | `48.h` |
| `bottomNavHeight` | `80.h` |
| `fabSize` / `fabSizeLarge` | `56.w` / `64.w` |
| `avatarSize` / `avatarSizeLarge` | `40.w` / `64.w` |

### Responsive Breakpoints

- **Mobile**: `< 600.w` (`breakpointMobile = 600.w`) — padding `spacingMD`, text multiplier `1.0`
- **Tablet**: `600.w .. < 1200.w` (`breakpointTablet = 900.w`) — padding `spacingXL`, text multiplier `1.05`
- **Desktop**: `>= 1200.w` (`breakpointDesktop = 1200.w`) — padding `spacingXXL`, text multiplier `1.1`

---

## 5. Component Theme Defaults

- **Buttons (`ElevatedButton`, `TextButton`, `OutlinedButton`)**: `radiusMD` corners, padding `spacingLG` horizontal × `spacingMD` vertical; `ElevatedButton` uses `elevationLevel2`.
- **Inputs (`InputDecorationTheme`)**: `filled: true` (`Colors.white` in light, `colorScheme.surfaceContainer` in dark), `radiusMD` corners, `0.5` width border (`#E5E7EB` light / `outlineVariant` dark), `colorScheme.primary` at `borderWidthMedium` when focused, content padding `spacingMD` × `spacingSM`.
- **AppBar**: `elevationLevel0`, `scrolledUnderElevation: 0`, `centerTitle: false`, `titleSpacing: spacingMD`, `#FFFFFF` background in light mode.
- **Cards**: `elevationLevel1`, `margin: spacingSM`, `radiusLG` corners.
- **Chips**: `radiusFull` pill shape, padding `spacingMD` × `spacingSM`.
- **BottomNavigationBar**: `BottomNavigationBarType.fixed`, `elevationLevel4`, `selectedItemColor: colorScheme.primary`, `backgroundColor` (`Colors.white` light / `surfaceContainer` dark).
- **Switches & Checkboxes**: Selected switch thumb uses `colorScheme.primary`; checkbox uses `radiusXS` corners.
- **Dividers & Tabs**: Divider `thickness: borderWidthThin`, `space: spacingMD`; TabBar `labelPadding: spacingMD × spacingSM`.

---

## 6. Developer Extensions (`theme_extensions.dart`)

Prefer `BuildContext` and `Widget` extensions over verbose `Theme.of(context)` / `SizedBox` boilerplate:

- **Theme & Locale**: `context.theme`, `context.colorScheme`, `context.textTheme`, `context.isDarkMode`, `context.mediaQuery`, `context.l10n`
- **Gaps**: `context.gapXS`, `context.gapSM`, `context.gapMD`, `context.gapLG`, `context.gapXL`, `context.gapXXL`
- **Padding**: `context.paddingXS`..`context.paddingXXL`, `context.paddingHorizontal(...)`, `context.paddingVertical(...)`, `context.paddingResponsive`
- **Radius**: `context.radiusXS`..`context.radiusXL`, `context.radiusFull`, `context.radius(value)`
- **Responsive**: `context.isMobile`, `context.isTablet`, `context.isDesktop`, `context.screenWidth`, `context.screenHeight`, `context.textSizeMultiplier`
- **Widget Helpers**: `.paddingAll(...)`, `.paddingSymmetric(...)`, `.centered()`, `.expanded()`, `.flexible()`, `.opacity(...)`, `.onTap(...)`, `.safeArea(...)`

---

## 7. Anti-Generic Card & Layout Diversity Rules (IMPORTANT)

> **STOP DEFAULTING TO REPETITIVE CARDS.** use `Card` or bordered `Container`. Use the 4 distinct surface patterns below based on the data's priority, always resolving colors and radii from `context.colorScheme` and `AppThemeConstants` (supporting all 6 light/dark theme variants):

### Pattern A: Hero / Primary Metric (Elevated Tinted Surface)
- **When to use:** Only **once** at the top of a screen (e.g., Active Charging Session, Wallet Balance Summary, Energy Overview).
- **Styling:** `colorScheme.surfaceContainerLow` with a subtle top-to-bottom linear gradient (`colorScheme.primary` at `10%` opacity tint), `AppThemeConstants.radiusLG` (`16.w`) border radius, and `20.w` padding (or `AppThemeConstants.spacingMD`–`spacingLG`).
- **Layout:** Asymmetric—big tabular figure (`fontFeatures: [FontFeature.tabularFigures()]`) on the left, sparkline/mini chart or quick-action pill on the right.

### Pattern B: Interactive Grid Tiles (Compact Icon-Top Bento)
- **When to use:** Quick actions, portal navigation, or 2-column stats (e.g., Nearby Stations, Scan QR, Wallet, History, Support, Settings).
- **Styling:** Borderless `colorScheme.surfaceContainerHigh`, `AppThemeConstants.radiusMD` (`12.w`) border radius, `12.w` padding.
- **Layout:** Vertical stack—small icon container (`32x32`) top-left, crisp 1–2 word label bottom-left. Never use `ListTile` here.

### Pattern C: Lists & Feeds (Borderless Rows + Hairline Dividers)
- **When to use:** Charging history, transactions, activity logs, notifications, settings, or any list with 3+ items.
- **Styling:** **NO CARDS.** Render directly on the main `Scaffold` `colorScheme.surface` background.
- **Layout:** Use `ListView.separated` with a `1.0` (`AppThemeConstants.borderWidthThin`) `Divider(color: colorScheme.outlineVariant, indent: 52)` between rows. Keep vertical padding tight (`12.h`).

### Pattern D: Inline Strips / Banners (Pill or Left-Accent Bar)
- **When to use:** Alerts, pending actions, low-credit notices, charger status warnings, or secondary status updates.
- **Styling:** `colorScheme.surfaceContainerLow` with a `3.0` solid semantic left border (`Border(left: BorderSide(color: colorScheme.warning / error / info, width: 3.0))`), `AppThemeConstants.radiusSM` (`8.w`) radius, single-line horizontal layout.

## Visual Restraint & Native Component Rules

To maintain a clean, consistent, and accessible interface, strictly rely on built-in Flutter Material 3 components and avoid generic AI-generated clutter:

* **Use Standard Flutter Components First:** Always use native Flutter Material 3 widgets (`FilledButton`, `OutlinedButton`, `TextButton`, `Card.outlined`, `NavigationBar`, `SearchBar`, `FilterChip`, `ListTile`, `TextField`, `Dialog`) instead of building custom buttons, cards, or inputs out of raw `Container`, `GestureDetector`, or `InkWell` widgets.
* **Respect Global Component Themes:** Never override component styling inline (e.g., avoid custom `ButtonStyle` or `InputDecoration` per screen). Rely on the global themes defined in `ThemeData`.
* **No Decorative Gradients:** Use solid surface colors defined in `Theme.of(context).colorScheme`. Do not apply linear, radial, or sweep gradients to backgrounds, cards, or buttons unless explicitly requested.
* **No Heavy Drop Shadows:** Keep elevation flat (`elevation: 0` or `1`). Use `Card.outlined` or subtle `1px` borders (`outlineVariant`) to separate containers instead of deep blur shadows.
* **One Focal Point Per Screen:** Limit each view to a single primary action (`FilledButton`). Secondary actions must use `OutlinedButton` or `TextButton`.
* **Strict Color Discipline:** Stick to neutral surface tokens (`surface`, `surfaceContainerLow`, `surfaceContainer`) for 90% of the UI. Reserve the `primary` accent color strictly for active states, primary buttons, and key highlights.
* **Generous Whitespace:** Let content breathe using standard 8pt grid spacing (`16.0` or `24.0` padding) rather than adding extra `Divider` widgets, decorative icons, or nested boxes.
