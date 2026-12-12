# Nexim design system

Nexim's look is *quiet sci‑fi*: dark, calm surfaces that let the user's
profiles stand out, with one luminous signal gradient reserved for meaning.
All tokens live in [`lib/theme/nexim_brand.dart`](../lib/theme/nexim_brand.dart);
`lib/theme/app_theme.dart` maps them onto Material 3.

## Name

**Nexim** = *next* + *eSIM*. Short, easy to say in every supported language
and specific to what the app does: managing eSIM profiles on eUICCs.

## Colour

| Token | Hex | Use |
| --- | --- | --- |
| `cyan` | `#22D3EE` | gradient start, focus |
| `azure` | `#3B82F6` | gradient middle, glows |
| `violet` | `#8B5CF6` | gradient end, secondary |
| `success` | `#34D399` | connected / healthy |
| `warning` | `#FBBF24` | provisioning profiles, caution |
| `danger` | `#F43F5E` | destructive actions, badges |

Surfaces

| Dark ("void") | Light ("porcelain") | Role |
| --- | --- | --- |
| `#05070D` | `#F4F6FB` | scaffold background |
| `#0B1020` | `#FFFFFF` | surface |
| `#111831` | `#F8FAFF` | raised cards, dialogs, menus |
| `#161F3D` | `#EDF1FA` | overlays, chips |
| `#1E2A4A` | `#E1E6F2` | hairlines |

Primary text colour is `#38BDF8` on dark and `#2563EB` on light, both above
4.5:1 against their surfaces.

### The signal gradient

`cyan → azure → violet`, top-left to bottom-right. Use it **only** for:

1. the enabled (live) profile's ring and toggle,
2. the single primary action on a screen (e.g. *Download profile*),
3. the active navigation item and the wordmark.

Anything else uses flat tokens. If everything glows, nothing does.

## Shape

| Token | Radius | Use |
| --- | --- | --- |
| `sm` | 10 | chips, badges |
| `md` | 14 | inputs, buttons |
| `lg` | 20 | cards |
| `xl` | 28 | dialogs, sheets, dock |

Borders are 1 px hairlines; shadows are large, soft and negative-spread so
they read as glow rather than elevation.

## Type

- **Google Sans** for UI (bundled in `assets/fonts/static`). Titles use
  negative tracking (−0.3 to −0.9).
- **IBM Plex Mono** for identifiers: EID, ICCID, counts. Readouts get a small
  uppercase label chip (`EID`) instead of a `Label:` prefix.
- Section labels: 11 px, weight 700, tracking +1.6, uppercase.

## Components

- `NeximMark`: vector logo (contact chip in a rounded hexagon). Use it
  instead of bitmap logos in-app.
- `GradientText`: wordmark.
- `GlassPanel`: frosted floating chrome (navigation dock).
- `NeximAurora`: two soft radial glows behind the home screen.
- `GradientBorderPainter`: gradient ring for live/focused states.

## Motion

200–300 ms, `easeOutCubic`. Ambient animation (the scan rings on the empty
state) stops when the platform asks for reduced motion.

## Material 3 fallback

The *Theme style → Material 3* setting keeps the stock Material look; every
Nexim-specific widget checks `AppThemeType.stock` and falls back.

## Previewing

`lib/main_design_preview.dart` shows the main screens with sample data on a
desktop target. To render them to PNG:

```sh
NEXIM_RENDER=1 flutter test test/design --update-goldens
```

## Icons

All platform icons were generated from the same geometry as `NeximMark`
(dark aurora background, gradient hexagon). The master is
[`docs/assets/nexim-icon.png`](assets/nexim-icon.png).
