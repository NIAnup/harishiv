---
name: "Naam Jap — Sunrise Temple Design System"
description: "A calm, warm, devotional mobile design system inspired by a quiet temple at sunrise, pairing warm ivory and soft sand with bhagwa saffron and marigold."
---

## Overview

Naam Jap is a daily mantra chanting companion designed for quiet, unhurried spiritual practice. The interface evokes a serene temple courtyard at dawn: generous open space, warm sunlit surfaces, and tactile, unhurried controls that remain effortless to read and tap—even with eyes half-closed or by elderly practitioners.

The visual language blends **editorial minimalism** with **subtle devotional craft**: refined serif numerals and Devanagari script paired with clean humanist sans-serif labels, soft sand cards resting on warm ivory, and delicate hand-drawn mandala, lotus, and sunrise line art. It deliberately avoids fitness-tracker urgency, harsh borders, neon accents, and percentage-based gamification.

## Colors

The palette is anchored in warm, Claude-inspired neutrals—**warm ivory** (`#FAF9F5`) and **soft sand** (`#F0EEE6`)—illuminated by **bhagwa saffron** (`#E8731A`), **deep saffron** (`#A84B12`), and **soft terracotta** (`#D97757`). **Marigold** (`#F2B134`) is reserved strictly for 108-bead mala milestones and celebration states.

- **Saffron & Deep Saffron:** Primary saffron (`#E8731A`) illuminates the 108-bead mala ring, active counter states, and sunrise glow, always paired with dark charcoal text (`#141413`). Deep saffron (`#A84B12`) powers primary action buttons with crisp white text (`#FFFFFF`).
- **Marigold (Milestones Only):** Used exclusively when a full 108-bead mala is completed or to mark milestone streaks. Never used for ordinary navigation or body accents.
- **Light & Dark Polarity:** Light mode uses warm ivory (`#FAF9F5`) and soft sand (`#F0EEE6`). Dark mode shifts to deep temple stone (`#1A1815`) and warm charcoal cards (`#262320`) while keeping the same bhagwa saffron and marigold accents.

```yaml
colors:
  primary: "#A84B12"
  on-primary: "#FFFFFF"
  saffron: "#E8731A"
  on-saffron: "#141413"
  saffron-soft: "#FFEDE5"
  on-saffron-soft: "#522300"
  deep-saffron: "#A84B12"
  on-deep-saffron: "#FFFFFF"
  terracotta: "#D97757"
  on-terracotta: "#141413"
  terracotta-soft: "#FFEDE6"
  on-terracotta-soft: "#562000"
  marigold: "#F2B134"
  on-marigold: "#141413"
  marigold-soft: "#FFEED9"
  on-marigold-soft: "#422C00"
  error: "#BA1A1A"
  on-error: "#FFFFFF"
  light:
    surface: "#FAF9F5"
    surface-container: "#F0EEE6"
    surface-container-high: "#E6E3D8"
    on-surface: "#141413"
    on-surface-variant: "#5E5B54"
    outline: "#76726A"
    outline-variant: "#E2DFD5"
  dark:
    surface: "#1A1815"
    surface-container: "#262320"
    surface-container-high: "#322E2A"
    on-surface: "#FAF9F5"
    on-surface-variant: "#B8B3AA"
    outline: "#848078"
    outline-variant: "#36322D"
```

## Typography

A warm three-family system balances devotional gravitas with everyday clarity:

- **Alegreya** serves headings, screen titles, and large tabular counter numbers (`tabular-nums`), bringing calligraphic warmth without sacrificing legibility.
- **Lato** handles body copy, navigation labels, and secondary metadata with open counters and generous spacing for elderly readers.
- **Noto Serif Devanagari** renders Hindi and Sanskrit mantras cleanly across all weights.

> **Flutter Font Delivery:** Bundle **Alegreya**, **Lato**, and **Noto Serif Devanagari** font files locally in `assets/fonts/` (offline-first) and register them in `pubspec.yaml`.

```yaml
typography:
  display-lg:
    fontFamily: "Alegreya"
    fontSize: 56px
    fontWeight: 600
    lineHeight: 64px
    letterSpacing: -0.5px
  display-lg-mobile:
    fontFamily: "Alegreya"
    fontSize: 44px
    fontWeight: 600
    lineHeight: 50px
    letterSpacing: -0.5px
  headline-lg:
    fontFamily: "Alegreya"
    fontSize: 32px
    fontWeight: 600
    lineHeight: 40px
    letterSpacing: -0.25px
  headline-md:
    fontFamily: "Alegreya"
    fontSize: 24px
    fontWeight: 600
    lineHeight: 32px
    letterSpacing: 0px
  devanagari-lg:
    fontFamily: "Noto Serif Devanagari"
    fontSize: 26px
    fontWeight: 600
    lineHeight: 38px
    letterSpacing: 0px
  title-md:
    fontFamily: "Alegreya"
    fontSize: 20px
    fontWeight: 600
    lineHeight: 28px
    letterSpacing: 0px
  body-lg:
    fontFamily: "Lato"
    fontSize: 17px
    fontWeight: 400
    lineHeight: 26px
    letterSpacing: 0.1px
  body-md:
    fontFamily: "Lato"
    fontSize: 15px
    fontWeight: 400
    lineHeight: 22px
    letterSpacing: 0.15px
  label-lg:
    fontFamily: "Lato"
    fontSize: 15px
    fontWeight: 700
    lineHeight: 20px
    letterSpacing: 0.25px
  label-md:
    fontFamily: "Lato"
    fontSize: 13px
    fontWeight: 700
    lineHeight: 18px
    letterSpacing: 0.3px
  label-sm:
    fontFamily: "Lato"
    fontSize: 12px
    fontWeight: 600
    lineHeight: 16px
    letterSpacing: 0.3px
```

## Layout & Spacing

The mobile layout uses a single-column **Fluid Grid** inside a `390px` viewport with generous `20px–24px` page margins and an `8px` base rhythm (`4px` half-step for bead and icon alignment). Every interactive control maintains at least a `48px` touch target for effortless use by elderly hands or eyes-closed chanting.

```yaml
spacing:
  gutter-xs: 4px
  gutter-sm: 8px
  gutter-md: 12px
  gutter-lg: 16px
  gutter-xl: 24px
  section: 32px
  page-margin: 20px
```

## Elevation & Depth

Hierarchy is expressed primarily through **tonal surface layering**—warm ivory (`#FAF9F5`) grounding soft sand cards (`#F0EEE6`)—paired with ultra-soft warm ambient shadows (`0 8px 28px rgba(20, 20, 19, 0.05)`) rather than heavy drop shadows or crisp borders. On the Jap screen, a subtle radial saffron sunrise glow sits behind the 108-bead mala ring to anchor attention gently.

## Shapes

Corners are generously rounded to feel soft, organic, and tactile—never sharp or clinical.

```yaml
rounded:
  sm: 8px
  DEFAULT: 16px
  md: 16px
  lg: 24px
  xl: 32px
  full: 9999px
```

## Motion & Micro-interaction

Motion is unhurried and meditative. Bead fills and tap ripples respond gently within `150ms` so chanting feels responsive without jarring flashes, while view transitions settle smoothly over `280ms`. Nothing bounces or pulses anxiously.

```yaml
motion:
  bead-tap:
    duration: 150ms
    delay: 0ms
    timingFunction: ease-out
  surface-enter:
    duration: 280ms
    delay: 0ms
    timingFunction: cubic-bezier(0.2, 0, 0, 1)
  glow-breathe:
    duration: 4000ms
    delay: 0ms
    timingFunction: ease-in-out
```

## Voice & Content Strategy

- **Tone of voice:** Warm, calm, respectful, and unhurried—like a gentle guide in a quiet morning temple. Never pushy, clinical, or gamified ("Keep going!" or "100% complete!" are replaced with quiet, factual warmth like "3 malas completed" or "Peaceful morning practice").
- **Capitalisation:** Sentence case for headings, labels, and navigation items; Devanagari mantras in their traditional script.
- **Metrics & numbers:** Always show actual counts, malas, days, and graphs (`1,080 chants`, `10 malas`, `14 days`). Never display percentages (`%`).
- **Accessibility:** Large, clear labels, high-contrast charcoal on ivory/sand, and generous hit areas on all primary actions.

## Components

Component implementations live as individual HTML sticker sheet files in
`components/`. Each file contains the canonical, styled HTML components with
`<!-- COMPONENT: name -->` comment markers. Read each file before use.

- **Button** → `@components/button.html` — `button-primary`, `button-icon`, `button-with-icon`
- **Card** → `@components/card.html` — `card-elevated`, `card-action`, `card-interactive`, `card-interactive-2`
- **Tabs** → `@components/tabs.html` — `tabs-horizontal`, `tabs-with-icon`
- **Typography** → `@components/typography.html` — `typography-display`, `typography-body`, `typography-label`
